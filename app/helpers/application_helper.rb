module ApplicationHelper
  def language_flag(code)
    flags = {
      "es" => "🇪🇸",  # Spanish
      "ar" => "🇸🇦",  # Arabic
      "id" => "🇮🇩",  # Bahasa (Indonesian)
      "de" => "🇩🇪"   # German
    }
    flags[code] || "🌍"
  end
end
