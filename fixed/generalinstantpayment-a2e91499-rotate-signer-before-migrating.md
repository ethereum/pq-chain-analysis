---
id: generalinstantpayment-a2e91499-rotate-signer-before-migrating
format: 2
title: 'GeneralInstantPayment: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The stored signer is a placeholder no key signs for. The owner sets a real signer first with setSigner.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  name: GeneralInstantPayment
  code: verified
  code_url: https://etherscan.io/address/0xa2e91499388f1accc943e0cfbffe83f26046e16f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35adde4ac8d9e299fdb6993bfa69e6565944aa21'
value:
  usd: 2038
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a real signer with setSigner when a deposit is needed, and replace it before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  file: contracts/GeneralInstantPayment/GeneralInstantPayment.sol
  line: 290
  has: return ECDSA.recover(_hash, _signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  file: contracts/GeneralInstantPayment/GeneralInstantPayment.sol
  line: 79
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000001'
  says: The signer it keeps in storage is 0x0000000000000000000000000000000000000001 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x0000000000000000000000000000000000000001'
  is: empty
  says: the placeholder holds no code
  for: [what, evidence-3, notes]
- id: shut-executed
  call: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  fn: 'deposit(address,uint256,uint256,uint256,bytes,bytes,bytes)'
  args: ['0xdeaddeaddeaddeaddeaddeaddeaddeaddeaddead', 2, 999999, 1, '0x', '0x', '0xab60706745f7791f050794d3b00f650f1d3f5e11741c78e79c4c53c9c092b63d4e587060bf16fdac8e4340791298c8ea5f2543c4d7ee0a373c4cc177acec48a91b']
  from: '0x1234567890123456789012345678901234567890'
  reverts_with: '0x8baa579f'
  says: 'a well-formed signature of another key reverts InvalidSignature: no signature passes against the placeholder signer'
  for: [what, evidence-3, justification, notes]
- id: shut-owner
  call: '0xa2e91499388f1accc943e0cfbffe83f26046e16f'
  fn: 'owner()(address)'
  is: '0x35adde4ac8d9e299fdb6993bfa69e6565944aa21'
  says: the owner is 0x35adde4ac8d9e299fdb6993bfa69e6565944aa21 at the block
  for: [what, evidence-2, notes]
- id: shut-owner-nonce
  nonce: '0x35adde4ac8d9e299fdb6993bfa69e6565944aa21'
  is: 86
  says: the owner has sent transactions (86 at the block)
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x35adde4ac8d9e299fdb6993bfa69e6565944aa21'
  is: empty
  says: the owner is an account without code
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer() reads address(1) at the block, a placeholder; a well-formed signature of another key reverts InvalidSignature (0x8baa579f, executed), and only the owner's setSigner (line 79) reopens deposits"
  claims: "5e1ea9f300c274feb2ba1d82339094bd0bed24fae8547ee1e51794dfc658fa1a"
related: []
---

## What happens

Deposits check an ECDSA signature against the signer in storage, which is address(1) at the block: a placeholder no key signs for, so a well-formed signature reverts InvalidSignature. If the owner sets a real signer, deposits fail if that signer takes real code; an EIP-7702 delegation still works.

## Evidence

- [_verify](https://etherscan.io/address/0xa2e91499388f1accc943e0cfbffe83f26046e16f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xa2e91499388f1accc943e0cfbffe83f26046e16f#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0000…0001](https://etherscan.io/address/0x0000000000000000000000000000000000000001), a placeholder: a well-formed signature submitted at the block reverts InvalidSignature (executed).

## Reviewer notes

### Mechanism

_verify (contracts/GeneralInstantPayment/GeneralInstantPayment.sol, line 289) recovers a signer on line 290 and tests it on line 290 against the signer it keeps in storage (signer() returns 0x0000000000000000000000000000000000000001). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/GeneralInstantPayment/GeneralInstantPayment.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the signer in storage is address(1) (signer() reads it at the block), a placeholder no key signs for. A well-formed signature of another key, submitted at the block, reverts InvalidSignature (the executed check). The owner, 0x35ad…aa21, an account without code that has sent transactions, can set a real signer with setSigner (line 79); the path is not closed for good.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2024-10-25, recovering 0x111a…2880; 0 transactions called the address in the 90 days before the block. 2 different addresses were recovered on record (a wrong signature recovers a random one).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the placeholder signer and how the owner reopens deposits; migration notice and rating stand.
