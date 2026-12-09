function instruction_screen(game_scene)

blank_sprite = 1;
wall_sprite = 17;
bed_sprite = 8*32 + 6;
chair_sprite = 8*32 + 2;
table_sprite =8*32 + 3;
toilet_sprite = 10*32 +13;
sink_sprite = 9*32 +14;
stove_sprite = 8*32 + 12;
blue_square = 5*32 + 9;
letterS = 31*32 + 25;
letterT = 31*32 + 26;
letterA = 30*32 +20;
letterR = 31*32 + 24;

background = ones(10,15) * blank_sprite;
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

drawScene(game_scene, background, foreground)
text(250,270, "Make sure your bank balance doesn't drop to 0, ", "FontSize", 15)
text(250,320, "while making strong financial decisions to ", "FontSize", 15)
text(250,370, "eventually save up 700 dollars to pay off your ", "FontSize", 15)
text(250,420, "old credit card debts. Don't get more debt", "FontSize", 15)
text(250,470, "in the process. ", "FontSize", 15)

text(300,570, "Click anywhere to continue", "FontSize", 10)
title('How To Play', FontSize = 14);

%Calls start screen until start button is pressed
[row_clicked,col_clicked] = getMouseInput(game_scene);
