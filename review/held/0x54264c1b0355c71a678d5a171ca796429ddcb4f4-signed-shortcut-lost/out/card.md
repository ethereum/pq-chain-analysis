[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY-REZtake holders lose permit when their account takes real code

Contract: PendleERC20SY 0x54264c1b0355c71a678d5a171ca796429ddcb4f4 · project pendle
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)

Why this severity: A holder whose account takes real code loses permit; a direct approve still sets the same approval.

What happens: The SY-REZtake token lets holders set spending approvals with an ECDSA permit signature. After the change, permit fails for a holder whose account takes real code; an EIP-7702 delegation still works. The holder can still approve by calling the token directly, so only a way of signing is lost.

What the team can do: Approve spenders by calling the token directly before moving your account to real code; permit will stop working.

Evidence:
- permit recovers the signer with the precompile and requires it to be the owner before setting the approval: [verified source](https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)
- The same approval is available by calling approve from the holder's own address, with no signature: [verified source](https://etherscan.io/address/0x54264c1b0355c71a678d5a171ca796429ddcb4f4#code)
