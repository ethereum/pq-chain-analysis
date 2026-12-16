---
id: slstoken-1dafac57-signed-shortcut-lost
format: 2
title: SLS holders lose signed delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation fails for a holder whose account takes real code; a direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  name: SLSToken
  code: verified
  code_url: https://etherscan.io/address/0x1dafac57c2f74cbc2736486309a009880ce4cbfc#code
  copies: 2
  family: 35165c5f0eda1114aba52e146fe1abf4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell SLS holders whose accounts will take real code to call delegate directly; their signed delegations
  stop working.
evidence_level: source
checks:
- id: token
  source: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  file: SLSToken.sol
  line: 165
  has: contract SLSToken {
  says: this address runs the SLSToken contract
  for:
  - what
- id: name
  call: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: name()(string)
  is: Slicer.Finance
  says: the token's name at the block is Slicer.Finance
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: symbol()(string)
  is: SLS
  says: the token's symbol at the block is SLS
  for:
  - evidence-3
  - what
- id: supply
  call: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: totalSupply()(uint256)
  is: 100100000000026000000000000000000000
  says: the token has a total supply at the block
  for:
  - evidence-3
- id: self-balance
  call: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  is: 100000000000000000000000000000000000
  says: the contract holds 1e35 of its own SLS tokens at the block
  for:
  - notes
- id: recover
  source: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  file: SLSToken.sol
  line: 486
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  file: SLSToken.sol
  lines:
  - 487
  - 490
  has: return _delegate(signatory, delegatee);
  says: delegateBySig rejects a zero signer and delegates for the recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  file: SLSToken.sol
  line: 545
  has: _delegates[delegator] = delegatee;
  says: _delegate records the delegate for the delegator
  for:
  - evidence-2
  - what
- id: direct
  source: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  file: SLSToken.sol
  lines:
  - 446
  - 447
  has: return _delegate(msg.sender, delegatee);
  says: delegate does the same for the caller directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000bEEF'
  is: 0x
  says: an account delegates by calling delegate directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: no-erc1271
  selector: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature function
  for:
  - notes
- id: no-proxy
  storage: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x1dafac57c2f74cbc2736486309a009880ce4cbfc'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1dafac57, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SLSToken at 0x1dafac57c2f74cbc2736486309a009880ce4cbfc: delegateBySig recovers the signer with
    ecrecover and reverts on a zero signer (SLSToken.sol lines 486-490); delegate(address) calls _delegate(msg.sender,
    delegatee) directly (lines 446-447). LOW -> INFORMATIONAL PQ-19, liveness: a holder whose account takes real
    code loses only the signed delegation; a direct delegate call still works. The contract holds 1e35 of its own
    unpriced SLS tokens at the block. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SLSToken delegateBySig recovers the signer with ecrecover and requires it non-zero (lines 486-490), while delegate calls _delegate(msg.sender, delegatee) directly (446-447); the PQ-19 migration notice holds."
  claims: "5b75ec60d8919cb48e466acac74ca0889c30032810fc782349938f16826184a5"
related: []
---

## What happens

SLSToken is the Slicer.Finance (SLS) token; holders can delegate votes. delegateBySig recovers the signer of an ECDSA signature and sets that account's delegate. If the holder's account takes real code the signed path stops; delegate still works directly, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1dafac57c2f74cbc2736486309a009880ce4cbfc#code) recovers the signer with ecrecover and delegates for that address.
- [delegate](https://etherscan.io/address/0x1dafac57c2f74cbc2736486309a009880ce4cbfc#code) does the same for the caller directly, with no signature.
- [The token](https://etherscan.io/address/0x1dafac57c2f74cbc2736486309a009880ce4cbfc#readContract) reports the name Slicer.Finance, symbol SLS and a total supply at the block.

## Reviewer notes

### Mechanism

delegateBySig (SLSToken.sol, lines 450-490) builds an EIP-712 digest over DELEGATION_TYPEHASH, delegatee, nonce and expiry, recovers signatory with ecrecover (line 486), requires it non-zero, the nonce to match nonces[signatory]++ and now <= expiry, then calls _delegate(signatory, delegatee) (line 490). _delegate (lines 540-550) sets _delegates[delegator] = delegatee and moves the delegator's balance votes through _moveDelegates. delegate(address) (lines 446-447) calls _delegate(msg.sender, delegatee), the same state change without a signature. There is no ERC-1271 path and no fixed gas call. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so delegateBySig reverts at line 487 for such a holder; delegate still works by direct call, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a stored-key or fixed-signer pattern: the recovered address is the delegator itself, not compared with a stored key; _delegate(signatory, delegatee) records it (recover, bysig, set).
- Ruled out: Not an exit that needs a signature: delegate(address) does the same for msg.sender directly, and a direct call from another account succeeds (direct, direct-call).
- Ruled out: No ERC-1271 path: neither ERC-1271 selector is present in the runtime code (no-erc1271, no-erc1271-legacy).
- Ruled out: No fixed gas amount and no replay: delegateBySig calls Solidity's ecrecover builtin with all gas; the dossier lists no replay or failing transaction (recover).
- Ruled out: Not a PQ-15 recheck: the signature is checked and used in the same call (recover, bysig).
- Ruled out: Not a proxy and no upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo function (no-proxy, no-upgrade).
- Ruled out: The address is the token itself, not an implementation: it answers name Slicer.Finance, symbol SLS and totalSupply at the block; it also holds 1e35 of its own SLS tokens (name, symbol, supply, self-balance).
- Ruled out: The row records a second address running this code; this card is about this address alone.
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a migration notice where the direct call keeps the same act open (direct, direct-call, eip).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
