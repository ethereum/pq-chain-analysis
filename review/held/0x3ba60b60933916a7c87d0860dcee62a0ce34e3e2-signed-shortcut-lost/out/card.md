[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Relayed calls stop for users whose accounts take real code

Contract: ERC2771Forwarder 0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2#code)

Why this severity: Only the relayed path is lost; the user still calls the target contract directly, so nothing is locked.

What happens: This Juicebox forwarder relays a call when the user signs it with ECDSA. It has no owner or pause, and was used in the last 90 days. A user whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the user can still call the target directly.

What the team can do: Tell users to call Juicebox contracts directly, not through signed relayed requests, before moving their accounts to real code.

Evidence:
- [The forwarder](https://etherscan.io/address/0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2#code) recovers the signer with ECDSA only and reverts unless it equals the request's sender.
- [A relayed request](https://etherscan.io/tx/0x63cf351ff284fca148d0d691b8080c2860dbf5366b0d47b627be446b07bb99b9) launched a fund through a contract that trusts this forwarder and also takes direct calls.
