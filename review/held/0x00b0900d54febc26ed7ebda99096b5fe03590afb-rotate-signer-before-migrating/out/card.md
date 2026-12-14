[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Rotate the signer key before its account takes real code

Contract: unnamed 0x00b0900d54febc26ed7ebda99096b5fe03590afb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 4 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code)

Why this severity: The signed path stops once the signer's account takes real code; the owner can install another key first.

What happens: A signed call passes only when the recovered address equals the key in storage that signer() returns. The owner replaces it with setSigner; queue, trades and volume read zero. Once the signer's account takes real code, recovery returns nothing and signed calls revert until a new key is set.

What the team can do: Call setSigner with a new key before the signer's account takes real code.

Evidence:
- [signer()](https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code) returns 0xA10e561A9679ecf68CEf0260a8F95A6117876F1d, the address in storage slot 2; that account has no code.
- [The code](https://etherscan.io/address/0x00b0900d54febc26ed7ebda99096b5fe03590afb#code) compares the recovered address with slot 2 and reverts 0x05312688 when they differ: a call with no valid signature is refused, and so is a well-formed signature that recovers another address.
- [The owner](https://etherscan.io/address/0x0bd668F035Fc723e506882FD177D19C02744a808) is a key with no code that has sent 5 transactions; setSigner from it does not revert, from another account it reverts NotOwner.
