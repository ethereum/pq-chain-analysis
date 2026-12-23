---
id: contract-cea9afbe-rotate-signer-before-migrating
format: 2
title: Stored signing key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer's account takes real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9'
  code: bytecode
  code_url: https://etherscan.io/address/0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0a1de910f4704a95645fe0487e90c67a3363f29f'
value:
  usd: 42
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: signer
  storage: '0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9'
  slot: '0x4'
  is: '0x000000000000000000000000c8c8221acc9ff088acfe760bfb49921301da9ed2'
  says: slot 4 holds the stored signer, an address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9'
  has: 63a7ecd37e
  says: the code has the owner-only setter that writes slot 4
  for:
  - justification
  - what
- id: owner
  call: '0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9'
  fn: owner()(address)
  args: []
  is: '0x0A1De910F4704A95645FE0487E90C67A3363f29F'
  says: the owner is an address
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9'
  is: '23300000000000002'
  says: the contract holds this much ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cea9afbe-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Decompiled and disassembled bytecode: two signed paths recover the signature with a call that
    forwards all gas and require the recovered address to equal the address in storage slot 4 (compare at 0x19c7
    and 0x1e70). Selector 0xa7ecd37e, owner-only, writes slot 4. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored slot-4 signer is a code-less account, ecrecover compared to it, owner (live EOA) has a setter, no ERC-1271 selectors; PQ-17 INFORMATIONAL candidate fits and every checked fact re-ran ok."
  claims: "b504d6983125692355f7dde597ec4e95ba0eff27acab32cec92a4a204cc706d1"
related: []
---

## What happens

The contract holds 0.0233 ETH and checks signatures against a key stored in its storage, which is an ordinary account today. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the stored key with a setter.

## Evidence

- [Contract code](https://etherscan.io/address/0xcea9afbeaddfe2dcb90e62711ee58546a8ded6c9#code) is unverified; storage slot 4 holds the signer.

## Reviewer notes

### Mechanism

Decompiled and disassembled bytecode: two signed paths recover the signature with a call that forwards all gas and require the recovered address to equal the address in storage slot 4 (compare at 0x19c7 and 0x1e70). Selector 0xa7ecd37e, owner-only, writes slot 4.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: selectors 0x1626ba7e and 0x20c13b0b are absent from the code.
- Ruled out: fixed gas: the recovery call forwards all gas (GAS before STATICCALL).

### Questions

- Does a direct call by the signer do what its signed calls do (PQ-19)? Code is unverified; not settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
