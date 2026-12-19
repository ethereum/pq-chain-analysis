---
id: synthetictoken-04341862-signed-shortcut-lost
format: 2
title: plDXY-BULL holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  name: SyntheticToken
  project: plether
  code: verified
  code_url: https://etherscan.io/address/0x043418626f7830a50bcaf5fc29c8e3d8a20fd859#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of permit before moving a holder account to real code.
evidence_level: source
checks:
- id: name
  call: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  fn: name()(string)
  is: Plether Dollar Index Bull
  says: the token's name
  for:
  - what
- id: permit-recover
  source: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: splitter
  call: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  fn: SPLITTER()(address)
  is: '0xc73f06d6e16209e992017974c988126d75112c23'
  says: the splitter that alone mints and burns the token
  for:
  - what
- id: paused
  call: '0xc73f06d6e16209e992017974c988126d75112c23'
  fn: paused()(bool)
  is: 'true'
  says: the splitter is paused at the block
  for:
  - what
- id: owner-live
  nonce: '0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b'
  is: 619
  says: the splitter's owner is an account that has sent transactions
  for:
  - notes
- id: unpause
  selector: '0xc73f06d6e16209e992017974c988126d75112c23'
  fn: unpause()
  says: the splitter's code has an unpause function
  for:
  - notes
- id: team
  source: '0x043418626f7830a50bcaf5fc29c8e3d8a20fd859'
  file: src/SyntheticToken.sol
  line: 9
  has: contact@plether.com
  says: the verified source names Plether as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-04341862, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9c7c9be03ced6d4e7a9cf9c2708fbd6f57b6202af81e5f467064eb33324af9cd"
related: []
---

## What happens

Plether Dollar Index Bull is a token that lets a holder approve a spender directly or by an ECDSA-signed permit. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation. No tokens exist at the block, and the splitter that mints them is paused.

## Evidence

- [permit](https://etherscan.io/address/0x043418626f7830a50bcaf5fc29c8e3d8a20fd859#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

SyntheticToken inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol, lines 42-65) checks the deadline, builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (ECDSA.sol, tryRecover, line 190: ecrecover) and reverts with ERC2612InvalidSigner unless the recovered address equals owner, then sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner with real code, ECDSA.recover reverts, so permit fails for that owner. ERC20.approve (lines 120-124) sets the same allowance for msg.sender with no signature. The token has no owner and no pause; mint and burn are limited to the immutable SPLITTER, which is 0xc73f06d6e16209e992017974c988126d75112c23. At the block totalSupply is 0 and the splitter's paused() returns true; its owner 0x5a71a4094ec81165ada48aa4c27da48ec27e0d6b is an account with no code and nonce 619, and the splitter's code has an unpause() selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (ERC20Permit.sol line 59).
- Ruled out: a path closed for good: the splitter is paused, but its owner is a used account with no code and the splitter has unpause(), so minting could restart.
- Ruled out: a rated issue: nobody else holds a permit that this contract checks later, and no fixed gas amount is given to the recovery; flashLoan takes no signature.
- Ruled out: funds at stake today: totalSupply is 0 and the address holds no ETH or priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
