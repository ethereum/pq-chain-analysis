---
id: pillasstones-16c776d2-rotate-signer-before-migrating
format: 2
title: 'PillasStones: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'BurnToMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  name: PillasStones
  code: verified
  code_url: https://etherscan.io/address/0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc555b97413b53dacf142a93399268f2a62d793f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: src/PillasStones.sol
  line: 139
  has: if (ECDSA.recover(digest, sig) != signer) revert BadSignature();
  says: burnToMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: src/PillasStones.sol
  line: 256
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  fn: signer()(address)
  is: '0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9'
  says: The signer it keeps in storage is 0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-condition
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: PillasStones.sol
  line: 131
  has: if (!mintActive) revert MintInactive();
  says: burnToMint reverts while minting is off
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-off
  call: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  fn: mintActive()(bool)
  is: false
  says: Minting is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: mint-setter
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: PillasStones.sol
  lines:
  - 251
  - 252
  has: function setMintActive(bool active) external onlyOwner { mintActive = active;
  says: The owner can turn minting on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  fn: owner()(address)
  is: '0xc555b97413b53dacf142a93399268f2a62d793f0'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: batch-entry
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: PillasStones.sol
  line: 161
  has: 'function burnToMintBatch('
  says: burnToMintBatch is a second signed entry point
  for: [what, justification, evidence-1, notes]
- id: batch-condition
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: PillasStones.sol
  line: 168
  has: 'if (!mintActive) revert MintInactive();'
  says: burnToMintBatch reverts while minting is off
  for: [what, evidence-1, notes]
- id: batch-recover
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: PillasStones.sol
  line: 188
  has: 'if (ECDSA.recover(digest, sig) != signer) revert BadSignature();'
  says: burnToMintBatch recovers each signature with ECDSA against the stored signer
  for: [what, evidence-1, notes]
- id: shut-condition
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: 'PillasStones.sol'
  line: 131
  has: 'if (!mintActive) revert MintInactive();'
  says: 'burnToMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  fn: 'mintActive()(bool)'
  is: false
  says: 'mintActive at the block: burnToMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  file: 'PillasStones.sol'
  lines: [251, 252]
  has: 'function setMintActive(bool active) external onlyOwner { mintActive = active;'
  says: 'the owner can turn it on with setMintActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f'
  fn: 'owner()(address)'
  is: '0xc555b97413b53dacf142a93399268f2a62d793f0'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: burnToMint compares ECDSA.recover with stored signer (line 139), no 1271 selector; setSigner open (paramsSealed false, live owner); signer 0xe779\u2026cdf9 has no code"
  claims: "3b48e045fd0e5e2ff5792464928216389c0ba6559b519006295351f41e28eb1e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burnToMint reverts while mintActive() is false (PillasStones.sol:131); the owner can turn it on with setMintActive (line 251)."
  claims: "b9cbc2830219de0278a7ed40bc7dc49ef97008f6033e5afedd30eca1b87dc700"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burnToMint (131) and burnToMintBatch (161, 168) both revert while mintActive() is false, then recover against the stored signer (139, 188); setMintActive (251) is owner-only."
  claims: "fc3083586c7b2bf5d943e3f5909963cff76b8be51b2df64b6eb7527ad224a029"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: burnToMint is shut at the block (mintActive() read; PillasStones.sol:131); the owner can reopen it with setMintActive (line 251); recovery against the signer, no 1271 selector."
  claims: "5075908a9cf97b20b97371a00f8c78141e6919038b2b55a64261d74f04cd0a13"
related: []
---

## What happens

PillasStones's burnToMint checks the stored signer's ECDSA signature, and at the block burnToMint is shut: mintActive is off. The owner can turn it on; then a signer that takes real code breaks burnToMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [burnToMint and burnToMintBatch](https://etherscan.io/address/0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f#code) revert while minting is off, then recover each signature with ECDSA against the stored signer.
- At the block mintActive is off; the owner can turn it on with [setMintActive](https://etherscan.io/address/0x16c776d2ac7b7ab74dea14fd73656e96f9a3887f#code).
- Minting is off; the owner is [0xc555…93f0](https://etherscan.io/address/0xc555b97413b53dacf142a93399268f2a62d793f0), an account without code.

## Reviewer notes

### Mechanism

burnToMint (src/PillasStones.sol, line 124) recovers a signer on line 139 and tests it on line 139 against the signer it keeps in storage (signer() returns 0xe779de6a510ea4b0aa94d73d9d4247e08e34cdf9). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/PillasStones.sol, line 256) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive() is false, so burnToMint reverts on line 131 and burnToMintBatch (line 161) on line 168, before their recoveries (lines 139 and 188). The owner, an account without code that has sent transactions, can turn it on with setMintActive (line 251); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: mintActive() is false at the block, so burnToMint reverts (line 131). The owner, an account without code that has sent transactions, can turn it on with setMintActive (line 251); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that minting is off and the owner's way to turn it on; migration notice and rating stand.
- 2026-12-09: a second reading (#371) adds burnToMintBatch, the second signed function behind the same switch; migration notice and rating stand.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
