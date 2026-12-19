---
id: vaultv2-1a25fe8c-signed-shortcut-lost
format: 2
title: VaultV2 depositors lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a depositor's account takes real code, but approve grants the same allowance, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a25fe8c8d13589d5f4b276557428a4357a06069'
  name: VaultV2
  code: verified
  code_url: https://etherscan.io/address/0x1a25fe8c8d13589d5f4b276557428a4357a06069#code
  copies: 5
  family: 6d87520db2ef119d8ecdbe54cbdc788e
  admin: '0x8b975f5fd2afe9d61a916812a0d825e00af877d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x1a25fe8c8d13589d5f4b276557428a4357a06069'
  file: contracts/VaultV2.sol
  line: 922
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the permit signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x1a25fe8c8d13589d5f4b276557428a4357a06069'
  file: contracts/VaultV2.sol
  line: 923
  has: require(recoveredAddress != address(0) && recoveredAddress == _owner, ErrorsLib.InvalidSigner());
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x1a25fe8c8d13589d5f4b276557428a4357a06069'
  file: contracts/VaultV2.sol
  lines:
  - 907
  - 912
  has: function approve(address spender, uint256 shares) external returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x1a25fe8c8d13589d5f4b276557428a4357a06069'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a25fe8c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VaultV2''s permit recovers with ecrecover and requires the owner named in the call, while approve
    writes the same allowance from the caller. PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    The refuter agreed: no ERC-1271 path, approve is ungated, and no proxy runs its code.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VaultV2.permit recovers with ecrecover and requires it to equal _owner (lines 926-927); approve (lines 906-911) grants the same allowance from the caller."
  claims: "91f9841123eb04b7806c2865b1eb345efd0158e52152017353c774a6f303aeef"
related: []
---

## What happens

VaultV2's permit lets a depositor grant an allowance over vault shares with an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A depositor whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [permit](https://etherscan.io/address/0x1a25fe8c8d13589d5f4b276557428a4357a06069#code) recovers the signature with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x1a25fe8c8d13589d5f4b276557428a4357a06069#code) writes the same allowance from the caller, so a depositor keeps the direct path.

## Reviewer notes

### Mechanism

VaultV2.permit (contracts/VaultV2.sol lines 914-931) reads the owner's nonce, builds the EIP-712 digest, recovers it with ecrecover at line 926 and requires recoveredAddress == _owner at line 927. approve (lines 906-911) writes allowance[msg.sender][spender] with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: the comparison is ecrecover's answer against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (lines 906-911) grants the same allowance from the caller.
- Ruled out: a fixed gas amount on the recovery: the call forwards all gas.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
