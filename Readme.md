# ⌨️ Typing Speed Test (Assembly Language - MASM x86)

## 📌 Overview

This project is a **Typing Speed Test program** developed in **8086 Assembly Language (MASM syntax)**. It measures the user's typing speed and accuracy by comparing typed input with a predefined sentence.

The program runs in a DOS environment and uses **BIOS + DOS interrupts** for input, output, and timing functionality.

---

## 🚀 Features

* 🧠 Predefined sentence for typing practice
* ⏱️ Measures time taken using system clock (INT 1Ah)
* ❌ Counts total typing mistakes
* ⌨️ Real-time character-by-character comparison
* 🖥️ Screen clearing and formatted console UI
* 📊 Displays final results (time + errors)

---

## 🧾 How It Works

1. Program displays a welcome screen and instructions
2. User presses any key to start the test
3. Timer starts using system clock ticks
4. User types the sentence:

   ```
   Software Engineer
   ```
5. Each typed character is compared with the target text:

   * ✔ Correct characters are accepted
   * ❌ Incorrect characters increase mistake counter
6. After completion:

   * Timer stops
   * Total time is calculated in seconds
   * Mistakes are displayed

---

## ⚙️ Technical Details

* **Language:** Assembly (8086 / MASM)
* **Memory Model:** Small
* **Interrupts Used:**

  * `INT 21h` → Input/Output operations
  * `INT 10h` → Screen control
  * `INT 1Ah` → System time (ticks)

---

## 🧮 Time Calculation Logic

* System clock ticks ≈ 18.2 per second
* Program approximates this as **18 ticks = 1 second**
* Formula:

```
seconds = (end_ticks - start_ticks) / 18
```

---

## 🛠️ How to Run

### 🔹 Using DOSBox + MASM/TASM

1. Install **DOSBox**
2. Install **MASM/TASM assembler**
3. Assemble the file:

   ```
   masm filename.asm
   link filename.obj
   ```
4. Run:

   ```
   filename.exe
   ```

---

## 📷 Output Preview

```
*** TYPING SPEED TEST ***
Type the following sentence exactly as shown:

Software Engineer

Press ANY KEY to start typing...

Test Completed!
Time taken (seconds): 5
Total mistakes: 2
```

---

## 🎯 Learning Outcomes

* Understanding of **interrupt-driven programming**
* Use of **system clock in assembly**
* String handling in low-level language
* Input/output without high-level libraries
* Basic performance measurement techniques

---

## 👨‍💻 Author

Developed as a **Computer Architecture / Assembly Language project** to demonstrate low-level programming concepts in x86 architecture.

---

## 📜 License

This project is for educational purposes only.


