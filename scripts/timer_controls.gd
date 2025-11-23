extends Node


# HTTP server for browser extension
var server: TCPServer
var peers = []
var current_port = 0

func _ready():
	if start_http_server():
		print("🚀 Godot Browser Receiver Started!")
		print("📡 Listening for browser extension on port", current_port)
		print("💡 Make sure your extension is running in Chrome!")
		print("🔧 Update your browser extension to use port", current_port)
	else:
		print("❌ Failed to start HTTP server")

func start_http_server() -> bool:
	server = TCPServer.new()
	
	# Try ports in order - your browser uses 8765 for WebSocket and 8766 for HTTP
	var ports = [8766, 8765, 8080, 3000]  # 8766 first since your browser uses it for HTTP
	
	for port in ports:
		if server.listen(port) == OK:
			current_port = port
			print("✅ HTTP Server running on port", port)
			return true
		else:
			print("Port", port, "unavailable")
			server = TCPServer.new()  # Create new instance for next attempt
	
	return false

func _process(_delta):
	# Accept new connections
	if server.is_connection_available():
		var peer = server.take_connection()
		peers.append(peer)
		print("🔗 Browser extension connected!")
	
	# Process existing connections
	for i in range(peers.size() - 1, -1, -1):
		var peer = peers[i]
		var status = peer.get_status()
		
		if status == StreamPeerTCP.STATUS_CONNECTED:
			if peer.get_available_bytes() > 0:
				handle_http_request(peer)
		elif status == StreamPeerTCP.STATUS_ERROR or status == StreamPeerTCP.STATUS_NONE:
			peers.remove_at(i)
			print("🔌 Browser disconnected")

func handle_http_request(peer: StreamPeerTCP):
	var raw_data = peer.get_utf8_string(peer.get_available_bytes())
	
	if raw_data and raw_data.find("POST") != -1:
		# Extract JSON from HTTP request
		var json_start = raw_data.find("\r\n\r\n")
		if json_start != -1:
			json_start += 4  # Skip past the empty line
			var json_string = raw_data.substr(json_start).strip_edges()
			
			if json_string:
				var data = JSON.parse_string(json_string)
				if data:
					process_browser_data(data)
					
					# Send HTTP response
					var response = "HTTP/1.1 200 OK\r\n"
					response += "Content-Type: application/json\r\n"
					response += "Access-Control-Allow-Origin: *\r\n"
					response += "\r\n"
					response += JSON.stringify({
						"status": "success", 
						"message": "Received by Godot",
						"timestamp": Time.get_unix_time_from_system()
					})
					
					peer.put_utf8_string(response)
					return
	
	# Send error response for invalid requests
	var error_response = "HTTP/1.1 400 Bad Request\r\n\r\nInvalid request"
	peer.put_utf8_string(error_response)

func process_browser_data(data: Dictionary):
	print("=== 📨 BROWSER EXTENSION DATA ===")
	print("🔧 Extension:", data.get("extension", "Unknown"))
	print("📊 Status:", data.get("status", "unknown"))
	print("🚫 Blocked Count:", data.get("blockedCount", 0))
	print("📋 Blocked Sites:", data.get("blockedSites", 0))
	print("=================================")

func _exit_tree():
	if server:
		server.stop()
	print("🛑 HTTP Server stopped")
