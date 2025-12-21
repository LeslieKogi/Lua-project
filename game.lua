-- lua game
-- A simple interactive game for beginners

-- Seed random number generator with current time
math.randomseed(os.time())

-- Generate secret number between 1 and 100
local secretNumber = math.random(1, 100)

-- Initialize game variables
local attempts = 0
local guess = 0

-- Welcome message
print("========================================")
print("   Welcome to the Guessing Game!")
print("========================================")
print("I'm thinking of a number between 1-100")
print("Try to guess it!\n")

-- Main game loop
while guess ~= secretNumber do
    -- Ask for input
    print("Enter your guess:")
    guess = tonumber(io.read())

    -- Check if input is valid
    if guess == nil then
        print("That's not a number! Try again.\n")
        goto continue
    end

    -- Count this attempt
    attempts = attempts + 1

    -- Give feedback
    if guess < secretNumber then
        print("Too low! Try higher.\n")
    elseif guess > secretNumber then
        print("Too high! Try lower.\n")
    else
        -- Winner!
        print("\n🎉 YOU WON! 🎉")
        print("The number was: " .. secretNumber)
        print("Attempts: " .. attempts)

        -- Performance message
        if attempts <= 5 then
            print("Amazing! You're a pro!")
        elseif attempts <= 10 then
            print("Good job!")
        else
            print("You got it!")
        end
    end

    -- Label for skipping invalid input
    ::continue::
end

print("\nThanks for playing! 👋")
