---
id: kaizen-520e0824-fixed-signer
format: 2
title: 'Kaizen: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the private mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x520e08245865af97709f9d693a21901e78c7f645'
  name: Kaizen
  code: verified
  code_url: https://etherscan.io/address/0x520e08245865af97709f9d693a21901e78c7f645#code
  copies: 1
  upgradeable: 'no'
  admin: '0x033f5309d68fdc671bb1ed9174e4e1a96d5b9cb3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x520e08245865af97709f9d693a21901e78c7f645'
  file: Kaizen.sol
  line: 1587
  has: return PRIVATE_SIGNER == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x520e08245865af97709f9d693a21901e78c7f645'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x520e08245865af97709f9d693a21901e78c7f645'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x520e08245865af97709f9d693a21901e78c7f645'
  file: Kaizen.sol
  line: 1571
  has: address private PRIVATE_SIGNER = 0x9cf3870d4FCeE7B7B740A5d2782cb266eabD23aC;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9cf3870d4fcee7b7b740a5d2782cb266eabd23ac'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x520e08245865af97709f9d693a21901e78c7f645'
  file: 'Kaizen.sol'
  line: 1612
  has: 'require(privateLive, "MINT_CLOSED");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x520e08245865af97709f9d693a21901e78c7f645'
  fn: 'privateLive()(bool)'
  is: false
  says: 'privateLive at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x520e08245865af97709f9d693a21901e78c7f645'
  file: 'Kaizen.sol'
  lines: [1625, 1626]
  has: 'function togglePrivateStatus() external onlyOwner { privateLive = !privateLive;'
  says: 'the owner can turn it on with togglePrivateStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x520e08245865af97709f9d693a21901e78c7f645'
  fn: 'owner()(address)'
  is: '0x033f5309d68fdc671bb1ed9174e4e1a96d5b9cb3'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x520e08245865af97709f9d693a21901e78c7f645"
  file: "Kaizen.sol"
  line: 1618
  has: "_safeMint(msg.sender, tokenQuantity);"
  says: "privateMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (privateLive() read; Kaizen.sol:1612); the owner can reopen it with togglePrivateStatus (line 1625); recovery against the signer, no 1271 selector."
  claims: "69acb05e598f75e2eb3e7a5526f688477316a50c3447ab9459ae992785eb83a9"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "7d133b9c0b023557f696ea75e65b69dec81a53bfe07d51ba3a8d05aeb4ee90e4"
related: []
---

## What happens

Kaizen's privateMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: privateLive is off. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x520e08245865af97709f9d693a21901e78c7f645#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block privateLive is off; the owner can turn it on with [togglePrivateStatus](https://etherscan.io/address/0x520e08245865af97709f9d693a21901e78c7f645#code).
- The address recovered in its latest signature check on record is [0x9cf3…23ac](https://etherscan.io/address/0x9cf3870d4fcee7b7b740a5d2782cb266eabd23ac), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (Kaizen.sol, line 1585) recovers a signer on line 1587 and tests it on line 1587 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. PRIVATE_SIGNER is written on line 1571 of Kaizen.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the private mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateLive() is false at the block, so privateMint reverts (line 1612). The owner, an account without code that has sent transactions, can turn it on with togglePrivateStatus (line 1625); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
