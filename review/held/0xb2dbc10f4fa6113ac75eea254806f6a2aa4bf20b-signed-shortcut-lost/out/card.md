[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY Treehouse ETH holders lose permit when their accounts take real code

Contract: PendleTreeHouseETHSY 0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code)

Why this severity: Only a holder whose account takes real code loses permit; a direct approve still sets the same allowance.

What happens: SY Treehouse ETH is a share token: 54.54 shares outstanding, and it holds 54.54 tETH. A holder can approve a spender by ECDSA permit instead of a transaction. A holder whose account takes real code loses permit; a direct approve still works. An EIP-7702 delegation keeps working.

What the team can do: Tell holders that a permit signature stops working once their account takes real code, and that a direct approve still sets the allowance.

Evidence:
- [permit](https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code) recovers the signer with ECDSA and requires it to be the holder; the code never asks the holder's account.
- [A permit](https://etherscan.io/address/0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b#writeContract) signed by the account it names is accepted; one naming another account is refused.
- [approve](https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code) sets the caller's own allowance with no signature; 54.54 shares are outstanding.
