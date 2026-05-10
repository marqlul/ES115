% ===============================
% Control Panel Simulation
% ===============================
% ---- USER INFO ----
% User identity and birth date used for age calculations
fname = "Christopher";
lname = "Lafosse";
birthDate = datetime(2006, 7, 20);
% ---- Create UI Figure ----
fig = uifigure('Name','Control Panel','Position',[500 300 400 300]);
% Current date
currentDate = datetime('today');
dateString = datestr(currentDate,'dddd, mmmm dd, yyyy');
% Heading
heading = uilabel(fig);
heading.Position = [50 240 300 40];
heading.FontSize = 14;
heading.HorizontalAlignment = 'center';
heading.Text = "My name is " + fname + " " + lname + newline + dateString;
% Output label
outputLabel = uilabel(fig);
outputLabel.Position = [50 170 300 40];
outputLabel.FontSize = 13;
outputLabel.HorizontalAlignment = 'center';
outputLabel.Text = "";
% -----------------------------
% CREATE BUTTONS FIRST
% -----------------------------
% Buttons for computing age and closing the UI
btnYears = uibutton(fig,'push');
btnYears.Text = 'My Age in Years';
btnYears.Position = [50 110 300 30];
btnDays = uibutton(fig,'push');
btnDays.Text = 'My Age in Days';
btnDays.Position = [50 70 300 30];
btnExit = uibutton(fig,'push');
btnExit.Text = 'Exit';
btnExit.Position = [50 30 300 30];
% -----------------------------
% NOW assign callbacks
% -----------------------------
% Show age in years with two decimal places
btnYears.ButtonPushedFcn = @(btn,event) ...
    set(outputLabel, 'Text', sprintf('%.2f years', ...
    years(datetime('today') - birthDate)));
% Show age in days with one decimal place
btnDays.ButtonPushedFcn = @(btn,event) ...
    set(outputLabel, 'Text', sprintf('%.1f days', ...
    days(datetime('today') - birthDate)));
% Close the UI window
btnExit.ButtonPushedFcn = @(btn,event) close(fig);