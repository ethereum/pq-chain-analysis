---
id: contract-10735575-rotate-signer-before-migrating
format: 2
title: Market maker wallet's quote signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed quotes stop validating once the signer key's account takes real code; the operator can set
  a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  code: bytecode
  code_url: https://etherscan.io/address/0x10735575e14fc4ed86d68fea5bcbdc2455c7154a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9e29984fe50602e7a619662ebed4f90d93824c7'
value:
  usd: 68748
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: isvalid
  selector: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  fn: isValidSignature(bytes32,bytes)
  says: the wallet answers signature checks for others
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  has: '0x6020604051602081039080840390855afa'
  says: the recovery is a STATICCALL forwarding all remaining gas
  for:
  - what
- id: invalid
  bytecode: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  has: '0x494e56414c49445f5349474e4154555245'
  says: the code reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  slot: '0x3'
  is: '0x00000000000000000000000048fb181c9df00be5c506ea9ff63b5f453a00697f'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x48fb181c9df00be5c506ea9ff63b5f453a00697f'
  is: empty
  says: the signer key's account has no code today
  for:
  - what
- id: setsigner
  call: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: ONLY_CONTRACT_OPERATOR
  says: only the operator may replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: operator-ok
  call: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xb9e29984fe50602e7a619662ebed4f90d93824c7'
  is: ''
  says: the operator's setSigner call succeeds
  for:
  - action
  - justification
  - what
- id: operator
  call: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  fn: operator()(address)
  is: '0xb9e29984fe50602e7a619662ebed4f90d93824c7'
  says: the operator, also owner
  for:
  - action
  - what
  - whose
- id: withdraw
  bytecode: '0x10735575e14fc4ed86d68fea5bcbdc2455c7154a'
  has: '0x4e4f545f57495448445241575f57484954454c495354'
  says: withdrawals are gated by a whitelist (NOT_WITHDRAW_WHITELIST), not a signature
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10735575, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified market-maker wallet: isValidSignature recovers an ECDSA signature and compares
    it with one stored signer (slot 3, an account with no code, the only address in 24,865 past recoveries), reverting
    INVALID_SIGNATURE otherwise; setSigner, called by the live operator (754 transactions), replaces it. A signer
    that moves to real code stops validating quotes: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL,
    a candidate on bytecode evidence. The author''s open question (when a fill last checked this signature: the
    study''s table says December 2021) stays on the card. The refuter agreed. Read by the reader against the sheet;
    no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers via ecrecover and checks the slot-3 signer (an EOA); setSigner is open to the operator, so rotating first keeps quotes valid"
  claims: "650984f3223aa7f9b698f533747f433f7a6201ac6b9ea1d348314eca228078b6"
related: []
---

## What happens

This market maker wallet answers isValidSignature by recovering an ECDSA signature and comparing it with one stored signer key. If that key's account moves to real code, its quotes stop validating; an EIP-7702 delegation keeps working. The operator can replace the key.

## Evidence

- The [code](https://etherscan.io/address/0x10735575e14fc4ed86d68fea5bcbdc2455c7154a#code) holds isValidSignature, setSigner and an INVALID_SIGNATURE revert; the stored signer is 0x48fb…697f.

## Reviewer notes

### Mechanism

Unverified code (version 0.0.5, a market maker wallet used through 0x-style wallet signatures). isValidSignature(bytes32,bytes) requires an 87-byte signature, recovers it with the ecrecover precompile (STATICCALL forwarding all gas) and reverts INVALID_SIGNATURE unless the result matches the signer in storage slot 3 (0x48fb181c…697f, an account with no code and nonce 0). setSigner(address) writes slot 3 and reverts ONLY_CONTRACT_OPERATOR for any caller but the operator (slot 1, 0xb9e29984…24c7, an EOA with nonce 754, also owner). Funds leave through withdraw/withdrawETH, gated by the withdrawer role and a whitelist, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery call passes GAS to STATICCALL (all remaining gas), so no constant amount breaks.
- Ruled out: ERC-1271 path for a signer with code: the only signature check found recovers with ecrecover; the bytecode shows no call that asks the signer.
- Ruled out: unset or dead key: slot 3 holds a nonzero EOA; the operator is a live EOA (nonce 754).
- Ruled out: locked funds: withdrawals need the withdrawer role and a whitelist, not the signer's signature.

### Questions

- When did a fill last check this wallet's signature? The study's recovery table shows its last recovery at block 13,865,771 (December 2021) and no call in the 90 days to the block; logs are needed to confirm the dormancy so the card can state it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
