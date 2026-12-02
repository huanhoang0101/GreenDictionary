
const https = require("https");

const API_URL =
  process.env.DEEPL_API_URL ||
  "https://api-free.deepl.com/v2/translate";

function translateText({ text, sourceLang, targetLang }) {
  return new Promise((resolve, reject) => {
    const authKey = process.env.DEEPL_AUTH_KEY;

    if (!authKey) {
      return reject(new Error("DeepL API key is not configured."));
    }

    let url;

    try {
      url = new URL(API_URL);
    } catch {
      return reject(new Error("Invalid DeepL API URL."));
    }

    if (
      url.protocol !== "https:" ||
      !["api-free.deepl.com", "api.deepl.com"].includes(url.hostname) ||
      url.pathname !== "/v2/translate"
    ) {
      return reject(new Error("Invalid DeepL API endpoint."));
    }

    const payload = {
      text: [text],
      target_lang: targetLang,
    };

    if (sourceLang && sourceLang !== "AUTO") {
      payload.source_lang = sourceLang;
    }

    const body = JSON.stringify(payload);

    const req = https.request(
      {
        hostname: url.hostname,
        port: url.port || 443,
        path: url.pathname,
        method: "POST",
        headers: {
          Authorization: `DeepL-Auth-Key ${authKey}`,
          "Content-Type": "application/json",
          "Content-Length": Buffer.byteLength(body),
        },
      },
      (res) => {
        let response = "";

        res.on("data", (chunk) => {
          response += chunk;
        });

        res.on("end", () => {
          let data;

          try {
            data = JSON.parse(response);
          } catch {
            return reject(
              new Error(`Invalid DeepL response (HTTP ${res.statusCode}).`)
            );
          }

          if (res.statusCode < 200 || res.statusCode >= 300) {
            return reject(
              new Error(
                data.message || `DeepL HTTP ${res.statusCode}.`
              )
            );
          }

          const result = data.translations?.[0];

          if (!result?.text) {
            return reject(new Error("Translation result is empty."));
          }

          resolve({
            translation: result.text,
            detectedSourceLang:
              result.detected_source_language || null,
          });
        });

        res.on("error", reject);
      }
    );

    req.setTimeout(15000, () => {
      req.destroy(new Error("DeepL request timeout."));
    });

    req.on("error", reject);
    req.write(body);
    req.end();
  });
}

module.exports = { translateText };
