"""Rule checks for messages. English only for now."""
import re

# (code, points, explanation, pattern)
RULES = [
    ("ASKS_FOR_SECRET", 60, "Asks you to share an OTP, PIN, password or CVV.",
     # The look-behinds skip warnings such as "Do not share your OTP".
     r"(?<!not )(?<!never )(?<!n't )\b(share|send|tell|enter|give|provide|reply with)\b"
     r"[^.!?\n]{0,40}\b(otp|pin|password|cvv)\b"),
    ("DIGITAL_ARREST", 60, "Mentions a 'digital arrest', a known scam tactic.",
     r"\bdigital arrest\b"),
    ("APP_INSTALL", 50, "Asks you to install an app file or remote-access app.",
     r"\.apk\b|\b(anydesk|teamviewer|quicksupport)\b"),
    ("THREAT", 30, "Threatens to block or suspend something.",
     r"\b(blocked|suspended|deactivated|disconnected|legal action)\b"),
    ("PRIZE", 30, "Promises a prize or easy money.",
     r"\b(lottery|you (have )?won|prize|cashback|work from home)\b"),
    ("PAYMENT", 30, "Asks for a payment or fee.",
     r"\b(pay|transfer|deposit)\b[^.!?\n]{0,30}(\brs\b|\binr\b|₹|\bfee\b)"),
    ("URGENCY", 20, "Pushes you to act quickly.",
     r"\b(urgent|immediately|today|tonight|within \d+ (minutes|hours)|act now)\b"),
    ("SHORT_LINK", 25, "Uses a shortened link that hides the real website.",
     r"\b(bit\.ly|tinyurl\.com|cutt\.ly|t\.co|is\.gd)/"),
    ("HAS_LINK", 10, "Contains a link.", r"https?://|\bwww\."),
]


def check_message(text: str) -> dict:
    lowered = text.lower().replace("’", "'")
    reasons, score = [], 0
    for code, points, explanation, pattern in RULES:
        if re.search(pattern, lowered):
            score += points
            reasons.append({"code": code, "explanation": explanation, "source": "rule"})

    # Do not reassure anyone about text these English rules cannot read.
    letters = [c for c in text if c.isalpha()]
    mostly_other = sum(not c.isascii() for c in letters) > len(letters) / 2

    if score >= 60:
        level = "high_risk"
    elif score >= 25:
        level = "be_careful"
    elif mostly_other:
        level = "not_checked"
    else:
        level = "no_warning_signs"

    steps = ["Do not share OTPs, PINs or passwords.",
             "Contact the organisation using a number from its official website or your card."]
    if level in ("high_risk", "be_careful"):
        steps.insert(0, "Do not reply, pay or open any link in the message.")
    steps.append("If you have lost money, call your bank and 1930 immediately.")

    return {"level": level, "reasons": reasons, "next_steps": steps,
            "note": "This is an automated check. It cannot prove a message is safe."}
