---
id: contract-fdf2be5c-rotate-signer-before-migrating
format: 2
title: Presale owner must hand on its signing key before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand the key on by a direct call first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  code: bytecode
  code_url: https://etherscan.io/address/0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new signing key with transferOwnership before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: wrong-signer-a
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  data: '0x7ac2ff7b000000000000000000000000d42bfaf36accbff2ec678a75986fc46694da8dcf0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bf09072591538928008d6e01d0124cbb9cc27114e97d48d26af3ae636aeb8312040e7315cfb4319eae77880b080f03ac1d92c990155a6db9a8871447f34aa72f6'
  reverts_with: '0x7ba5ffb5000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000eeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  says: 0x7ac2ff7b recovers the signer and refuses it with InvalidSigner(recovered, owner) when it is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: wrong-signer-b
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  data: '0xaf41d529000000000000000000000000d42bfaf36accbff2ec678a75986fc46694da8dcf0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bf09072591538928008d6e01d0124cbb9cc27114e97d48d26af3ae636aeb8312040e7315cfb4319eae77880b080f03ac1d92c990155a6db9a8871447f34aa72f6'
  reverts_with: '0x7ba5ffb5000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000eeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  says: 0xaf41d529 refuses the same way a signer that is not the owner
  for:
  - evidence-1
  - what
- id: signed-a
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  data: '0x7ac2ff7b000000000000000000000000d42bfaf36accbff2ec678a75986fc46694da8dcf0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bf09072591538928008d6e01d0124cbb9cc27114e97d48d26af3ae636aeb8312040e7315cfb4319eae77880b080f03ac1d92c990155a6db9a8871447f34aa72f6'
  is: 0x
  override:
    '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: with the signing key installed as owner, the signed call succeeds from an outside sender
  for:
  - evidence-1
  - what
- id: signed-b
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  data: '0xaf41d529000000000000000000000000d42bfaf36accbff2ec678a75986fc46694da8dcf0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bf09072591538928008d6e01d0124cbb9cc27114e97d48d26af3ae636aeb8312040e7315cfb4319eae77880b080f03ac1d92c990155a6db9a8871447f34aa72f6'
  is: 0x
  override:
    '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the second signed function succeeds the same way
  for:
  - evidence-1
  - what
- id: owner
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  fn: owner()(address)
  is: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  says: the owner whose signature the functions require
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: rotate
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  from: '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  fn: transferOwnership(address)()
  args:
  - '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  is: []
  says: the owner can hand ownership, and so the signing key, to another account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  from: '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  fn: transferOwnership(address)()
  args:
  - '0xd42bfaf36accbff2ec678a75986fc46694da8dcf'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused
  for:
  - evidence-2
  - what
- id: zc-source
  storage: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  slot: 8
  is: '0x000000000000000000000000eeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  says: the account the ZC is drawn from is the owner's
  for:
  - whose
- id: allowance
  call: '0x45f5c79df615b807bd257cfa4961a5cb0e01e6f0'
  fn: allowance(address,address)(uint256)
  args:
  - '0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993'
  - '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  is: '71910432849266647566187238'
  says: the owner lets this contract draw about 71.9 million ZC from its account
  for:
  - whose
- id: no-1271
  selector: '0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fdf2be5c, the row's refuter
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZC presale: two functions act only on a signature that recovers to owner(). The owner (a live
    EOA) hands the key on with transferOwnership, a direct call. The presale rounds ended in 2024 but both signed
    calls still succeed at the block, so the path is open. The ZC paid out is the owner''s own, drawn through its
    allowance. LOW -> INFORMATIONAL PQ-17, liveness, whose operator, covered by the amended text. The refuter agreed.
    No corrections.'
- who: "reader-60"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. ZC presale: two functions act only on a signature that recovers to owner(). The owner (a live EOA) hands the key on with transferOwnership, a direct ca"
  claims: "23deba3a41a1ea83e156c69b47d4414434c9e5129685e895b0c9c9cf5deb90a8"
related: []
---

## What happens

This ZC presale has two functions that run only with a signature from its owner; anyone can submit one. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can hand the key to another account by a direct call.

## Evidence

- [Both signed functions](https://etherscan.io/address/0xfdf2be5c10aa3587c00a9771a57f237fbc6a83bd#code) refuse a signature from a key other than the owner and accept it once that key is the owner.
- [The owner](https://etherscan.io/address/0xeeb4e2a61d96ad39b869bec8f8e6faf259b19993) is an account without code; it can call transferOwnership and other callers are refused.

## Reviewer notes

### Mechanism

Code unverified; read from the disassembly. 0x7ac2ff7b and 0xaf41d529 take (address user, uint256 amount, uint256 deadline, uint8 v, bytes32 r, bytes32 s). Each checks the ZC allowance of the account in slot 8 to this contract, the deadline, increments nonces(user) (slot 3), hashes an EIP-712 struct (typehash 0xab34ae44..., user, amount, nonce, deadline) under the ZCPresale domain, recovers with OpenZeppelin ECDSA and compares the result with slot 0, the Ownable owner; a mismatch reverts InvalidSigner(recovered, owner) (0x7ba5ffb5). 0x7ac2ff7b then pulls amount ZC from the slot-8 account into the contract and credits the user's presale balance (mapping at slot 0x11), which claim or stake pay out; 0xaf41d529 goes on to the staking contract. With slot 0 replaced by a throwaway key that signed the digest, both calls succeed from an outside sender at the block. transferOwnership (Ownable, OwnableUnauthorizedAccount 0x118cdaa7) replaces slot 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the runtime code has no 0x1626ba7e selector.
- Ruled out: a voucher another party relies on (rated issue): the ZC comes from the owner's own account (slot 8) through its allowance, which the owner can revoke without migrating, so migrating adds nothing.
- Ruled out: a direct owner function that credits a buyer's presale balance without a signature: none found among the owner-only functions (withdraw, withdrawUSDT, setters, start time).
- Ruled out: a path closed for good: the owner is a live account without code and the ZC allowance to this contract is about 71.9 million ZC at the block, so the signed functions run (the simulated calls succeed).
- Ruled out: the claim that the presale rounds ended: the signed functions do not depend on it in the simulated calls; the other presale paths were not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-24: reviewed again and rewritten from checks that were re-run.
