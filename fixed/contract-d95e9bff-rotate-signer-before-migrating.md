---
id: contract-d95e9bff-rotate-signer-before-migrating
format: 2
title: Steedz signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures stop counting once the signer account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  code: bytecode
  code_url: https://etherscan.io/address/0xd95e9bff8b2e3767ac625c21a493156854b73e70#code
  copies: 2
  family: 55d9f6df8b794e46d5c5f477691970fd
  upgradeable: 'no'
  admin: '0xa760bcd059b8d23f719d8ca3a020060949725f8e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSignerAddress before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  has: 15549091506001600160a01b031661287d8285612e1d565b6001600160a01b031614949350505050
  says: storage slot 0x15 is loaded and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  has: 6015805473ffffffffffffffffffffffffffffffffffffffff
  says: setSignerAddress writes slot 0x15
  for:
  - action
  - justification
- id: setsel
  selector: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: setSignerAddress(address)
  says: the setter exists
  for:
  - notes
- id: noerc1271
  selector: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call path is in the code
  for:
  - what
- id: signer
  storage: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  slot: '0x15'
  is: '0x000000000000000000000000687d7c25f097983172334f0c6316b4d73f0106eb'
  says: the stored signer
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x687d7c25f097983172334f0c6316b4d73f0106eb'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: owner
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: owner()(address)
  is: '0xa760Bcd059b8D23f719d8CA3A020060949725F8E'
  says: the owner, who can call the setter
  for:
  - action
  - justification
- id: presale
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: getPresaleOpen()(bool)
  is: 'false'
  says: presale closed
  for:
  - what
- id: public
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: getPublicSaleOpen()(bool)
  is: 'false'
  says: public sale closed
  for:
  - what
- id: mints
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: getTotalMintCount()(uint256)
  is: '0'
  says: nothing minted
  for:
  - notes
- id: ownergate
  bytecode: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  has: 600d546001600160a01b0316331461094f57
  says: the code before the slot 21 write requires the caller to equal the owner in slot 13
  for:
  - action
  - justification
- id: name-steedz
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: name()(string)
  is: Steedz
  says: the contract's name
  for:
  - what
- id: idle-mints-early
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: getTotalMintCount()(uint256)
  is: '0'
  at: 15000000
  says: nothing was minted at block 15,000,000 either
  for:
  - what
- id: idle-mints-now
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: getTotalMintCount()(uint256)
  is: '0'
  says: nothing is minted at the pinned block
  for:
  - what
- id: idle-signer-early
  storage: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  slot: '0x15'
  is: '0x000000000000000000000000687d7c25f097983172334f0c6316b4d73f0106eb'
  at: 15000000
  says: the same signer was stored at block 15,000,000
  for:
  - what
- id: setpresale-owner-only
  call: '0xd95e9bff8b2e3767ac625c21a493156854b73e70'
  fn: setPresaleOpen(bool)
  args:
  - 'true'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can reopen the presale
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d95e9bff, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: says only that both sales are closed and nothing is minted; it must say the contract
    is idle (zero mints, same signer, presale closed at block 15,000,000 and 24,000,000 as at 26,438,999) and that
    only the owner can reopen the presale (checks idle-mints-early, idle-mints-now, idle-signer-early, presale-gate,
    setpresale-owner-only); what-1: the name Steedz is backed by no check; add name-steedz (the card was edited
    after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter''s objections resolved: the card now states the contract is idle (nothing minted at blocks
    15,000,000 and 26,438,999, same signer at 15,000,000; only the owner can reopen the presale), with those checks
    and the name check. The study''s 41 transactions cover two copies. Re-checked with the node and accepted by
    a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer in slot 0x15 is compared with the ECDSA recovery (cmp), has no code, no ERC-1271 selector, and the owner-gated setSignerAddress rotates it; sales closed, so PQ-17 fits."
  claims: "818581cbb12e258f58b9a58cc05ad4f8211ba653450f2b99ac5e21c427af4ca6"
related: []
---

## What happens

Steedz checks signatures against one signer key kept in storage. A signer account that takes real code stops being accepted; an EIP-7702 delegation keeps working. Both sales are closed and nothing was minted at blocks 15,000,000 and 26,438,999; only the owner can reopen the presale.

## Evidence

- [Contract code](https://etherscan.io/address/0xd95e9bff8b2e3767ac625c21a493156854b73e70#code) recovers the signer with ECDSA and compares it to storage slot 21.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. A helper recovers the signer with ECDSA, loads slot 0x15 and compares the two; the code has no ERC-1271 selector. setSignerAddress writes slot 0x15 after an Ownable check against slot 13, which holds the owner. The signer has no code and has sent no transaction; the owner is an account with 278 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: which function calls the signature check was not traced; the card does not claim it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
