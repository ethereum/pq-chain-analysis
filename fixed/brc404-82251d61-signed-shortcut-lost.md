---
id: brc404-82251d61-signed-shortcut-lost
format: 2
title: SATS holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  name: BRC404
  code: verified
  code_url: https://etherscan.io/address/0x82251d61c3d740de0802a64929c0b86f96c23883#code
  copies: 5
  family: fdbbbc9b929bcd4f6db8cd7d6e5fedee
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve from the holder's own address instead of signing a permit after moving the account to real
  code.
evidence_level: source
checks:
- id: name
  call: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  fn: symbol()(string)
  is: SATS
  says: the token's symbol is SATS
  for:
  - what
- id: supply
  call: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  fn: totalSupply()(uint256)
  is: '200000088000000000000000000'
  says: tokens exist at this address
  for:
  - notes
- id: minted
  call: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  fn: erc721TotalSupply()(uint256)
  is: '0'
  says: _minted is 0, so permit's value guard refuses no value
  for:
  - notes
- id: permit-recover
  source: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  file: contracts/ERC404.sol
  line: 309
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  file: contracts/ERC404.sol
  line: 333
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-set
  source: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  file: contracts/ERC404.sol
  line: 337
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets the owner's allowance
  for:
  - evidence-1
- id: approve-direct
  source: '0x82251d61c3d740de0802a64929c0b86f96c23883'
  file: contracts/ERC404.sol
  line: 154
  has: allowance[msg.sender][spender_] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-82251d61, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SATS (BRC404, ERC404): permit checks only ecrecover against the owner (no ERC-1271, no pause);
    approve stays open. 2e26 supply. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "3e094ceb7a559460d029803c084b66901a5e5fb33509ea4ffc1448bbc3f570bb"
related: []
---

## What happens

This SATS token lets a holder grant an allowance with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x82251d61c3d740de0802a64929c0b86f96c23883#code) recovers the signer with ecrecover and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x82251d61c3d740de0802a64929c0b86f96c23883#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 287-340) checks the deadline (line 296), refuses values in (0, _minted] (line 300; _minted is 0 at the block, so this refuses nothing), refuses a zero spender (line 304), then recovers the signer with the ecrecover builtin (line 309), which forwards all gas, and requires it to be non-zero and equal to owner_ (line 333) before setting allowance[owner_][spender_] (line 337). There is no ERC-1271 branch. approve (lines 125-160) sets allowance[msg.sender][spender_] for any value above _minted or zero (line 154). Under EIP-8151 a holder whose account has real code no longer recovers, so its permits fail; it can still call approve itself. No pause flag, role or owner guard sits on either path. The token is immutable: no proxy slot, and the factory 0x4f5b…b6f9 can only set URIs, mint, burn and whitelist.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 287-340).
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: no pause or role guard on permit; the deadline is per signature and the value guard refuses nothing while erc721TotalSupply() is 0 at the block.
- Ruled out: an unused address: totalSupply() is 2e26 at the block, so tokens exist at this address; activity was not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
