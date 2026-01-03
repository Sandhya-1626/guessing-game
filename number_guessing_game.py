# Number Guessing Game
# A simple game where the user tries to guess a randomly generated number

# Import the random module to generate random numbers
import random

def play_game():
    """
    Main function to run the number guessing game.
    The computer picks a random number and the user tries to guess it.
    """
    # Generate a random number between 1 and 100
    secret_number = random.randint(1, 100)
    
    # Initialize the attempt counter
    attempts = 0
    
    # Display welcome message
    print("=" * 50)
    print("Welcome to the Number Guessing Game!")
    print("=" * 50)
    print("I'm thinking of a number between 1 and 100.")
    print("Can you guess what it is?")
    print()
    
    # Game loop - continues until the user guesses correctly
    while True:
        try:
            # Ask the user to enter their guess
            guess = int(input("Enter your guess: "))
            
            # Increment the attempt counter
            attempts += 1
            
            # Check if the guess is too high
            if guess > secret_number:
                print("Too High! Try again.")
                print()
            
            # Check if the guess is too low
            elif guess < secret_number:
                print("Too Low! Try again.")
                print()
            
            # The guess is correct
            else:
                print()
                print("=" * 50)
                print("🎉 Congratulations! You guessed it! 🎉")
                print(f"The number was: {secret_number}")
                print(f"Total attempts: {attempts}")
                print("=" * 50)
                break  # Exit the loop since the game is won
        
        except ValueError:
            # Handle invalid input (non-numeric values)
            print("Invalid input! Please enter a valid number.")
            print()

# Check if this script is being run directly (not imported)
if __name__ == "__main__":
    # Start the game
    play_game()
    
    # Ask if the user wants to play again
    while True:
        play_again = input("\nWould you like to play again? (yes/no): ").lower()
        if play_again == "yes" or play_again == "y":
            print("\n" + "=" * 50 + "\n")
            play_game()
        elif play_again == "no" or play_again == "n":
            print("\nThanks for playing! Goodbye! 👋")
            break
        else:
            print("Please enter 'yes' or 'no'.")
