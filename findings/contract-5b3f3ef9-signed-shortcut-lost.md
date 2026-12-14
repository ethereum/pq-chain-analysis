---
id: contract-5b3f3ef9-signed-shortcut-lost
format: 2
title: bsi coin permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders who move to real code lose only the signed approval; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b3f3ef9b0972ce89bf7c7477f0069554a546285#code
  copies: 17
  family: 0f2be677f3de444876be4422365fa014
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  fn: name()(string)
  is: bsi coin
  says: the token's name on chain is bsi coin
  for:
  - what
- id: permit-sel
  selector: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: permit-ecdsa
  call: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000006424e73bb928ff401e01169c6c096f4e6c06f3760000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner(recovered, owner) when it is
    not the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-1271-oz
  bytecode: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  has: 0b135d3f
  absent: true
  says: nor the shifted ERC-1271 selector OpenZeppelin 5.6 compiles
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x5b3f3ef9b0972ce89bf7c7477f0069554a546285'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b3f3ef9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token named ''bsi coin'' on chain (bytecode evidence, candidate): an OpenZeppelin
    5 ERC20Permit whose permit recovers the holder''s ECDSA signature (one STATICCALL to the precompile, all gas
    forwarded) with no ERC-1271 selector in either form, beside a direct approve. A holder whose account takes real
    code loses only permit: a migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The
    old row''s name PREX came from verified copies in the family; the card keeps the tool''s empty name. The refuter
    agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit wrong-signature call reverts ERC2612InvalidSigner; isValidSignature and 0b135d3f absent (absent:true); direct approve returns true; name bsi coin read on chain"
  claims: "ee0bcc32c18a66aeb6d8716b8972aca0df2fa7169ea58763190f2366687c4e77"
related: []
---

## What happens

The bsi coin token lets a holder approve a spender with an ECDSA-signed permit, checked against the holder. It never asks an account with code through ERC-1271, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- A [permit](https://etherscan.io/address/0x5b3f3ef9b0972ce89bf7c7477f0069554a546285#code) whose signature recovers another address than the holder reverts with ERC2612InvalidSigner.
- The [code](https://etherscan.io/address/0x5b3f3ef9b0972ce89bf7c7477f0069554a546285#code) has no ERC-1271 isValidSignature selector.

## Reviewer notes

### Mechanism

Unverified code at this address. Its selectors are a standard OpenZeppelin 5 ERC20Permit token (name, symbol, totalSupply, transfer, approve, transferFrom, permit, nonces, DOMAIN_SEPARATOR, eip712Domain); no owner or upgrade function. permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner(recovered, owner) when it differs from the owner argument, as a read-only call with a valid-curve but wrong signature shows. There is no ERC-1271 call, so under EIP-8151 a holder whose account has real code recovers nothing and permit reverts for it. approve(spender, amount) from the holder itself takes no signature and returns true.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the shifted form 0x0b135d3f appears in the code.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.
- Ruled out: a rated issue: the recovery is the ECDSA precompile through OpenZeppelin, which forwards all gas; the dossier lists no replay that fails under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
