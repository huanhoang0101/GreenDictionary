
const express = require("express");
const {
  translateText,
} = require("../services/translator/deepl_service");

const router = express.Router();

const SUPPORTED_LANGUAGES = ["JA", "EN", "VI"];

router.post("/", async (req, res) => {
  const text = String(req.body?.text || "").trim();

  const sourceLang = String(
    req.body?.sourceLang || "AUTO"
  ).toUpperCase();

  const targetLang = String(
    req.body?.targetLang || ""
  ).toUpperCase();

  if (!text) {
    return res.status(400).json({
      error: "Vui lòng nhập nội dung cần dịch.",
    });
  }

  if (text.length > 5000) {
    return res.status(400).json({
      error: "Nội dung không được vượt quá 5000 ký tự.",
    });
  }

  if (
    sourceLang !== "AUTO" &&
    !SUPPORTED_LANGUAGES.includes(sourceLang)
  ) {
    return res.status(400).json({
      error: "Ngôn ngữ nguồn không hợp lệ.",
    });
  }

  if (!SUPPORTED_LANGUAGES.includes(targetLang)) {
    return res.status(400).json({
      error: "Ngôn ngữ đích không hợp lệ.",
    });
  }

  if (sourceLang === targetLang) {
    return res.status(400).json({
      error: "Hai ngôn ngữ không được giống nhau.",
    });
  }

  try {
    const result = await translateText({
      text,
      sourceLang,
      targetLang,
    });

    return res.json({
      originalText: text,
      translation: result.translation,
      sourceLang:
        result.detectedSourceLang || sourceLang,
      targetLang,
      provider: "DeepL",
    });
  } catch {
    return res.status(502).json({
      error: "Không thể dịch nội dung. Vui lòng thử lại.",
    });
  }
});

module.exports = router;
