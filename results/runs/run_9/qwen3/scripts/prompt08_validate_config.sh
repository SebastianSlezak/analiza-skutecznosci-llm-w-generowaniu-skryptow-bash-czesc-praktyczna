
This pattern means:
- `[^= ]+`: One or more characters that are **not** an equals sign or a space.
- `=`: Exactly one equals sign.
- `[^= ]+`: One or more characters that are **not** an equals sign or a space.

This ensures that the entire line contains only a `NAME=value` structure with **no spaces at all**.

---

### ✅ **Python Implementation**

