function [questions, yesBank, noBank, yesGoal, noGoal] = questionRandomizer(num_questions)
    %Current question bank: 
    questions = {
        'You receive a $800 paycheck. Will you save $400?'                      %1
        'You just received $500 as a gift. Will you spend $100 on new clothes?' %2
        'You receive a $200 bonus. Will you save $150?'                         %3
        'Will you spend $50 going out with friends to the movies?'
        'Will you spend $300 on the new phone?'
        'Your $600 rent is due tomorrow. Can you pay it?'
        'You are having friends over for a party. Will you spend $80 on food?'
        'Your electricity bill is $75. Will you pay it?'
        'You got paid and have $200 left after bills. Will you spend $100 on groceries?'
        'Groceries cost $60 at one store and $40 at another. Will you shop at the cheaper store?'
        'Your friends invite you to an expensive dinner. Will you go and spend $50?'
        'You see a console on sale for $200. Will you buy it?'
        'Will you spend $30 on a movie and dinner?'
        'A pair of dunks costs $120. Will you buy them?'
        'You are feeling out of shape. Will you spend $30 on a gym membership?'
        'Your car needs a $300 repair. Will you pay for it out of pocket?'
        'You receive a $150 medical bill. Will you pay it out of pocket?'
        'Your car needs a $100 oil change. Will you pay for the service out of pocket?'
        'You get $500 from insurance. Will you spend $200 repairing your car?'
        'Your phone breaks. Will you spend $400 replacing it or $200 on a refurbished phone?'
    };
    % Bank balance changes
    % May not match up with questions properly
    yesBank = [400 400 50 -50 -300 -600 -80 -75 100 -40 -50 -200 -30 -120 -30 -300 -150 -100 300 -400];

    yesGoal = [400 0 150 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 100 0];
    % Goal progress changes
    % May not match up with questions properly
    noBank = [800 500 200 0 0 0 0 0 200 -60 0 0 0 0 0 0 0 0 500 -200];

    noGoal = [0 100 0 25 150 -600 40 -75 -25 0 25 100 15 60 -15 -300 -150 -100 -100 200];
    % Provides random order of unique question indexes based on requested
    % num of questions
    order = randperm(length(questions), num_questions);
    %disp(order)
    
    % Creates the list of questions and values based on the indexes
    % generated previously
    questions = questions(order);
    yesBank = yesBank(order);
    noBank = noBank(order);
    yesGoal = yesGoal(order);
    noGoal = noGoal(order);
end