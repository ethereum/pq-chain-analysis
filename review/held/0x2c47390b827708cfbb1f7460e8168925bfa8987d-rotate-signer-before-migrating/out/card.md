[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FoxGame's future signer must be rotated before that account takes real code

Contract: FoxGame 0x2c47390b827708cfbb1f7460e8168925bfa8987d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code)

Why this severity: Nothing runs yet; once initialized, a signer whose account takes real code is refused until the owner replaces its key.

What happens: FoxGame's claim function releases staked NFTs and mints $CARROT only with an ECDSA signature from its stored signer. It was never initialized: owner and signer are unset, and it holds no ETH. Anyone can initialize it, become owner and set a signer; a signer whose account takes real code is refused.

What the team can do: Set a signer whose account stays free of real code; replace it with setSignVerifier before it moves (EIP-7702 delegations keep working).

Evidence:
- The [verified source](https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code) recovers the claim signature with ECDSA and compares it with the stored signer, which only the owner can replace.
- The [contract](https://etherscan.io/address/0x2c47390b827708cfbb1f7460e8168925bfa8987d#code) was never initialized: owner and signer are unset, initialize succeeds for any caller, and it holds no ETH.
