---
id: itallsucks-c4192c28-rotate-signer-before-migrating
format: 2
title: 'ItAllSucks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  name: ItAllSucks
  code: verified
  code_url: https://etherscan.io/address/0xc4192c2888771f7c90397836cb7438ef16839ef9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x35f9a10578b9fb077c602d30d48d6829f1c498d4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer with setDeployerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  file: ItAllSucks.sol
  line: 1665
  has: address recoveredAddress = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hashedMessage)).reco
  says: mintSucklist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  file: ItAllSucks.sol
  line: 1666
  has: require(recoveredAddress == deployer, "Unauthorized signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  file: ItAllSucks.sol
  line: 1546
  has: function setDeployerAddress
  says: setDeployerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  fn: deployer()(address)
  is: '0x35f9a10578b9fb077c602d30d48d6829f1c498d4'
  says: The signer it keeps in storage is 0x35f9a10578b9fb077c602d30d48d6829f1c498d4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x35f9a10578b9fb077c602d30d48d6829f1c498d4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  file: 'ItAllSucks.sol'
  line: 1656
  has: 'require(!mintPaused, "Minting is currently paused");'
  says: 'mintSucklist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  fn: 'mintPaused()(bool)'
  is: true
  says: 'mintPaused at the block: mintSucklist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  file: 'ItAllSucks.sol'
  lines: [1611, 1612]
  has: 'function togglePauseMinting() external onlyOwner { mintPaused = !mintPaused;'
  says: 'the owner can unpause it with togglePauseMinting'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc4192c2888771f7c90397836cb7438ef16839ef9'
  fn: 'owner()(address)'
  is: '0x35f9a10578b9fb077c602d30d48d6829f1c498d4'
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
  note: "tools/verify_card.py, another model, from --prepare: mintSucklist is shut at the block (mintPaused() read; ItAllSucks.sol:1656); the owner can reopen it with togglePauseMinting (line 1611); recovery against the signer, no 1271 selector."
  claims: "b6f0684c595b30c323e798b14347fd272cfc8e1404b3fe889a8a6a890439e900"
related: []
---

## What happens

ItAllSucks's mintSucklist checks the stored signer's ECDSA signature, and at the block mintSucklist is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks mintSucklist. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintSucklist](https://etherscan.io/address/0xc4192c2888771f7c90397836cb7438ef16839ef9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setDeployerAddress and togglePauseMinting](https://etherscan.io/address/0xc4192c2888771f7c90397836cb7438ef16839ef9#code) change the signer and reopen mintSucklist, which is shut at the block.
- The signer at the block is [0x35f9…98d4](https://etherscan.io/address/0x35f9a10578b9fb077c602d30d48d6829f1c498d4), an account without code.

## Reviewer notes

### Mechanism

mintSucklist (ItAllSucks.sol, line 1654) recovers a signer on line 1665 and tests it on line 1666 against the signer it keeps in storage (deployer() returns 0x35f9a10578b9fb077c602d30d48d6829f1c498d4). Neither isValidSignature selector is in the code, so that account is never asked. setDeployerAddress (ItAllSucks.sol, line 1546) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintPaused() is true at the block, so mintSucklist reverts (line 1656). The owner, an account without code that has sent transactions, can unpause it with togglePauseMinting (line 1611); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
