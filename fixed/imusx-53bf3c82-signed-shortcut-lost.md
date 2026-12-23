---
id: imusx-53bf3c82-signed-shortcut-lost
format: 2
title: dForce vMUSX permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53bf3c82f62b152800e0152db743451849f1aff9'
  name: iMUSX
  project: dforce
  code: verified
  code_url: https://etherscan.io/address/0xb88dc5aae0c26903230ebc9a6fbab8d511af9897#code
  proxy_of: '0xb88dc5aae0c26903230ebc9a6fbab8d511af9897'
  copies: 2
  family: caf6efe10d83a89680d0bff4bcecf641
  upgradeable: 'yes'
  admin: '0x4ff0455bcfbb5886607c078e0f43efb5de34def4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit signatures stop working for
  them.
evidence_level: source
checks:
- id: permit
  source: '0xb88dc5aae0c26903230ebc9a6fbab8d511af9897'
  file: contracts/TokenBase/Base.sol
  lines:
  - 542
  - 546
  has: _recoveredAddress != address(0) && _recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb88dc5aae0c26903230ebc9a6fbab8d511af9897'
  file: contracts/library/ERC20.sol
  lines:
  - 102
  - 108
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x53bf3c82f62b152800e0152db743451849f1aff9'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no vMUSX tokens exist at the block
  for:
  - what
- id: name
  call: '0x53bf3c82f62b152800e0152db743451849f1aff9'
  fn: symbol()(string)
  args: []
  is: vMUSX
  says: the token's symbol is vMUSX
  for:
  - what
- id: author
  source: '0xb88dc5aae0c26903230ebc9a6fbab8d511af9897'
  file: contracts/TokenBase/TokenERC20.sol
  line: 8
  has: '@author dForce'
  says: the verified source names dForce as its author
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
- who: r-53bf3c82, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: dForce vMUSX proxy permit ECDSA-only (Base.sol 542-546), approve open (ERC20.sol
    102-108); supply 0. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: imusx-53bf3c82-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "416e61fb9ae219be3c7199be7d7a40cb8c85bcd249aacc9a8b3f5fc1bec28887"
related: []
---

## What happens

This dForce vMUSX token lets a holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Its supply is zero, so no holder is affected today.

## Evidence

- [permit](https://etherscan.io/address/0xb88dc5aae0c26903230ebc9a6fbab8d511af9897#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xb88dc5aae0c26903230ebc9a6fbab8d511af9897#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs iMUSX. permit (Base.sol, lines 512-549) requires the deadline not passed, builds the EIP-712 digest with the owner's nonce, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner, then increments the nonce and calls _approve. There is no ERC-1271 branch. approve (ERC20.sol, lines 102-108) calls _approve for msg.sender with no modifier, so the same allowance is open by a direct call. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (Base.sol lines 542-546).
- Ruled out: a pause or role check on permit or approve: neither has a modifier; permit only checks the deadline (line 521).
- Ruled out: a rated issue: no fixed gas amount is given to ecrecover in permit, and no other party holds a permit and acts on it later.
- Ruled out: holders at the block: totalSupply() is 0, so the notice concerns future holders only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
