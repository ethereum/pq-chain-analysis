---
id: spy-3c8fb756-rotate-signer-before-migrating
format: 2
title: 'Spy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  name: Spy
  code: verified
  code_url: https://etherscan.io/address/0x3c8fb756631a6815aa797d8404749d2cb43ac7d7#code
  copies: 2
  family: 3d1020c01e3ce8a73f79a04f13918b95
  upgradeable: 'no'
  admin: '0x71ac1e4d55e1810222b387db47e8bb0332c8ecea'
value:
  usd: 90
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  file: contracts/SPY.sol
  line: 49
  has: require(signer == signatureWallet(msg.sender, signature), "NOT AUTHORIZED TO PRE SALE MINT");
  says: preSaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  file: contracts/SPY.sol
  line: 178
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  fn: signer()(address)
  is: '0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2'
  says: The signer it keeps in storage is 0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  file: contracts/SPY.sol
  line: 46
  has: 'require(preSaleOpen, "PRE SALE HAS NOT OPEN YET");'
  says: preSaleMint needs preSaleOpen before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-off
  call: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  fn: preSaleOpen()(bool)
  is: 'false'
  says: preSaleOpen is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: presale-setter
  source: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  file: contracts/SPY.sol
  lines:
  - 158
  - 159
  has: 'function togglePreSale() external onlyOwner { preSaleOpen = !preSaleOpen;'
  says: The owner can turn the presale on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x3c8fb756631a6815aa797d8404749d2cb43ac7d7'
  fn: owner()(address)
  is: '0x71ac1e4d55e1810222b387db47e8bb0332c8ecea'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x71ac1e4d55e1810222b387db47e8bb0332c8ecea'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x71ac1e4d55e1810222b387db47e8bb0332c8ecea'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint needs preSaleOpen (off, SPY.sol:46) then signer match (49); owner codeless can togglePreSale and setSigner"
  claims: "5fbffa50d6d0e6e2d70c48343420cd706a2376770032d81834388d81b9614bd6"
related: []
---

## What happens

Spy's signed preSaleMint is dormant: the presale is off. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSigner can replace the signer first.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x3c8fb756631a6815aa797d8404749d2cb43ac7d7#code) needs preSaleOpen on before its ECDSA signature against the stored signer is accepted.
- [togglePreSale](https://etherscan.io/address/0x3c8fb756631a6815aa797d8404749d2cb43ac7d7#code) reopens the path; only the owner can call it. setSigner replaces the signer.
- preSaleOpen is off; the owner is [0x71ac…ecea](https://etherscan.io/address/0x71ac1e4d55e1810222b387db47e8bb0332c8ecea), an account without code.

## Reviewer notes

### Mechanism

preSaleMint (contracts/SPY.sol, line 45) recovers a signer on line 49 and tests it on line 49 against the signer it keeps in storage (signer() returns 0xafeccaba00fafb6596047a08e7ff0d5fe40d2bf2). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SPY.sol, line 178) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleOpen is off and preSaleMint (line 46) needs it before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with togglePreSale (line 158); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the presale flag that is off and the owner's togglePreSale that reopens it; migration notice and rating stand.
