---
id: onerx-18e6a3b9-signed-shortcut-lost
format: 2
title: ONERX holders lose both signed paths once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit and relayed transfers stop once a holder's account takes real code, but approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  name: ONERX
  code: verified
  code_url: https://etherscan.io/address/0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5#code
  copies: 2
  family: cd38853961a5c1c02e1235cac8a6c4c1
  upgradeable: 'no'
  admin: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call approve and transfer directly before moving their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  file: contracts/ONERX.sol
  line: 146
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  file: contracts/ONERX.sol
  line: 147
  has: 'require(signer == owner, "ONERX: invalid signature");'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
- id: meta-recover
  source: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  file: contracts/ONERX.sol
  lines:
  - 94
  - 97
  has: 'require(signer == from, "ONERX: invalid signature");'
  says: the relayed transfer requires the signature to recover to the sender
  for:
  - evidence-1
  - what
- id: transfer-direct
  source: '0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5'
  file: contracts/ONERX.sol
  lines:
  - 157
  - 161
  has: function transfer(address to, uint256 amount) public virtual override returns (bool) {
  says: transfer moves tokens from the caller with no signature
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-18e6a3b9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2 and action: the card covers only permit, but ONERX also moves tokens by a relayed
    ECDSA signature (transferWithMeta, ONERX.sol 69-110, signer checked against `from` at 96), which a holder whose
    account takes real code loses too while transfer (157-161) stays open; name both signed paths and tell holders
    to use approve and transfer directly. (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ONERX lets a holder act by signature in two ways: permit recovers with ECDSA and requires the
    owner, and transferWithMeta recovers and requires the sender; approve and transfer write from the caller. PQ-19
    migration notice, severity moved from the study''s LOW to INFORMATIONAL. Correction from the refuter: the first
    draft named only permit, so the card now names both signed paths and tells holders to use approve and transfer
    directly.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (lines 146-147) and transferWithMeta recover with ECDSA against the named owner or sender, and approve/transfer write from the caller; no ERC-1271 path."
  claims: "27d2b29b7ffbe8d76cb3292d4e4ae12582d3d08f7483e77300430ac2866d908d"
related: []
---

## What happens

ONERX lets a holder act by signature twice: permit grants an allowance, transferWithMeta moves tokens, each accepted only when the signature recovers to the account named. A holder whose account takes real code recovers nothing, so both stop; approve and transfer, direct calls, still work.

## Evidence

- [permit](https://etherscan.io/address/0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5#code) and [transferWithMeta](https://etherscan.io/address/0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5#code) recover with ECDSA and require the owner or the sender.
- [approve](https://etherscan.io/address/0x18e6a3b90882f4d9f8e097dfdd45bbfd6a7656a5#code) and transfer write from the caller, so a holder keeps the direct paths.

## Reviewer notes

### Mechanism

ONERX.permit (contracts/ONERX.sol lines 123-151) builds the EIP-712 digest from _nonces[owner], recovers it with ECDSA at line 146 and requires signer == owner at line 147, then calls _approve. approve is OpenZeppelin's ERC20 approve (ERC20.sol line 120), which writes allowance[msg.sender][spender] with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (ERC20.sol line 120) grants the same allowance from the caller.
- Ruled out: a fixed gas amount on the recovery: Solidity's ECDSA library forwards all gas.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: one signed path only: transferWithMeta (lines 69-110) is a second one, and the card names both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
