---
id: petoron-ce675d63-signed-shortcut-lost
format: 2
title: Petoron permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost, after a holder moves to real code; approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  name: Petoron
  code: verified
  code_url: https://etherscan.io/address/0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit before their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: recover
  source: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  file: contracts/Petoron.sol
  line: 200
  has: address signer = ecrecover(digest, v, r, s);
  says: the permit signature is recovered with ECDSA and nothing else
  for:
  - action
  - what
- id: match
  source: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  file: contracts/Petoron.sol
  line: 139
  has: if (recovered != owner) revert InvalidSignature();
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  file: contracts/Petoron.sol
  line: 141
  has: allowance[owner][spender] = value;
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  file: contracts/Petoron.sol
  lines:
  - 77
  - 81
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ptat
  source: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  file: contracts/Petoron.sol
  lines:
  - 153
  - 155
  has: permit(owner, spender, value, deadline, v, r, s);
  says: permitAndTransferFrom goes through the same permit check
  for:
  - what
- id: live
  call: '0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: at the block a permit call reaches the signature check and fails there (InvalidSignature), not on a pause
    or deadline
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
- who: r-ce675d63, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "932ec95e322684129de446213342189d04de1da5f183723cffb23c881e997efc"
related: []
---

## What happens

The Petoron token lets a holder set an allowance with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit or permitAndTransferFrom; approve keeps working, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xce675d637bb5e3adafdc4d1e475a35d75f6d95bc#code) sets the allowance only if the ECDSA-recovered address equals the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 118-143) checks the deadline (line 125), builds the EIP-712 digest with the owner's nonce, and calls _recover (lines 195-203), which rejects high s, a v other than 27 or 28, and a zero result, then calls ecrecover. permit reverts unless the recovered address equals owner (line 139), then writes allowance[owner][spender] (line 141). permitAndTransferFrom (lines 145-156) calls permit, requires msg.sender == spender, and calls transferFrom. approve (lines 77-81) and increaseAllowance write the caller's allowance without a signature. A permit call with a bad signature at the block reverts with InvalidSignature, so no pause or other guard closes the path. The contract has no owner, pause or role; the scaffold read it as not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: _recover (lines 195-203) only calls ecrecover.
- Ruled out: a fixed gas amount: ecrecover is a Solidity builtin call that forwards the available gas, so nothing breaks with nobody migrating.
- Ruled out: a closed path: a permit call at the block reaches the signature check and reverts with InvalidSignature (0x8baa579f), not with an expiry or pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
