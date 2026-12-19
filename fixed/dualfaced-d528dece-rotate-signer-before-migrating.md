---
id: dualfaced-d528dece-rotate-signer-before-migrating
format: 2
title: 'DualFaced: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The window has ended and the supply is full at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  name: DualFaced
  code: verified
  code_url: https://etherscan.io/address/0xd528dece1b14d54f0453fd10ee594cb1b9583ac4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29ed0ac68a38b5fad00a933e048f97dabcaabd9a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: contracts/DualFaced.sol
  line: 99
  has: address signer = digest.recover(signature);
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: contracts/DualFaced.sol
  line: 101
  has: if (signer == address(0) || signer != mintSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: contracts/DualFaced.sol
  line: 123
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  fn: mintSigner()(address)
  is: '0x2aa63bdedd7beb7664783e0877ed7c888fe3c8d3'
  says: The signer it keeps in storage is 0x2aa63bdedd7beb7664783e0877ed7c888fe3c8d3 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x2aa63bdedd7beb7664783e0877ed7c888fe3c8d3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: 'DualFaced.sol'
  line: 91
  has: 'if (block.timestamp < _mintConfig.allowlistMintTime || block.timestamp > _mintConfig.publicMintTime) revert MintNotActive();'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  fn: 'mintConfig()(uint32,uint32,uint32,uint32,uint8,uint8)'
  is: [1662299400, 1662385800, 1662558600, 10000, 20, 10]
  says: 'mintConfig at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: 'DualFaced.sol'
  lines: [135, 146]
  has: 'function configureMint('
  says: 'the owner can set new times with configureMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  fn: 'owner()(address)'
  is: '0x29ed0ac68a38b5fad00a933e048f97dabcaabd9a'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: cap-condition
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: 'DualFaced.sol'
  line: 170
  has: 'if ((totalSupply() + numberOfTokens) > mintConfig.supplyLimit) revert OutOfSupply();'
  says: 'every mint reverts unless the supply limit allows it'
  for: [what, justification, notes]
- id: cap-now
  call: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  fn: 'totalSupply()(uint256)'
  is: 10000
  says: 'the 10000-token limit is reached at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: cap-setter
  source: '0xd528dece1b14d54f0453fd10ee594cb1b9583ac4'
  file: 'DualFaced.sol'
  line: 150
  has: 'supplyLimit: supplyLimit,'
  says: 'configureMint also sets the supply limit'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (mintConfig() read; DualFaced.sol:91); the owner can reopen it with configureMint (line 135); recovery against the signer, no 1271 selector."
  claims: "9fc7488675c3ef36b182634cc510b440f22513ea9c2428fc10ce9ae636534b4b"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 2022 window has ended and supply 10000 equals the 10000 limit at the block; configureMint (onlyOwner) sets both, the codeless owner can call it, and setMintSigner replaces the signer."
  claims: "8b838e652f7cd15a4686dea6d1c388c768198481d181b1107d375b939b49c9a1"
related: []
---

## What happens

DualFaced's allowlistMint checks the stored signer's ECDSA signature and is shut at the block: the allowlist window has ended and its supply limit is reached. Reopening takes configureMint with a new window and a higher limit; then a signer with real code breaks it. EIP-7702 delegations still work.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xd528dece1b14d54f0453fd10ee594cb1b9583ac4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and configureMint](https://etherscan.io/address/0xd528dece1b14d54f0453fd10ee594cb1b9583ac4#code) change the signer; reopening also takes a supply limit above the 10000 minted.
- The signer at the block is [0x2aa6…c8d3](https://etherscan.io/address/0x2aa63bdedd7beb7664783e0877ed7c888fe3c8d3), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (contracts/DualFaced.sol, line 88) recovers a signer on line 99 and tests it on line 101 against the signer it keeps in storage (mintSigner() returns 0x2aa63bdedd7beb7664783e0877ed7c888fe3c8d3). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/DualFaced.sol, line 123) writes it. Its private mint (line 170) reverts OutOfSupply when the supply limit is passed; the limit is 10000 at the block and totalSupply() has reached it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintConfig() ends the allowlist at its public mint time, 1662385800 (September 2022), so allowlistMint reverts at line 91, and totalSupply() equals its supply limit (10000), so the private mint reverts OutOfSupply (line 170). The owner, an account without code that has sent transactions, can reopen it with configureMint (line 135), setting a new window and a higher limit; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording finds the supply limit reached: reopening needs a higher limit too; migration notice and rating stand.
