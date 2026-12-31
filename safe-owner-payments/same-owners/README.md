# Whose money: paying Safes under the same owners, and money that passed through an owner

Read up to block 26,738,500 for #6677 and #6921. Scripts name paths of the session's machine.

| File | What it holds |
|---|---|
| `payers.jsonl`, `payers.py` | Who left the most in each of 197 open multisig wallets. `full: false`: one of its lists has over 12,000 rows and only the first 12,000 were read |
| `shared-owners.txt`, `share2.py` | The payers that are Safes whose owners, shared with the wallet's, meet both thresholds at the block. Check the payment's block before you use one: `gnosissafe-bd3b77d0` failed there |
| `paying-safes.jsonl`, `paying-safes.py` | Who paid into each of the 51 paying Safes, and what their owners paid in (`I`) and took out (`U`) |
| `sources.txt`, `p36b.py` | Their largest sources: another Safe under the same owners, or an account that gave an owner ETH |
| `limb2.py` | One payer's share of a signer's ETH at each run of a Safe, in proportion and newest first |
| `passed-through.txt`, `apart.py`, `passthru2.py` | Money that reached an owner within a week before it paid the Safe, and whether that payer gave the owner ETH apart from it |
