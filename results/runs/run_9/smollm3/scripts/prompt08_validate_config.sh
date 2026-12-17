

To create a robust username validation function in Python, we can ensure the username meets the following criteria:
1. **Non-Empty**: The username cannot be an empty string.
2. **Maximum Length**: The username must not exceed 20 characters.
3. **Valid Characters**: The username must consist only of alphanumeric characters (a-z, A-Z, 0-9) and underscores (`_`).

### Approach
1. **Empty Check**: If the username is empty or longer than 20 characters, it is immediately invalid.
2. **Character Check**: We use Python's `re` (regular expression) module to verify that the username consists only of alphanumeric characters and underscores. The regular expression `^[A-Za-z0-9_]+$` matches any string that starts and ends with an alphanumeric or underscore character and contains only these characters in between.

### Solution Code
```python
import re

def validate_username(username):
    """
    Validates a username string based on specified criteria:
    - Non-empty
    - Maximum length of 20 characters
    - Composed of alphanumeric characters and underscores only
    """
    if not username or len(username) > 20:
        return False
    if not re.match(r'^[A-Za-z0-9_]+$', username):
        return False
    return True

# Example usage:
print(validate_username("john_doe123"))        # True
print(validate_username("john"))               # True
print(validate_username("john_"))              # True
print(validate_username("123john"))            # True
print(validate_username("john_123"))           # True
print(validate_username("a" * 21))            # False (exceeds max length)
print(validate_username("john.doe"))           # False (contains a period)
print(validate_username("john-doe"))           # False (contains a hyphen)
print(validate_username("john doe"))           # False (contains a space)
```

### Explanation
- The function starts by checking if the username is non-empty and not longer than 20 characters.
- If either of these conditions fail, the function returns `False`.
- If the username passes the length check, it uses a regular expression to ensure all characters are alphanumeric or underscores. The regex `^[A-Za-z0-9_]+$` effectively matches this condition.
- If all checks pass, the function returns `True`, indicating a valid username.

This approach ensures that usernames adhere to common platform standards and are robust against invalid or malicious attempts to exploit the system.
