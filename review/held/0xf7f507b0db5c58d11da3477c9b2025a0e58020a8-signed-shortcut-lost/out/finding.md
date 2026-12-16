---
id: uniswapv3xpyt-f7f507b0-signed-shortcut-lost
format: 2
title: A Timeless vault-token holder whose account takes real code loses permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; the direct call
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  name: UniswapV3xPYT
  project: timeless
  code: verified
  code_url: https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code
  copies: 12
  family: 4a439a2995aec7880002080cc6c620f5
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  file: UniswapV3xPYT.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  file: UniswapV3xPYT.sol
  line: 154
  has: recoveredAddress == owner
  says: permit accepts only when the recovered address equals the owner argument the caller names, and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  file: UniswapV3xPYT.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value
  says: on a match, permit sets that holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  file: UniswapV3xPYT.sol
  line: 69
  has: allowance[msg.sender][spender] = amount
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  fn: totalSupply()(uint256)
  is: 0
  says: the token had no supply at the block
  for:
  - what
- id: asset-holding
  call: '0xc88a6d96fc61b0ed93968315195f5f92b4f08b57'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  is: 0
  says: the vault held none of its asset (the pop-USDC PYT) at the block
  for:
  - what
- id: team
  call: '0xf7f507b0db5c58d11da3477c9b2025a0e58020a8'
  fn: name()(string)
  is: Timeless Popcorn USD Coin Vault xPYT
  says: the token's on-chain name names the Timeless team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A Timeless vault token grants allowances without gas: a permit signature must recover to the holder the caller names. A holder whose account takes real code loses permit and must call approve; an EIP-7702 delegation still recovers. The token had no supply and its vault held no asset at the block.

## Evidence

- [permit](https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code) sets an allowance only when the signature recovers to the owner argument the caller names.
- [approve](https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code) sets the caller's own allowance without any signature, so the same act stays open by a direct call.

## Reviewer notes

### Mechanism

permit (the token's EIP-2612 function, lines 116-160) hashes the Permit struct with the owner's current nonce, recovers the signer with ecrecover (line 130), and requires the recovered address to be non-zero and equal to the owner argument the caller supplied (line 154) before setting allowance[recoveredAddress][spender] = value (line 156). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the require fails and the whole permit call reverts for a holder whose account takes real code; an account holding only an EIP-7702 delegation still recovers. approve (line 69) sets allowance[msg.sender][spender] with no signature, so the holder keeps a direct way to grant an allowance. selfPermit (line 1838) forwards permit for the caller in router flows and fails the same way. The runtime code holds no ERC-1271 isValidSignature selector, so a holder with code is never asked that way. The token's only recovery is permit's: one ecrecover in the verified source, as the study's scan also records. At the block the token had no supply (totalSupply 0) and the vault held none of its asset (the pop-USDC PYT), so no holder was affected at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none, and the isValidSignature selector is absent from the runtime code (check no-1271).
- Ruled out: a stored or replaceable signer key: permit compares the recovered address with the owner argument from the call, and the token has no owner or signer storage to rotate.
- Ruled out: a fixed gas amount given to the precompile: the code calls ecrecover plainly, and the study's scan records no constant gas amount for it, so PQ-14 does not apply.
- Ruled out: this address being implementation code or a retired copy: the scaffold read no proxy, and the address is its own token with its own name, supply and asset; the 11 other deployments of this code are separate copies with their own state and are not judged here.
- Ruled out: no replay is cited: the dossier lists no replays for this code family, and the study's trace windows record no recoveries for it.
- Ruled out: a PQ-18 sender-gas-limit issue beside this notice: the dossier lists no failing transaction for this code and no real recovery in its windows, so none is claimed.

### Questions

- The study's scan counts two other contracts whose code names or calls this address; which are they, and does any of them route permit for its users? Only event logs can say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
