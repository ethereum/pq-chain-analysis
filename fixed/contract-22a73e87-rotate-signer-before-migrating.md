---
id: contract-22a73e87-rotate-signer-before-migrating
format: 2
title: Staking claims stop if their one signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed claims stop if the one approved signer takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  code: bytecode
  code_url: https://etherscan.io/address/0x22a73e87fee050ac62f12e88aa0ce7fb67372aec#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf10c01fbcb93b81749b15d4a5fc42461ed5b672'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  has: 5b6020604051602081039080840390855afa15
  says: both recovery helpers call a precompile with the GAS opcode (all gas)
  for:
  - evidence-1
  - what
- id: loop
  bytecode: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  has: 5b601654811015611b95575f6001
  says: a claim function loops up to the stored signer count (slot 0x16) and pushes precompile address 1
  for:
  - evidence-1
  - what
- id: auth
  bytecode: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  has: 6001600160a01b0381165f9081526017602052919091205490925060ff16905061
  says: both claim functions look an address up in the bool mapping at slot 0x17 right after the recovery
  for:
  - evidence-1
  - justification
  - what
- id: add
  bytecode: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  has: 5b5f546001600160a01b031633146124175760405162461bcd60e51b81526004016108f690612d0e565b6001600160a01b0381165f9081526017602052604090205460ff161561248b57
  says: addSigner starts with an owner check (slot 0 equals the caller) and then reads the signer mapping
  for:
  - justification
  - what
- id: rem
  bytecode: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  has: 5b5f546001600160a01b03163314610ac657
  says: removeSigner starts with an owner check (slot 0 equals the caller)
  for:
  - what
- id: claim
  selector: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  fn: claim(address,uint256,uint256,uint256,uint256,uint8[],bytes32[],bytes32[])
  says: the claim function with signature arrays is in the code
  for:
  - what
- id: token
  call: '0xdf9c8ee5d893f32f29583a12c8855d22d6cc07a4'
  fn: symbol()(string)
  is: BLLB
  says: the contract's staking token is called BLLB
  for:
  - what
- id: signer
  call: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x658ed3a4bc47E29cBab67353379e238Da24521B9'
  says: the first stored signer is 0x658e...
  for:
  - justification
  - what
- id: signerlen
  storage: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  slot: '0x16'
  is: 1
  says: the signer list holds exactly one entry
  for:
  - what
- id: signernonce
  nonce: '0x658ed3a4bc47e29cbab67353379e238da24521b9'
  is: 0
  says: the signer has never sent a transaction
  for:
  - what
- id: signercode
  code: '0x658ed3a4bc47e29cbab67353379e238da24521b9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  fn: owner()(address)
  is: '0xcF10c01fBcB93B81749b15D4a5Fc42461Ed5B672'
  says: the owner is 0xcf10...
  for:
  - justification
  - what
- id: ownercode
  code: '0xcf10c01fbcb93b81749b15d4a5fc42461ed5b672'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: tx
  tx: '0x41e46229a5bce8991edf1439b42afd2e3dcba1dc4e2ebb1735a3584242d866c6'
  to: '0x22a73e87fee050ac62f12e88aa0ce7fb67372aec'
  ok: true
  says: a call with the signed-claim arguments to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-22a73e87, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the owner (live EOA, nonce 6) can addSigner a new key and removeSigner
    the old one; the card should say so; what-1/what-3: present claims as live, but the dossier shows the last traced
    signed claim in Sept 2024 and the only recent call (Sept 2026) was exit(); the card should say the signed path
    looks quiet'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staking claims stop if their one signer''s account takes real code. This BLLB staking contract recovers
    each claim signature with ECDSA and reverts unless the signer is on a stored list. Its one listed signer has
    never sent a transaction. If that account takes real code, signed claims stop; an EIP-7702 delegation keeps
    working. The owner can replace the key. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree,
    objections kept as the reader''s notes, none a failing part: action: left empty although the owner (live EOA,
    nonce 6) can addSigner a new key and removeSigner the old one; the card should say so; what-1/what-3: present
    claims as live, but the dossier shows the last traced signed claim in Sept 2024 and the only recent call (Sept
    2026) was exit(); the card should say the signed path looks quiet.'
related: []
---

## What happens

This BLLB staking contract recovers each claim signature with ECDSA and reverts unless the signer is on a stored list. Its one listed signer has never sent a transaction. If that account takes real code, signed claims stop; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [The contract](https://etherscan.io/address/0x22a73e87fee050ac62f12e88aa0ce7fb67372aec#code) has no verified source; its bytecode checks each recovered address against a stored list.
- [A signed claim](https://etherscan.io/tx/0x41e46229a5bce8991edf1439b42afd2e3dcba1dc4e2ebb1735a3584242d866c6) went through in December 2023.

## Reviewer notes

### Mechanism

Read from bytecode, no source is verified. Selectors 0xa234e22f and claim(...) 0xdaefa771 jump to two functions that loop once per stored signer (length in slot 0x16), call precompile 1 with all gas, and look the recovered address up in a bool mapping (slot 0x17); a miss reverts with an 'invalid sig' message. addSigner(address) and removeSigner(address) both start with an owner check (slot 0 against the caller); addSigner sets the mapping and appends to the array. At the block slot 0x16 is 1: the one signer 0x658ed3a4bc47e29cbab67353379e238da24521b9, no code, nonce 0. The owner 0xcf10c01fbcb93b81749b15d4a5fc42461ed5b672 has no code and nonce 6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the bytecode.
- Ruled out: a fixed gas amount for the recovery: both recovery helpers use the GAS opcode, so they forward all gas.
- Ruled out: the staker's own exit(): selector 0xe9fad8ee takes no signature (the only call in the 90 days to the block, tx 0xf6f3de4a...); it stays open if the signer migrates.
- Ruled out: who is paid by a claim and from what balance: I did not read the payout path or the 0xa234e22f arguments, so the card states no amounts or beneficiaries.
- Ruled out: a rated issue: nothing here fails under EIP-8151 without the signer migrating.

### Questions

- Who holds the approved signer key 0x658ed3a4bc47e29cbab67353379e238da24521b9? The action stays empty until that is known.
- Is the signed-claim path still in use? The dossier's table shows recoveries only up to September 2024, and the staking reward period ended on 29 February 2024; bytecode alone does not say whether claims are still open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
