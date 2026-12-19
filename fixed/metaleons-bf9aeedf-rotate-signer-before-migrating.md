---
id: metaleons-bf9aeedf-rotate-signer-before-migrating
format: 2
title: 'MetaLeons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  name: MetaLeons
  code: verified
  code_url: https://etherscan.io/address/0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221#code
  copies: 2
  family: 26f8c2fa12358bdb3edca2140d191953
  upgradeable: 'no'
  admin: '0x055a94245653115c3dbca435f8ca95dc8dce347c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignatureWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  file: contracts/Metaleon.sol
  line: 343
  has: require(_verifySignature(_signature, 0) == signatureWallet, "Not whitelisted");
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  file: contracts/Metaleon.sol
  line: 214
  has: function setSignatureWallet
  says: setSignatureWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  fn: signatureWallet()(address)
  is: '0xcb83a0e4635f4483f2eea00345496e11f633c0b1'
  says: The signer it keeps in storage is 0xcb83a0e4635f4483f2eea00345496e11f633c0b1 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcb83a0e4635f4483f2eea00345496e11f633c0b1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  file: 'contracts/Metaleon.sol'
  line: 131
  has: 'require(presaleActive && !saleActive, ''Presale disabled'');'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'At the block presaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  file: 'contracts/Metaleon.sol'
  lines:
  - 239
  - 240
  has: 'function setPresaleActiveState(bool _presaleActiveState) external onlyOwner {'
  says: 'The owner can turn it on with setPresaleActiveState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221'
  fn: 'owner()(address)'
  is: '0x055a94245653115c3dbca435f8ca95dc8dce347c'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(presaleActive && !saleActive, ''Presale disabled'');') that fails at the block ( fn: 'presaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPresaleActiveState(bool _presaleActiveState) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "b8c72ca5a444a448257c7b088552782589996b421ca7d18386283a401a6c5b6b"
related: []
---

## What happens

MetaLeons checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureWallet and setPresaleActiveState](https://etherscan.io/address/0xbf9aeedf8fb9e1eeec6f38f240d70ddaa12e0221#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The signer at the block is [0xcb83…c0b1](https://etherscan.io/address/0xcb83a0e4635f4483f2eea00345496e11f633c0b1), an account without code.

## Reviewer notes

### Mechanism

presaleMint (contracts/Metaleon.sol, line 336) recovers a signer on line 343 and tests it on line 343 against the signer it keeps in storage (signatureWallet() returns 0xcb83a0e4635f4483f2eea00345496e11f633c0b1). Neither isValidSignature selector is in the code, so that account is never asked. setSignatureWallet (contracts/Metaleon.sol, line 214) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false, so presaleMint, the signed entry, reverts at line 131. The owner, an account without code that has sent transactions, can turn it on with setPresaleActiveState (line 239); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
