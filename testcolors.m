gameScene= simpleGameEngine('playingCardBacks.png', 16,16,10);
green_square = 12*4 +8;
red_square = 4*4 + 1;
background = ones(3,3) * 0;
background(1,1) = green_square;
background(2,2) = red_square;
drawScene(gameScene, background, foreground)