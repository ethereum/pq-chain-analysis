---
id: freeerc721a-239ce1fb-rotate-signer-before-migrating
format: 2
title: 'FreeERC721A: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  name: FreeERC721A
  code: verified
  code_url: https://etherscan.io/address/0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1432944a2fe49451131803646518022a2aa21fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 66
impact: liveness
action: Replace the signer with setDeployerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  file: FreeERC721A.sol
  line: 1698
  has: address recoveredAddress = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hashedMessage)).reco
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  file: FreeERC721A.sol
  line: 1699
  has: require(recoveredAddress == deployer, "Unauthorized signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  file: FreeERC721A.sol
  line: 1596
  has: function setDeployerAddress
  says: setDeployerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  fn: deployer()(address)
  is: '0xe1432944a2fe49451131803646518022a2aa21fc'
  says: The signer it keeps in storage is 0xe1432944a2fe49451131803646518022a2aa21fc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe1432944a2fe49451131803646518022a2aa21fc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  file: 'FreeERC721A.sol'
  line: 1687
  has: 'require(!mintPaused, "Minting is currently paused");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  fn: 'mintPaused()(bool)'
  is: true
  says: 'mintPaused at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  file: 'FreeERC721A.sol'
  lines: [1638, 1639]
  has: 'function togglePauseMinting() external onlyOwner { mintPaused = !mintPaused;'
  says: 'the owner can unpause it with togglePauseMinting'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3'
  fn: 'owner()(address)'
  is: '0xe1432944a2fe49451131803646518022a2aa21fc'
  says: 'the owner is an account without code'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mintPaused() read; FreeERC721A.sol:1687); the owner can reopen it with togglePauseMinting (line 1638); recovery against the signer, no 1271 selector."
  claims: "1b357655677aa61097d786ca3f4b2201a78e3f4aa6b7322f4b52dab8ea16fa5a"
related: []
---

## What happens

FreeERC721A's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setDeployerAddress and togglePauseMinting](https://etherscan.io/address/0x239ce1fb790d5b829fe7a40a3d54cb825a403bb3#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0xe143…21fc](https://etherscan.io/address/0xe1432944a2fe49451131803646518022a2aa21fc), an account without code.

## Reviewer notes

### Mechanism

mint (FreeERC721A.sol, line 1685) recovers a signer on line 1698 and tests it on line 1699 against the signer it keeps in storage (deployer() returns 0xe1432944a2fe49451131803646518022a2aa21fc). Neither isValidSignature selector is in the code, so that account is never asked. setDeployerAddress (FreeERC721A.sol, line 1596) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPaused() is true at the block, so mint reverts (line 1687). The owner, an account without code that has sent transactions, can unpause it with togglePauseMinting (line 1638); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
