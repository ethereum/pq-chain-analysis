---
id: predtoken-5d03a83f-signed-shortcut-lost
format: 2
title: Pre:D token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only signed approvals; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  name: PreDToken
  code: verified
  code_url: https://etherscan.io/address/0x5d03a83f521cc3e799312b05d860129e58777f0e#code
  copies: 2
  family: 49b2583e159d296ee8fca324ebbe79a3
  admin: '0x80abed2301834ff8ec5ab5ec503edfc9882aa05c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Pre:D holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: inherits
  source: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  file: src/PreDToken.sol
  line: 7
  has: contract PreDToken is ERC20, Owned {
  says: PreDToken inherits solmate ERC20, whose permit and approve it does not override
  for:
  - justification
  - what
- id: ecdsa
  source: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the built-in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's other guard is the deadline the caller passes
  for:
  - notes
- id: match
  source: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit reverts with INVALID_SIGNER unless the recovered address is non-zero and equals the owner named in
    the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-recovery
  call: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature recovers zero reverts with INVALID_SIGNER
  for:
  - justification
  - what
- id: approve
  source: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds
  for:
  - justification
  - what
- id: name
  call: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  fn: name()(string)
  is: Pre:D
  says: the token's name is Pre:D
  for:
  - what
- id: supply
  call: '0x5d03a83f521cc3e799312b05d860129e58777f0e'
  fn: totalSupply()(uint256)
  is: '2491947635999999997902848'
  says: about 2.49 million Pre:D exist at the block
  for:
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
- who: r-5d03a83f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PreDToken (Pre:D) at 0x5d03a83f is a standalone token (not a proxy). It inherits solmate ERC20,
    and that ERC20''s permit is the only signed path: it recovers the signer with plain ecrecover, forwarding all
    gas, and requires a non-zero result equal to owner. It has no ERC-1271 path. Under EIP-8151 a holder whose account
    takes real code gets INVALID_SIGNER from permit. A direct approve still sets that holder''s allowance with no
    signature, and an EIP-7702 delegation keeps permit working. The path is live at block 26438999: totalSupply
    is about 2.49M Pre:D, and permit''s only guards are the deadline and the signature. owner() is a Safe 1.3.0,
    2-of-2. Its owner functions (setMinter, setWhitelist) do not touch permit. Rated INFORMATIONAL, PQ-19 migration
    notice (signed-shortcut-lost). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks confirm live ECDSA-only permit and surviving direct approve, matching PQ-19; supply and name checks pass, and no duplicate is listed."
  claims: "b3e13384ba0bd9e7df6ed2110c20c05bca7e8c219378e9b66225b41f8051eaa6"
related: []
---

## What happens

Pre:D tokens (about 2.49 million exist at the block) can be approved by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5d03a83f521cc3e799312b05d860129e58777f0e#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

PreDToken inherits solmate ERC20 and Owned (PreDToken.sol line 7) and overrides only transfer and transferFrom, adding a whitelist check; it does not override permit or approve. permit (ERC20.sol lines 116-160) checks the caller's deadline (line 125), builds the EIP-712 digest with the owner's nonce, recovers it with the built-in ecrecover (line 130) and requires the recovered address to be non-zero and equal to owner (line 154) before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts with INVALID_SIGNER, the revert a call with an all-zero signature gets at the block. approve (lines 68-74) sets the caller's own allowance with no signature; a direct call returns true at the block. permit has no pause or flag: its guards are the caller's deadline and the signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20.sol lines 116-160).
- Ruled out: a closed path: permit carries no pause or flag, only the caller's deadline and the signature (lines 125, 154), and about 2.49 million Pre:D exist at the block.
- Ruled out: a rated issue: the recovery is the built-in ecrecover with all gas (line 130), and no other party holds a permit that the token checks later; nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
