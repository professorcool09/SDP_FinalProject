clc
clear
close all

blank_sprite = 1;
wall_sprite = 17;
bed_sprite = 8*32 + 6;
chair_sprite = 8*32 + 2;
table_sprite =8*32 + 3;
toilet_sprite = 10*32 +13;
sink_sprite = 9*32 +14;
stove_sprite = 8*32 + 12;
blue_square = 5*32 + 9;

dollar_sprite = 28 * 32 + 20;
colon_sprite = 29 * 32 + 30;
sprite0 = 29 * 32 + 20;
empty_bar = 26 * 32 + 24;
full_bar = 27 * 32 + 24;
letterA = 30 * 32 + 20;
letterN = 31 * 32 + 20;
yesoption = 25 * 32 + 24;
nooption = 25 * 32 + 25;
game_scene= simpleGameEngine('retro_pack.png' , 16,16,5,[150,150,150]);

background = ones(12,15) * blank_sprite;
foreground = ones(size(background))* blank_sprite;
%initial background
background(2,2:(size(background, 2) - 1)) = wall_sprite;
background(2:(size(background, 1) - 1),2) = wall_sprite;
background(size(background,1)-1, 2:(size(background, 2) - 1)) = wall_sprite;
background(2:(size(background, 1) - 1), size(background,2)-1) = wall_sprite;

%chair 
background(3, 3) = chair_sprite;
background(3, 5) = chair_sprite;
%table
background(3,4) = table_sprite;
%bed
background(8, 3) = bed_sprite;
%bathroom
background(3, 9) = toilet_sprite;
background(3,10) = sink_sprite;
%stove
background(5,3) = stove_sprite;
%question 1
background(6:7, 5:7) = blue_square;
background(6:7, 9:11) = nooption;

%bank balance indicator
foreground(size(background,1) - 3, 3) = dollar_sprite;
foreground(size(background,1) - 3, 4) = colon_sprite;
%foreground(size(background,1) - 3, 5) = sprite0 + 5;
%foreground(size(background,1) - 3, 6) = sprite0 + 0;
%foreground(size(background,1) - 3, 7) = sprite0 + 0;

%Progress indicator
progressidx = 3;
foreground(size(background,1) - 2, progressidx:(size(background, 2) - 2)) = empty_bar;
progressidx = progressidx-1;
startingBank = 500;
startingGoal = 0;

start_screen(game_scene)


%Question randomizing logic
%Current number of questions for demo is 3
num_questions = 10;
current_question = 1;

% Calls our questionRandomizer function
[questions, yesBank, noBank, yesGoal, noGoal] = questionRandomizer(num_questions);

%Calls start screen until start button is pressed
[row_clicked,col_clicked] = getMouseInput(game_scene);
while(background(row_clicked, col_clicked) ~= blue_square && background(row_clicked, col_clicked) ~= nooption)
    [row_clicked,col_clicked] = getMouseInput(game_scene);
end
foreground = balanceDisplay(startingBank, startingGoal, foreground);
drawScene(game_scene, background, foreground)

% Calls our end condition function, which outputs a true or false if the
% game is completed or not
[isComplete, message] = completion_checker(num_questions, startingGoal, startingBank);
while ~isComplete
    % Displays question
    title(questions(current_question), "FontSize",14)

    % Checks whether yes or no is chosen and only those two
    [row_clicked,col_clicked] = getMouseInput(game_scene);
    while(background(row_clicked, col_clicked) ~= blue_square && background(row_clicked, col_clicked) ~= nooption)
        [row_clicked,col_clicked] = getMouseInput(game_scene);
    end
    if background(row_clicked, col_clicked) == blue_square
        startingBank = startingBank + yesBank(current_question);
        startingGoal = startingGoal + yesGoal(current_question);
        if yesGoal(current_question) > 0
            % Updates visual progress bar
            progressidx = progressidx + 2;
            background(size(background,1) - 2, 3:progressidx) = full_bar;
        end
    else
        startingBank = startingBank + noBank(current_question);
        startingGoal = startingGoal + noGoal(current_question);
        if noGoal(current_question) > 0
            % Updates visual progress bar
            progressidx = progressidx + 2;
            background(size(background,1) - 2, 3:progressidx) = full_bar;
        end
    end
    

    % Updates bank balance values (look to upgrade this to a function to
    % allow for more than 3 digit numbers in bank balance. 
    foreground = balanceDisplay(startingBank, startingGoal,foreground);
    drawScene(game_scene, background, foreground)
    
    disp("Qs left: " + (num_questions - current_question))
    disp("Are we at the goal?: " + startingGoal)
    disp("How much in my wallet twin: " + startingBank)
    disp("YesBank: " + yesBank(current_question))
    disp("YesGoal: " + yesGoal(current_question))
    disp("NoBank: " + noBank(current_question))
    disp("NoGoal: " + noGoal(current_question))
    [isComplete, message] = completion_checker(num_questions - current_question, startingGoal, startingBank);
    current_question = current_question + 1;
end

disp(message)