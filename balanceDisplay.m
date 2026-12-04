function bankBalance, foreground = balanceDisplay(bankBalance, goalProgress, foreground)
    dollar_sprite = 28 * 32 + 20;
    colon_sprite = 29 * 32 + 30;
    sprite0 = 29 * 32 + 20;

    foreground(size(foreground,1) - 3, 5) = sprite0 + floor(startingBank / 100);
    foreground(size(foreground,1) - 3, 6) = sprite0 + floor(mod(startingBank,100)/10);
    foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(startingBank, 10));

    if (floor(bankBalance/100000) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 6) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 7) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 8) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 9) = sprite0 + 9;

    elseif (floor(bankBalance/10000) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + floor(startingBank / 10000);
        foreground(size(foreground,1) - 3, 6) = sprite0 + floor(mod(startingBank,10000)/1000);
        foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(startingBank,1000)/100);
        foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(startingBank,100)/10);
        foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(startingBank, 10));


        
end