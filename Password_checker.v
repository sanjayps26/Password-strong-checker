import getpass
import string


def check_password(password):
    """Return a score out of 5, a strength label and a list of tips."""
    score = 0
    tips = []

    if len(password) >= 8:
        score += 1
    else:
        tips.append("Use at least 8 characters.")

    if len(password) >= 12:
        score += 1
    else:
        tips.append("12 or more characters is much safer.")

    if any(c.islower() for c in password) and any(c.isupper() for c in password):
        score += 1
    else:
        tips.append("Mix uppercase and lowercase letters.")

    if any(c.isdigit() for c in password):
        score += 1
    else:
        tips.append("Add at least one number.")

    if any(c in string.punctuation for c in password):
        score += 1
    else:
        tips.append("Add at least one symbol such as ! @ # $.")

    common = ["password", "123456", "qwerty", "admin", "letmein", "welcome"]
    if password.lower() in common:
        score = 0
        tips.append("This is a very common password. Avoid it.")

    if score <= 2:
        label = "Weak"
    elif score <= 4:
        label = "Medium"
    else:
        label = "Strong"

    return score, label, tips


def main():
    print("=== Password Strength Checker ===")
    password = getpass.getpass("Enter a password to check: ")
    score, label, tips = check_password(password)

    print(f"\nScore: {score}/5")
    print(f"Strength: {label}")

    if tips:
        print("\nHow to improve:")
        for tip in tips:
            print(f" - {tip}")
    else:
        print("\nGreat password!")


if __name__ == "__main__":
  main()
