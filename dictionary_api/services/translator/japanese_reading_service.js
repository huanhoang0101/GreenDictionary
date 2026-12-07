
const Kuroshiro = require("kuroshiro");
const KuromojiAnalyzer = require("kuroshiro-analyzer-kuromoji");

const kuroshiro = new Kuroshiro();

let initializationPromise = null;

async function initializeKuroshiro() {
  if (!initializationPromise) {
    initializationPromise = kuroshiro.init(
      new KuromojiAnalyzer()
    );
  }

  return initializationPromise;
}

async function convertToRomaji(text) {
  await initializeKuroshiro();

  return kuroshiro.convert(text, {
    to: "romaji",
    mode: "spaced",
  });
}

module.exports = {
  convertToRomaji,
};
