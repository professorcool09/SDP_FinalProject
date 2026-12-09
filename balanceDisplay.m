function foreground = balanceDisplay(bankBalance, goalProgress, foreground)
    sprite0 = 29 * 32 + 20;
    empty_bar = 26 * 32 + 24;
    full_bar = 27 * 32 + 24;
    progressFullfilled = 11;

    if (floor(bankBalance/100000) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 6) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 7) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 8) = sprite0 + 9;
        foreground(size(foreground,1) - 3, 9) = sprite0 + 9;

    elseif (floor(bankBalance/10000) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + floor(bankBalance / 10000);
        foreground(size(foreground,1) - 3, 6) = sprite0 + floor(mod(bankBalance,10000)/1000);
        foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(bankBalance,1000)/100);
        foreground(size(foreground,1) - 3, 8) = sprite0 + floor(mod(bankBalance,100)/10);
        foreground(size(foreground,1) - 3, 9) = sprite0 + floor(mod(bankBalance, 10));

    elseif (floor(bankBalance/1000) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + floor(bankBalance / 1000);
        foreground(size(foreground,1) - 3, 6) = sprite0 + floor(mod(bankBalance,1000)/100);
        foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(bankBalance,100)/10);
        foreground(size(foreground,1) - 3, 8) = sprite0 + floor(mod(bankBalance, 10));
        foreground(size(foreground,1) - 3, 9) = 1;

    elseif (floor(bankBalance/100) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + floor(bankBalance / 100);
        foreground(size(foreground,1) - 3, 6) = sprite0 + floor(mod(bankBalance,100)/10);
        foreground(size(foreground,1) - 3, 7) = sprite0 + floor(mod(bankBalance, 10));
        foreground(size(foreground,1) - 3, 8) = 1;
        foreground(size(foreground,1) - 3, 9) = 1;
    
    elseif (floor(bankBalance/10) > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + floor(bankBalance / 10);
        foreground(size(foreground,1) - 3, 6) = sprite0 + floor(mod(bankBalance, 10));
        foreground(size(foreground,1) - 3, 7) = 1;
        foreground(size(foreground,1) - 3, 8) = 1;
        foreground(size(foreground,1) - 3, 9) = 1;

    elseif (bankBalance > 0)
        foreground(size(foreground,1) - 3, 5) = sprite0 + bankBalance;
        foreground(size(foreground,1) - 3, 6) = 1;
        foreground(size(foreground,1) - 3, 7) = 1;
        foreground(size(foreground,1) - 3, 8) = 1;
        foreground(size(foreground,1) - 3, 9) = 1;

    else
        foreground(size(foreground,1) - 3, 5) = sprite0;
        foreground(size(foreground,1) - 3, 6) = 1;
        foreground(size(foreground,1) - 3, 7) = 1;
        foreground(size(foreground,1) - 3, 8) = 1;
        foreground(size(foreground,1) - 3, 9) = 1;
    end
    
    progressAmount = max(0, floor(goalProgress/500 * progressFullfilled));
    if (progressAmount > 11)
        progressAmount = 11;
    end

    foreground(size(foreground,1) - 2, 3:progressAmount + 2) = full_bar;
    foreground(size(foreground,1) - 2, progressAmount + 3:(size(foreground, 2) - 2)) = empty_bar;
    
end