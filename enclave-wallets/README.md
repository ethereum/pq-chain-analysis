# Who may send a payment from the 89 enclave co-signed wallets (#6072)

All 89 wallets in `wallets.txt` are 52-byte forwarders to one fixed code, `0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac`. They are one design.

- **No caller gate can exist in this code.** Its 5,911 bytes hold no CALLER and no ORIGIN opcode (`opcodes.py`), so no function can tell who sends.
- **A stranger can send each real payment.** Nine wallets have ever paid. The latest spend (`0x865cc004`) and the latest heir claim (`0xc0c3a6b4`) of each, 12 calls, pass one block before they were mined when an unrelated account sends them. With one digit of the target or amount changed, each is refused (`stranger-real.py`).
- **The same holds for all 89.** With test keys written in the client and enclave slots, a spend that both signed passes from an unrelated account. One without the enclave's signature is refused (`stranger-test-keys.py`).
- **In practice one account sends.** All 183 transactions that called a spend or an heir claim came from `0x8e98aeea7d21ab6466ab9e06dc91d6f84c8ab0d4`, which also deployed every wallet (Xatu, blocks 26,083,806 to 26,726,000).
- **The users' keys cannot send.** The 267 client, enclave and heir keys are all different. At block 26,726,400 no client or enclave key had sent a transaction, and at block 26,730,000 none of the 267 held ETH.

The scripts read paths of the machine they ran on; results are in `output.txt`.
