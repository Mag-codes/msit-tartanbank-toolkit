import sys
from bank import Account, Ledger


def main():
    input_path = sys.argv[1]
    output_path = sys.argv[2]

    ledger = Ledger()
    deposits = []

    with open(input_path) as f:
        lines = f.readlines()

    for line in lines[1:]:              # skip the header row
        line = line.strip()
        if line == "":
            continue
        account_id, tx_type, amount = line.split(",")
        amount = float(amount)
        ledger.apply(account_id, tx_type, amount)
        if tx_type == "deposit":
            deposits.append(amount)

    total_deposits = sum(deposits)
    if len(deposits) > 0:
        average_deposit = total_deposits / len(deposits)
    else:
        average_deposit = 0.0

    total_transactions = 0
    for acc in ledger.accounts.values():
        total_transactions += acc.transaction_count

    with open(output_path, "w") as report:
        report.write("TartanBank Nightly Report\n")
        report.write("=========================\n\n")

        report.write("Final account balances:\n")
        for acc_id, acc in ledger.accounts.items():
            report.write(f"  {acc_id}: {acc.balance:.2f}\n")

        report.write(f"\nTotal transactions processed: {total_transactions}\n")

        report.write("\nFlagged (declined) withdrawals:\n")
        if len(ledger.flagged) == 0:
            report.write("  None\n")
        else:
            for acc_id, amount in ledger.flagged:
                report.write(f"  {acc_id} tried to withdraw {amount:.2f}\n")

        report.write(f"\nTotal value of all deposits: {total_deposits:.2f}\n")
        report.write(f"Average deposit amount: {average_deposit:.2f}\n")


main()
