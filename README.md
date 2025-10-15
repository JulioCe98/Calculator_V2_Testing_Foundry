# 🧮 Solidity Calculator (Foundry Project)

A simple **Solidity Calculator** built and tested with **Foundry**, supporting the main arithmetic operations with both **unit tests** and **fuzzing tests**.

---

## ⚙️ Features

| Function | Description | Access |
|-----------|--------------|---------|
| `add(int a_,  int b_)` | Adds two integers. | Public |
| `substract(int a_,  int b_)` | Subtracts one integer from another. | Public |
| `multiply(int a_,  int b_)` | Multiplies two integers. | Public |
| `divide(int a_,  int b_)` | Divides `a` by `b`, protected by `onlyAdmin`. | Only Admin |

---

## 🔐 Access Control

The contract defines an `admin` (the deployer) who is the only one allowed to execute the `divide()` function:

---

## 🧠 Contract Summary

- Uses **int256** for arithmetic operations.  
- Stores the last operation result in a `result` variable.  
- Validates **multiple overflow and underflow cases**.  
- Restricts **division access** to the admin.

---

## 🧪 Testing (Foundry)

Each function has:

- ✅ **Unit Testing** → Validates correct behavior with fixed inputs.  
- 🔄 **Fuzzing Testing** → Automatically tests with random inputs to detect edge cases and overflows.

### 🧩 Example Test Categories

| Test Type   | Description |
|--------------|-------------|
| Unit Tests   | Checks if add, substract, multiply, and divide return the correct result. |
| Fuzz Tests   | Generates random values for each operation and validates outputs. |


---
## 🧱 Project Structure

| Folder | File |
|---------|------|
| `src/`  | `Calculator.sol` |
| `test/` | `CalculatorTest.t.sol` |

## 🏁 License

**MIT License © 2025 — Made by Julio 💪🔥**
