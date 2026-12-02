clc
clear
close all

%Initializing game (sample status) 
gameScore = 80;
questionsRemaining = 0;

[done, msg] = checkWinCondition(gameState);
disp(msg); 
%completion function checker
function [isComplete, message] = checkWinCondition(gameState)

    if questionsRemaining == 0
        isComplete = true;
        message = 'Defeat: Out of Questions';
        return;
    end
    
    if gameScore == 100 
        isComplete = true;
        message = 'Victory: Goal Complete';
    else 
        isComplete = false;
        message = 'In Progress';
    end
end



