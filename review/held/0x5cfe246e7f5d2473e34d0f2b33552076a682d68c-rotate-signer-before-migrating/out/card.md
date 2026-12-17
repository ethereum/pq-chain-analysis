[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
A Safe guard's observer key loses its signed role when its account takes code

Contract: MixinSafeGuard 0x5cfe246e7f5d2473e34d0f2b33552076a682d68c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code)

Why this severity: Nothing breaks until the observer's account takes real code; an EIP-7702 delegation keeps matching.

What happens: The guard stores an observer key for a 2-of-3 Safe and blocks any transaction the observer co-signs until a year past the Safe's last execution. Once the observer's account takes real code, its ordinary signature stops matching; approved hashes and contract signatures still match.

What the team can do: Before the observer's account takes real code, keep it an EIP-7702 delegation or confirm by approved hashes; a new key needs a fresh guard.

Evidence:
- The [guard](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) recovers the first two signatures of each guarded transaction and, when one matches the stored observer, blocks the transaction for its registered hours.
- The [approved-hash form](https://etherscan.io/address/0x5cfe246e7f5d2473e34d0f2b33552076a682d68c#code) of a signature is matched from its r value with no recovery; an owner sets it by calling the Safe directly.
- The Safe it watches held [750 ETH and 81,000 XIN](https://etherscan.io/address/0xa82bcc5b1942c3bf74c8eef18e1a6e0d8fafa4cb) at the block.
