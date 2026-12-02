function [questions, yesBank, noBank, yesGoal, noGoal] = questionRandomizer(num_questions)
    %Current question bank: 
    questions = {
        'You receive a $1000 paycheck. Will you save $200?'
        'You have $500. Will you spend $100 on new clothes?'
        'You receive a $200 bonus. Will you save $150?'
        'You have $300 until your next paycheck. Will you spend $50 on entertainment?'
        'You have $1000 saved. Will you spend $300 on a new phone?'
        'Your $600 rent is due tomorrow. Will you pay it?'
        'You have $100 for groceries. Will you spend $80 on food?'
        'Your electricity bill is $75. Will you pay it?'
        'You have $200 left after bills. Will you spend $100 on groceries?'
        'Groceries cost $60 at one store and $40 at another. Will you shop at the cheaper store?'
        'Your friends invite you to a $50 dinner. Will you go?'
        'You see a $200 gaming console. Will you buy it?'
        'Will you spend $30 on a movie and dinner?'
        'A pair of shoes costs $120. Will you buy them?'
        'A gym membership costs $30 per month. Will you sign up?'
        'Your car needs a $300 repair. Will you pay for it?'
        'You receive a $150 medical bill. Will you pay it?'
        'Your car needs a $100 oil change. Will you get it done?'
        'You have $500 in emergency savings. Will you spend $200 repairing your car?'
        'Your phone breaks. Will you spend $400 replacing it?'
    };
    % Bank balance changes
    % May not match up with questions properly
    yesBank = [-200 -100 -150 -50 -300 -600 -80 -75 -100 -40 -50 -200 -30 -120 -30 -300 -150 -100 -200 -400];

    noBank = zeros(1,20);
    noBank(10) = -60;

    % Goal progress changes
    % May not match up with questions properly
    yesGoal = [200 0 150 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0];

    noGoal = [0 100 0 50 300 600 80 75 100 40 50 200 30 120 30 300 150 100 200 400 ];
    % Provides random order of unique question indexes based on requested
    % num of questions
    order = randperm(length(questions), num_questions);
    
    % Creates the list of questions and values based on the indexes
    % generated previously
    questions = questions(order);
    yesBank = yesBank(order);
    noBank = noBank(order);
    yesGoal = yesGoal(order);
    noGoal = noGoal(order);
end