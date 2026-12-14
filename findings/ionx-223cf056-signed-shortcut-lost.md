---
id: ionx-223cf056-signed-shortcut-lost
format: 2
title: Ionx holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x223cf0565eb33fc48861acd1aa8b8edaceab4024'
  name: Ionx
  code: verified
  code_url: https://etherscan.io/address/0x223cf0565eb33fc48861acd1aa8b8edaceab4024#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8d175f16742395f530e0b3bc1d30bd06b78cda9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x223cf0565eb33fc48861acd1aa8b8edaceab4024'
  file: erc20permit/contracts/ERC20Permit.sol
  line: 71
  has: address signer = ecrecover(hash, v, r, s);
  says: the permit signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x223cf0565eb33fc48861acd1aa8b8edaceab4024'
  file: erc20permit/contracts/ERC20Permit.sol
  lines:
  - 72
  - 75
  has: signer != address(0) && signer == owner,
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x223cf0565eb33fc48861acd1aa8b8edaceab4024'
  file: acc-erc20/contracts/ERC20.sol
  lines:
  - 32
  - 35
  has: function approve(address spender, uint wad) public virtual override returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x223cf0565eb33fc48861acd1aa8b8edaceab4024'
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
- who: r-223cf056, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ionx''s ERC20Permit recovers the signature with ecrecover and requires it to equal the owner
    named in the call, while approve writes the same allowance from the caller. PQ-19 migration notice, severity
    moved from the study''s LOW to INFORMATIONAL. The refuter agreed: no ERC-1271 path, approve is ungated, and
    the address runs its own verified code.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.permit recovers with ecrecover and requires signer == owner (lines 71-75), while approve writes the caller's allowance (ERC20.sol line 32)."
  claims: "0d39fa3ff7beec529f9388c46b6adc1f8596eb8958c7e04fa088a6090ff902ec"
related: []
---

## What happens

Ionx's permit lets a holder grant an allowance with an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [permit](https://etherscan.io/address/0x223cf0565eb33fc48861acd1aa8b8edaceab4024#code) recovers the signature with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x223cf0565eb33fc48861acd1aa8b8edaceab4024#code) writes the same allowance from the caller, so a holder keeps the direct path.

## Reviewer notes

### Mechanism

ERC20Permit.permit (erc20permit/contracts/ERC20Permit.sol lines 49-78) builds the EIP-712 digest from the owner's nonce, recovers it with ecrecover at line 71 and requires signer == owner at lines 72-75 before calling _approve. approve (acc-erc20/contracts/ERC20.sol line 32) writes allowance[msg.sender][spender] with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ecrecover's answer against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (ERC20.sol line 32) grants the same allowance from the caller.
- Ruled out: a fixed gas amount on the recovery: the call forwards all gas.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
