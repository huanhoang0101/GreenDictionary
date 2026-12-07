
const https = require("https");

const API_URL =
  process.env.DEEPL_API_URL ||
  "https://api-free.deepl.com/v2/translate";

function translateText({ text, sourceLang, targetLang }) {
  return new Promise((resolve, reject) => {
    const authKey = process.env.DEEPL_AUTH_KEY;

    if (!authKey) {
      return reject(
        new Error("DeepL API key is not configured.")
      );
    }

    let url;

    try {
      url = new URL(API_URL);
    } catch {
      return reject(new Error("Invalid DeepL API URL."));
    }

    if (
      url.protocol !== "https:" ||
      !["api-free.deepl.com", "api.deepl.com"].includes(
        url.hostname
      ) ||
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

    const request = https.request(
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
      (response) => {
        let responseBody = "";

        response.on("data", (chunk) => {
          responseBody += chunk;
        });

        response.on("end", () => {
          let data;

          try {
            data = JSON.parse(responseBody);
          } catch {
            return reject(
              new Error(
                `Invalid DeepL response: ${response.statusCode}`
              )
            );
          }

          if (
            response.statusCode < 200 ||
            response.statusCode >= 300
          ) {
            return reject(
              new Error(
                data.message ||
                `DeepL HTTP ${response.statusCode}`
              )
            );
          }

          const result = data.translations?.[0];

          if (!result?.text) {
            return reject(
              new Error("Translation result is empty.")
            );
          }

          resolve({
            translation: result.text,
            detectedSourceLang:
              result.detected_source_language || null,
          });
        });

        response.on("error", reject);
      }
    );

    request.setTimeout(15000, () => {
      request.destroy(
        new Error("DeepL request timeout.")
      );
    });

    request.on("error", reject);
    request.write(body);
    request.end();
  });
}

module.exports = {
  translateText,
};
