import React, { useState, useEffect } from 'react';
import './App.css';
import confetti from 'canvas-confetti';

function App() {
    const [secretNumber, setSecretNumber] = useState(generateRandomNumber());
    const [guess, setGuess] = useState('');
    const [message, setMessage] = useState('Start guessing!');
    const [attempts, setAttempts] = useState(0);
    const [gameOver, setGameOver] = useState(false);
    const [history, setHistory] = useState([]);

    function generateRandomNumber() {
        return Math.floor(Math.random() * 100) + 1;
    }

    const handleGuess = (e) => {
        e.preventDefault();
        const userGuess = parseInt(guess);

        if (isNaN(userGuess) || userGuess < 1 || userGuess > 100) {
            setMessage('Please enter a valid number between 1 and 100.');
            return;
        }

        const newAttempts = attempts + 1;
        setAttempts(newAttempts);
        setHistory([...history, userGuess]);

        if (userGuess === secretNumber) {
            setMessage(`🎉 Correct! The number was ${secretNumber}.`);
            setGameOver(true);
            confetti({
                particleCount: 100,
                spread: 70,
                origin: { y: 0.6 }
            });
        } else if (userGuess > secretNumber) {
            setMessage('Too High! 👇');
        } else {
            setMessage('Too Low! 👆');
        }

        setGuess('');
    };

    const resetGame = () => {
        setSecretNumber(generateRandomNumber());
        setGuess('');
        setMessage('Start guessing!');
        setAttempts(0);
        setGameOver(false);
        setHistory([]);
    };

    return (
        <div className="game-container">
            <div className="card">
                <h1>Number Guessing Game</h1>
                <p className="subtitle">I'm thinking of a number between 1 and 100.</p>

                <div className="game-status">
                    <p className="message">{message}</p>
                </div>

                {!gameOver ? (
                    <form onSubmit={handleGuess} className="guess-form">
                        <input
                            type="number"
                            value={guess}
                            onChange={(e) => setGuess(e.target.value)}
                            placeholder="Enter your guess"
                            disabled={gameOver}
                            autoFocus
                        />
                        <button type="submit" disabled={!guess}>
                            Guess
                        </button>
                    </form>
                ) : (
                    <button onClick={resetGame} className="reset-btn">
                        Play Again 🔄
                    </button>
                )}

                <div className="stats">
                    <p>Attempts: <span>{attempts}</span></p>
                    {history.length > 0 && (
                        <div className="history">
                            <p>Previous guesses: {history.join(', ')}</p>
                        </div>
                    )}
                </div>
            </div>
        </div>
    );
}

export default App;
