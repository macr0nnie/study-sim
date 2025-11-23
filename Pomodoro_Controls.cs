using Godot;
using System;

public partial class Pomodoro_Controls : Node
{

	private int workTime = 25 * 60;   // 25 minutes
	private int breakTime = 5 * 60;   // 5 minutes

	private int remainingTime;
	private bool isWorking = true;    // Start with work session

	private Label timerLabel;

	public override void _Ready()
	{
		// Assuming you have a Label node as a child to display the timer
		timerLabel = GetNode<Label>("TimerLabel");
		StartWorkSession();
	}

	public override void _Process(double delta)
	{
		remainingTime -= (int)delta;

		if (remainingTime <= 0)
		{
			ToggleSession();
		}

		UpdateTimerLabel();
	}

	private void StartWorkSession()
	{
		isWorking = true;
		remainingTime = workTime;
		GD.Print("Work session started!");
	}

	private void StartBreakSession()
	{
		isWorking = false;
		remainingTime = breakTime;
		GD.Print("Break session started!");
	}

	private void ToggleSession()
	{
		if (isWorking)
			StartBreakSession();
		else
			StartWorkSession();
	}

	private void UpdateTimerLabel()
	{
		int minutes = remainingTime / 60;
		int seconds = remainingTime % 60;
		timerLabel.Text = $"{minutes:D2}:{seconds:D2}";
	}
}
