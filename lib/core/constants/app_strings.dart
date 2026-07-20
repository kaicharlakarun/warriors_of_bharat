/// All user-facing strings in one place.
/// Never hardcode strings in widgets — always reference AppStrings.
/// Prepared for future Hindi (hi_IN) localisation without refactor.
abstract final class AppStrings {
  // ── App ───────────────────────────────────────────────────────────────────
  static const appName = 'Warriors of Bharat';
  static const appTagline = 'Command History. Conquer the Cards.';

  // ── Navigation ────────────────────────────────────────────────────────────
  static const home = 'Home';
  static const collection = 'Collection';
  static const dailyChallenge = 'Daily Challenge';
  static const achievements = 'Achievements';
  static const history = 'History';
  static const settings = 'Settings';
  static const multiplayer = 'Multiplayer';

  // ── Home Screen ───────────────────────────────────────────────────────────
  static const playVsAI = 'Play vs AI';
  static const playWithFriends = 'Play with Friends';
  static const viewCollection = 'My Collection';
  static const challenge = 'Daily Challenge';

  // ── Game ──────────────────────────────────────────────────────────────────
  static const pickAStat = 'Pick a Stat';
  static const yourTurn = 'Your Turn';
  static const waiting = 'Waiting...';
  static const youWin = 'Victory!';
  static const youLose = 'Defeated!';
  static const tieRound = 'Tie — Cards go to the pool!';
  static const youHave = 'You';
  static const opponentHas = 'Opponent';
  static const cards = 'cards';
  static const playAgain = 'Play Again';
  static const backToHome = 'Back to Home';

  // ── AI Difficulty ─────────────────────────────────────────────────────────
  static const selectDifficulty = 'Select Difficulty';
  static const easy = 'Easy';
  static const medium = 'Medium';
  static const hard = 'Hard';
  static const easyDesc = 'AI picks randomly';
  static const mediumDesc = 'AI plays its best stat';
  static const hardDesc = 'AI outsmarts you';

  // ── Stats ─────────────────────────────────────────────────────────────────
  static const armyStrength = 'Army Strength';
  static const battlesWon = 'Battles Won';
  static const kingdomArea = 'Kingdom Area';
  static const reignYears = 'Reign Years';
  static const legacyScore = 'Legacy Score';
  static const warriorRank = 'Warrior Rank';

  // ── Packs ─────────────────────────────────────────────────────────────────
  static const unlockPack = 'Unlock Pack';
  static const unlocked = 'Unlocked';
  static const locked = 'Locked';
  static const free = 'Free';
  static const coins = 'Coins';
  static const packUnlocked = 'Pack Unlocked!';
  static const notEnoughCoins = 'Not Enough Coins';
  static const earnMoreCoins = 'Watch an ad to earn coins';

  // ── Coins ─────────────────────────────────────────────────────────────────
  static const earnCoins = 'Earn Coins';
  static const watchAd = 'Watch Ad';
  static const coinsEarned = 'Coins Earned!';
  static const adNotReady = 'Ad not ready yet. Try again soon.';
  static const nextAdIn = 'Next ad in';

  // ── Multiplayer ───────────────────────────────────────────────────────────
  static const createRoom = 'Create Room';
  static const joinRoom = 'Join Room';
  static const roomCode = 'Room Code';
  static const enterRoomCode = 'Enter Room Code';
  static const waitingForPlayers = 'Waiting for players...';
  static const startGame = 'Start Game';
  static const playerJoined = 'joined the room';
  static const playerLeft = 'left the room';
  static const reconnecting = 'Reconnecting...';
  static const hostLeft = 'Host disconnected';
  static const wifiInstruction =
      'All players must be on the same WiFi or connect to this device\'s hotspot';
  static const shareRoomCode = 'Share Room Code';
  static const minPlayers = 'Need at least 2 players to start';

  // ── Daily Challenge ───────────────────────────────────────────────────────
  static const todaysChallenge = "Today's Challenge";
  static const challengeComplete = 'Challenge Complete!';
  static const challengeFailed = 'Challenge Failed';
  static const comeBackTomorrow = 'Come back tomorrow for a new challenge';
  static const streak = 'Day Streak';
  static const bestStreak = 'Best Streak';

  // ── Achievements ──────────────────────────────────────────────────────────
  static const achievementUnlocked = 'Achievement Unlocked!';
  static const noAchievements = 'Complete games to earn achievements';

  // ── Settings ──────────────────────────────────────────────────────────────
  static const soundEffects = 'Sound Effects';
  static const hapticFeedback = 'Haptic Feedback';
  static const darkMode = 'Dark Mode';
  static const username = 'Username';
  static const howToPlay = 'How to Play';
  static const rateUs = 'Rate Us';
  static const shareApp = 'Share App';
  static const about = 'About';
  static const version = 'Version';

  // ── Errors ────────────────────────────────────────────────────────────────
  static const connectionFailed = 'Connection failed. Check your WiFi.';
  static const roomNotFound = 'Room not found. Check the code and try again.';
  static const roomFull = 'Room is full (max 5 players)';
  static const genericError = 'Something went wrong. Please try again.';

  // ── Onboarding ────────────────────────────────────────────────────────────
  static const welcomeTitle = 'Welcome, Warrior';
  static const enterYourName = 'Enter your warrior name';
  static const letsBattle = "Let's Battle";
  static const tutorial1Title = 'Pick Your Stat';
  static const tutorial1Body =
      'Each card has 6 stats. Pick the one where your warrior is strongest.';
  static const tutorial2Title = 'Higher Wins';
  static const tutorial2Body =
      'The warrior with the higher stat value wins both cards.';
  static const tutorial3Title = 'Collect All Cards';
  static const tutorial3Body =
      'Win all cards from your opponent to claim victory.';
  static const skip = 'Skip';
  static const next = 'Next';
  static const gotIt = 'Got It';
}