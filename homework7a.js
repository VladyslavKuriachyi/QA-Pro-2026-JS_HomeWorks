const words = [
    "Wonderful",
    "Joyful",
    "Happiness",
    "Time",
    "Task",
    "Apple"
];

const regex = /^[^aA]{6,}$/;

for (let word of words) {
    if (regex.test(word)) {
        console.log(word);
    }
}