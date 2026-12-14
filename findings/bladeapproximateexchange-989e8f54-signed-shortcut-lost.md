---
id: bladeapproximateexchange-989e8f54-signed-shortcut-lost
format: 2
title: Blade pool LP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  name: BladeApproximateExchange
  code: verified
  code_url: https://etherscan.io/address/0x989e8f547fbca65f4fb0af41e50e4058e6c68166#code
  copies: 2
  family: 29a62d15ef4c6787853ea55195cdf51b
  upgradeable: 'no'
  admin: '0xa372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - evidence-1
  - what
- id: permit-entry
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 52
  has: ) public virtual {
  says: permit is public with no pause modifier
  for:
  - what
- id: permit-guards
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit's first guard is its deadline
  for:
  - what
- id: permit-nonce
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 57
  has: _useNonce(owner)
  says: permit consumes the holder's nonce
  for:
  - what
- id: lp-name
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/variants/BladeApproximateExchange.sol
  line: 16
  has: contract BladeApproximateExchange is BladeCommonExchange, ERC20Permit {
  says: the pool contract is its own LP token with ERC20Permit
  for:
  - what
- id: approve
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: quote-signer
  source: '0x989e8f547fbca65f4fb0af41e50e4058e6c68166'
  file: contracts/base/BladeCommonExchange.sol
  line: 139
  has: BladeSignatureLib.verifyDigestSignature(digest, sig, DESIGNATED_SIGNER);
  says: swap, deposit and withdrawal quotes are checked against the fixed signer, a separate issue
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-989e8f54, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''no LP tokens exist yet'' implies none ever existed, but tx 0xf46f065d... at block 23,700,840
    minted 20 LP tokens; the card should say none exist at the block, earlier deposits having been withdrawn (the
    card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter''s wording objection applied: no LP tokens exist at the block (not ''yet''); the rest holds,
    PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder with ECDSA.recover (ERC20Permit.sol:61-66), approve (ERC20.sol:126-128) remains, no ERC-1271; path stated live with totalSupply 0 read at the block"
  claims: "3bbd491fa517d784ca0cc2f4d27a3e7d2c0cbf6967decd17c3a02cf68bcdb9c0"
related: []
---

## What happens

This Blade pool's LP-token permit sets an allowance only if ECDSA recovers the holder. Nothing pauses it; it checks a deadline and a nonce. It is live; no LP tokens exist at this block. A holder whose account takes real code loses permit but can still approve; EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x989e8f547fbca65f4fb0af41e50e4058e6c68166#code) sets an allowance only if ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x989e8f547fbca65f4fb0af41e50e4058e6c68166#code) lets a holder set the same allowance itself, with no signature.

## Reviewer notes

### Mechanism

BladeApproximateExchange inherits OpenZeppelin ERC20Permit for its LP token (BladeApproximateExchange.sol line 16). permit (ERC20Permit.sol lines 44-66) is public with no modifier, reverts past the deadline (line 53), uses the holder's nonce (line 57), recovers the EIP-712 digest with ECDSA (line 61) and reverts unless the result equals the owner named in the call (line 62), then sets the allowance. approve (ERC20.sol lines 126-128) sets the caller's own allowance with no signature. ECDSA.recover uses the ecrecover builtin with all remaining gas, so nothing breaks unless a holder's account takes real code. totalSupply is 0 at the block, so no holder can use permit for anything at this block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the runtime code.
- Ruled out: direct-path: approve (ERC20.sol lines 126-128) gives the same allowance from the holder's own call.
- Ruled out: path-closed: permit has no pause or phase guard (lines 44-52); only the deadline and nonce apply.
- Ruled out: other issue on this contract: swaps, deposits and single-asset withdrawals need a quote signed by the immutable DESIGNATED_SIGNER (BladeCommonExchange.sol line 139); that is a separate fixed-signer notice, not this one.
- Ruled out: breaks-by-itself: no replay of this code family is listed, and the recovery is OpenZeppelin's ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
