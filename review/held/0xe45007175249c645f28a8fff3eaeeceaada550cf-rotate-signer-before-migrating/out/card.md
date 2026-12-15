[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
1INCH airdrop accounts must claim before taking real code

Contract: SignatureMerkleDrop128 0xe45007175249c645f28a8fff3eaeeceaada550cf
Found by: eip-8151-impact · Only the account's own signature releases its funds or rights; if the account moves to real code first, they stay locked.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe45007175249c645f28a8fff3eaeeceaada550cf#code)

Why this severity: A listed account that moves to real code before claiming loses its claim; the contract is empty now.

What happens: This airdrop pays a 1INCH allocation to the receiver a listed account signs for with ECDSA. An account that moves to real code can no longer claim; an EIP-7702 delegation keeps working. It holds no 1INCH and no ETH, so claims fail until someone refills it.

What the team can do: Claim any open allocation before moving the listed account to real code.

Evidence:
- [claim](https://etherscan.io/address/0xe45007175249c645f28a8fff3eaeeceaada550cf#code) recovers the account from the signature and checks it in the Merkle tree; rescueFunds is owner-only.
