/**
 * "How well do you know me?" — Duosy's own questions. Each has exactly 4
 * options: the subject picks the one that is true for them, the partner
 * guesses. A game takes 5 at random, and a pair doesn't see the same one
 * again until they've been through all 100 (pairs/{pairId}.gameQuestionsUsed).
 *
 * Ids are stable ("d001"...): add new questions at the end, never reuse one.
 */
export interface GameQuestion {
  text: string;
  options: string[];
}

export interface DuosyQuestion extends GameQuestion {
  id: string;
  /** Only for couples (left out in best-friend mode). */
  coupleOnly: boolean;
}

export const QUESTIONS_PER_GAME = 5;

/** Custom questions: 2 to 4 options. */
export const CUSTOM_MIN_OPTIONS = 2;
export const CUSTOM_MAX_OPTIONS = 4;

/** [text, options, "couple" when it only fits couples]. */
type Q = [string, [string, string, string, string], "couple"?];

const BANK: Q[] = [
  // Everyday
  ["My ideal weekend morning is…", ["Sleeping in", "Early workout", "Long breakfast", "Straight to plans"]],
  ["My go-to comfort food is…", ["Pizza", "Noodles", "Something sweet", "A home-cooked classic"]],
  ["On a free evening I'd rather…", ["Watch a series", "Go out with friends", "Read or game", "Try something new"]],
  ["My dream holiday is…", ["Beach", "City break", "Mountains", "Road trip"]],
  ["I'm most likely to be late because…", ["Overslept", "Couldn't pick an outfit", "Got distracted", "I'm never late"]],
  ["My favourite season is…", ["Spring", "Summer", "Autumn", "Winter"]],
  ["When I'm stressed I…", ["Go quiet", "Talk it out", "Keep busy", "Eat snacks"]],
  ["Pick my drink:", ["Coffee", "Tea", "Juice or smoothie", "Fizzy drink"]],
  ["My phone is usually at…", ["Under 20%", "Around half", "Fully charged", "Who knows, it's lost"]],
  ["My superpower would be…", ["Teleporting", "Flying", "Reading minds", "Stopping time"]],
  ["The chore I hate most is…", ["Dishes", "Laundry", "Vacuuming", "Grocery shopping"]],
  ["At a party you'll find me…", ["On the dance floor", "In the kitchen", "With the pets", "Leaving early"]],
  ["My music right now is mostly…", ["Pop", "Hip-hop / R&B", "Rock / indie", "Whatever the algorithm plays"]],
  ["I'd rather receive…", ["A handwritten note", "A surprise gift", "Quality time", "A big hug"]],
  ["My texting style is…", ["Lots of emojis", "Voice notes", "Short and sweet", "Essays"]],
  ["The animal I'd be is…", ["Cat", "Dog", "Owl", "Otter"]],
  ["My guilty pleasure show is…", ["Reality TV", "Cooking shows", "Anime", "True crime"]],
  ["When I travel I pack…", ["The night before", "A week early", "Way too much", "In ten minutes"]],
  ["I'm happiest when…", ["Outdoors", "With people I love", "Creating something", "Cosy at home"]],
  ["My breakfast is usually…", ["Skipped", "Cereal or toast", "Eggs", "Something fancy"]],
  // Food
  ["Pineapple on pizza?", ["Yes, always", "Only sometimes", "Never", "Never tried it"]],
  ["My spice tolerance is…", ["Zero", "Mild", "Medium", "Bring the fire"]],
  ["Dessert of choice:", ["Ice cream", "Chocolate cake", "Fruit", "Pastries"]],
  ["My cooking skills are…", ["Microwave master", "Basic but fine", "Pretty good", "Chef level"]],
  ["I'd rather order…", ["Sushi", "Burgers", "Curry", "Tacos"]],
  ["My ideal snack is…", ["Crisps", "Nuts", "Sweets", "Cheese"]],
  ["Breakfast for dinner?", ["Love it", "Sometimes", "Weird", "Only pancakes"]],
  ["At a buffet I go for…", ["Everything", "Desserts first", "Salads", "Just one favourite"]],
  ["The food I could eat every day is…", ["Rice and curry", "Pasta", "Fried chicken", "Salad bowls"]],
  ["How do I take my eggs?", ["Scrambled", "Fried", "Boiled", "No eggs for me"]],
  ["Street food or restaurant?", ["Street food always", "Restaurant", "Depends on the mood", "Home food beats both"]],
  ["My midnight craving is…", ["Instant noodles", "Chocolate", "Chips", "Leftovers"]],
  ["The fruit I love most is…", ["Mango", "Strawberries", "Watermelon", "Banana"]],
  ["Tea or coffee person?", ["Strictly tea", "Strictly coffee", "Both, all day", "Neither"]],
  // Personality
  ["I'm more of a…", ["Morning person", "Night owl", "Afternoon napper", "Always tired"]],
  ["When I'm angry I…", ["Go silent", "Say it straight away", "Need some space", "Forget it in minutes"]],
  ["In a group project I'm the…", ["Leader", "Planner", "Ideas person", "Quiet hard worker"]],
  ["My biggest fear is…", ["Heights", "Spiders or insects", "Being alone", "Public speaking"]],
  ["I make decisions…", ["Fast, by gut", "After a long think", "After asking everyone", "By avoiding them"]],
  ["My friends would call me…", ["The funny one", "The caring one", "The organised one", "The chaotic one"]],
  ["I cry most at…", ["Sad movies", "Happy moments", "Animal videos", "I never cry"]],
  ["My love language is…", ["Words", "Touch", "Gifts", "Acts of service"]],
  ["I recharge by…", ["Being alone", "Being with people", "Sleeping", "Going outside"]],
  ["When plans get cancelled I feel…", ["Relieved", "Disappointed", "Annoyed", "Excited to rest"]],
  ["I handle surprises…", ["Love them", "Like small ones", "Prefer to know", "Hate them"]],
  ["My messy spot is…", ["My desk", "My wardrobe", "My bag", "My phone gallery"]],
  ["The thing I overthink most is…", ["Texts I've sent", "My future", "What people think", "What to eat"]],
  ["I'm proudest of my…", ["Work or studies", "Kindness", "Sense of humour", "Patience"]],
  // Habits
  ["How many alarms do I set?", ["One", "Two or three", "Five or more", "I wake up naturally"]],
  ["My screen time is…", ["Low, I'm careful", "Average", "Too high", "Please don't ask"]],
  ["Before bed I…", ["Scroll my phone", "Read", "Watch something", "Fall asleep instantly"]],
  ["My shower length is…", ["Under 5 minutes", "About 10 minutes", "20+ minutes", "Depends on the day"]],
  ["I keep my room…", ["Spotless", "Mostly tidy", "Organised chaos", "A disaster"]],
  ["Unread notifications on my phone:", ["Zero", "A few", "Hundreds", "I turned them off"]],
  ["I do my best thinking…", ["In the shower", "On a walk", "In bed at night", "While talking"]],
  ["My shopping style is…", ["Plan and buy", "Impulse buys", "Window shopping only", "Online always"]],
  ["When I watch a series I…", ["Binge it in a day", "One episode at a time", "Fall asleep halfway", "Rewatch old ones"]],
  ["My workout routine is…", ["Gym regular", "Walks and stretching", "Sports with friends", "What workout?"]],
  ["When the phone rings I…", ["Answer right away", "Let it ring and text back", "Panic a little", "It's always on silent"]],
  ["My handwriting is…", ["Neat", "Messy but readable", "Only I can read it", "I only type now"]],
  // Dreams & likes
  ["If I won the lottery I'd first…", ["Travel the world", "Buy a house", "Help my family", "Save it all"]],
  ["My dream job would be…", ["Something creative", "Running my own business", "Helping people", "Doing nothing, rich"]],
  ["The place I most want to visit is…", ["Japan", "Europe", "Maldives", "Somewhere with snow"]],
  ["My ideal home is…", ["City apartment", "House with a garden", "Near the beach", "Cabin in the hills"]],
  ["If I could learn one skill instantly…", ["A new language", "An instrument", "Cooking", "Drawing"]],
  ["My favourite kind of movie is…", ["Comedy", "Romance", "Action", "Horror"]],
  ["The gift I'd love most is…", ["Something handmade", "Tech", "Clothes", "An experience"]],
  ["My dream car is…", ["Something fast", "Something classic", "Something electric", "I'd rather not drive"]],
  ["The decade I'd live in is…", ["The 60s", "The 80s", "The 90s", "Right now"]],
  ["If I had a free day tomorrow I'd…", ["Sleep all day", "Go on an adventure", "Catch up on chores", "See friends"]],
  ["My favourite colour is…", ["Blue", "Pink or red", "Green", "Black or white"]],
  ["The pet I'd choose is…", ["Cat", "Dog", "Fish", "No pets for me"]],
  // Us
  ["The best way to cheer me up is…", ["Make me laugh", "Bring food", "Just listen", "Leave me be for a bit"]],
  ["My perfect date is…", ["Dinner out", "Movie night in", "Something adventurous", "A long walk and talk"], "couple"],
  ["When we argue I usually…", ["Apologise first", "Need time first", "Want to talk it out now", "Make a joke"]],
  ["What I'd notice first about someone is…", ["Their smile", "Their eyes", "Their style", "How they talk"]],
  ["The way I like to say sorry is…", ["Saying it clearly", "A small gift", "A hug", "Doing something nice"]],
  ["If we had a free weekend I'd plan…", ["A trip away", "Staying in together", "Trying a new place", "Nothing, we'd see"]],
  ["My favourite thing we do together is…", ["Eating out", "Talking for hours", "Watching stuff", "Going places"]],
  ["I feel most loved when you…", ["Say it", "Make time for me", "Remember small things", "Do things for me"], "couple"],
  ["On a long drive I'm the one who…", ["Picks the music", "Falls asleep", "Wants snacks", "Drives"]],
  ["The memory I replay most is…", ["How we met", "A trip together", "A silly moment", "A hard time we got through"]],
  ["I'd describe our vibe as…", ["Best friends", "Partners in crime", "Calm and cosy", "Chaotic fun"]],
  ["What I'd want for my birthday is…", ["A party", "A quiet day", "A surprise", "Just cake"]],
  // Fun
  ["In a zombie apocalypse I'd…", ["Lead the group", "Hide and survive", "Be first to go", "Become a zombie for fun"]],
  ["My karaoke song would be…", ["A power ballad", "A rap", "A cheesy pop hit", "No karaoke, thanks"]],
  ["If I were a dessert I'd be…", ["Sweet cupcake", "Dark chocolate", "Spicy something", "Plain vanilla"]],
  ["My hidden talent is…", ["Singing", "Remembering details", "Making people laugh", "Sleeping anywhere"]],
  ["If my life were a movie it'd be…", ["A comedy", "A romance", "An action film", "A documentary"]],
  ["The emoji I use most is…", ["😂", "❤️", "🙄", "👍"]],
  ["I'd rather be…", ["Invisible", "Super strong", "Super smart", "Super lucky"]],
  ["On a rainy day I…", ["Stay in bed", "Dance in the rain", "Drink something hot", "Feel a bit sad"]],
  ["My go-to excuse is…", ["Traffic", "I was sleeping", "My phone died", "I forgot"]],
  ["The game I'd win is…", ["A quiz", "A board game", "A video game", "A sports match"]],
  ["If I could swap lives for a day it'd be with…", ["A celebrity", "A pet cat", "A billionaire", "You"]],
  ["My reaction to a scary movie is…", ["Hide behind a pillow", "Laugh at it", "Can't sleep after", "Love every second"]],
  ["The app I open first in the morning is…", ["Messages", "Social media", "News", "Alarm, then back to sleep"]],
  ["The thing I'd save in a fire is…", ["My phone", "Photos", "My pet", "Nothing, just me"]],
  ["My dance moves are…", ["Pro level", "Enthusiastic", "Only when no one's looking", "Non-existent"]],
  ["The weather I love most is…", ["Sunny and hot", "Cool and breezy", "Rainy", "Snowy"]],
];

export const DUOSY_QUESTIONS: DuosyQuestion[] = BANK.map(([text, options, only], i) => ({
  id: `d${String(i + 1).padStart(3, "0")}`,
  text,
  options,
  coupleOnly: only === "couple",
}));

/** The questions that fit this pair's mode. */
export function questionsFor(mode: string | undefined): DuosyQuestion[] {
  return mode === "friends" ? DUOSY_QUESTIONS.filter((q) => !q.coupleOnly) : DUOSY_QUESTIONS;
}
