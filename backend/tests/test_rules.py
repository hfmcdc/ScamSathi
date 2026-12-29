import pytest

from app.services.rules import check_message


@pytest.mark.parametrize("text,level", [
    ("Your account is blocked. Share your OTP immediately.", "high_risk"),
    ("Don't delay, send the OTP now", "high_risk"),
    ("You won a lottery!", "be_careful"),
    ("123456 is your OTP. Do not share your OTP with anyone.", "no_warning_signs"),
    ("Never share your PIN.", "no_warning_signs"),
    ("See you at lunch", "no_warning_signs"),
    ("നിങ്ങളുടെ അക്കൗണ്ട്", "not_checked"),
])
def test_levels(text, level):
    assert check_message(text)["level"] == level
