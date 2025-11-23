using Godot;
using System;

public partial class game_manager : Node
{
	// Pomodoro timer variables
	public bool isGaming = false;
	public int gamephase; // unused for now
	
	private double currentTime = 25 * 60; // 25 minutes in seconds
	private double timeLeft = 0;

	[Export] private Label timerLabel; // Assign in the editor

	public override void _Ready()
	{
		GD.Print("Game started");
		timeLeft = currentTime;
		UpdateLabel();
	}

	public override void _Process(double delta)
	{
		if (isGaming)
		{
			timeLeft -= delta;
			if (timeLeft <= 0)
			{
				timeLeft = 0;
				isGaming = false;
				GD.Print("Pomodoro finished!");
			}
			UpdateLabel();
		}
	}

	// Start the timer
	public void StartTimer()
	{
		isGaming = true;
		timeLeft = currentTime;
		UpdateLabel();
	}

	// Stop the timer
	public void StopTimer()
	{
		isGaming = false;
		timeLeft = currentTime;
		UpdateLabel();
	}

	private void UpdateLabel()
	{
		int minutes = (int)(timeLeft / 60);
		int seconds = (int)(timeLeft % 60);
		if (timerLabel != null)
		{
			timerLabel.Text = $"{minutes:D2}:{seconds:D2}";
		}
	}
}
