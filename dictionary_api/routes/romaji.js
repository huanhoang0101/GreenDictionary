
const express = require("express");
const {
  convertToRomaji,
} = require("../services/translator/japanese_reading_service");

const router = express.Router();

router.post("/", async (req, res) => {
  const text = String(req.body?.text || "").trim();

  if (!text) {
    return res.status(400).json({
      error: "Vui lòng nhập văn bản tiếng Nhật.",
    });
  }

  if (text.length > 5000) {
    return res.status(400).json({
      error: "Văn bản không được vượt quá 5000 ký tự.",
    });
  }

  try {
    const romaji = await convertToRomaji(text);

    return res.json({
      originalText: text,
      romaji,
      provider: "Kuroshiro",
    });
  } catch {
    return res.status(500).json({
      error: "Không thể chuyển văn bản sang Romaji.",
    });
  }
});

module.exports = router;
