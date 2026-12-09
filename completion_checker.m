%completion function checker
function [isComplete, message] = completion_checker(questionsRemaining, gameScore, bankBalance)

    if questionsRemaining == 0 || bankBalance <= 0
        isComplete = true;
        message = 'Defeat: Goal Not Met';   
    elseif gameScore >= 700 
        isComplete = true;
        message = 'Victory: Goal Complete';
        
    else 
        isComplete = false;
        message = 'In Progress';
    end
    
end



