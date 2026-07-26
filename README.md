# TartanBank Nightly Toolkit

This toolkit processes a branch's daily transactions, updates account balances, detects suspicious activity, and creates a daily report.

## Quiz result

`quiz_result.png` contains a successful run of `quiz.sh` with a score of **4/4**.

## Bash and Python

Bash is used to prepare and run the project. `setup.sh` creates the required folders, `secure_creds.sh` secures the operator password, and `run.sh` runs the whole process and prints a summary.

Python handles the banking logic. `src/bank.py` contains the account classes, and `src/process.py` reads the transaction file, processes the transactions, and generates the report.

## Hardest part

The hardest part was making Bash and Python work together. I solved it by testing each script separately before connecting them.

## Running the project

```bash
git clone https://github.com/mag-codes/msit-tartanbank-toolkit.git
cd msit-tartanbank-toolkit
chmod +x setup.sh run.sh
./run.sh
```