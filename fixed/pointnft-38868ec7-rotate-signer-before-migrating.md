---
id: pointnft-38868ec7-rotate-signer-before-migrating
format: 2
title: 'PointNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  name: PointNFT
  code: verified
  code_url: https://etherscan.io/address/0x38868ec75087ea960a9a50bc9a357716418e508d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x124de657f82ba13a8f071d76ed1a8d94f979b193'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setDummy before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  file: PointNFT.sol
  line: 1107
  has: return dummy == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), _v, _r,
    _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  file: PointNFT.sol
  line: 1167
  has: function setDummy
  says: setDummy changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  file: 'PointNFT.sol'
  line: 1111
  has: 'require(mintState, "Minting is currently closed!");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  fn: 'mintState()(bool)'
  is: false
  says: 'mintState at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  file: 'PointNFT.sol'
  lines: [1066, 1067]
  has: 'function toggleMintState() external onlyOwner { mintState = !mintState;'
  says: 'the owner can turn it on with toggleMintState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x38868ec75087ea960a9a50bc9a357716418e508d'
  fn: 'owner()(address)'
  is: '0x124de657f82ba13a8f071d76ed1a8d94f979b193'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidAccessMessage (PointNFT.sol:1107) checks ecrecover against stored dummy (slot 8, set), no 1271 selector; owner-only setDummy (line 1167) replaces it and the owner has no code."
  claims: "38882da026156abb8593d19b6ae815761fa6d605c75182b11e00fc174c21b1cf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mintState() read; PointNFT.sol:1111); the owner can reopen it with toggleMintState (line 1066); recovery against the signer, no 1271 selector."
  claims: "7b0487b59a63f537e03a8852775f4400b6a60567c971ebcfb2e383c832ac30cf"
related: []
---

## What happens

PointNFT's mint checks the stored signer's ECDSA signature, and at the block mint is shut: mintState is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x38868ec75087ea960a9a50bc9a357716418e508d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setDummy](https://etherscan.io/address/0x38868ec75087ea960a9a50bc9a357716418e508d#code) changes the signer; only the owner can call it.
- At the block mintState is off; the owner can turn it on with [toggleMintState](https://etherscan.io/address/0x38868ec75087ea960a9a50bc9a357716418e508d#code).

## Reviewer notes

### Mechanism

isValidAccessMessage (PointNFT.sol, line 1105) recovers a signer on line 1107 and tests it on line 1107 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setDummy (PointNFT.sol, line 1167) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintState() is false at the block, so mint reverts (line 1111). The owner, an account without code that has sent transactions, can turn it on with toggleMintState (line 1066); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
