---
id: collectingmetaupgrade-ba24bbf3-rotate-signer-before-migrating
format: 2
title: 'CollectingMetaUpgrade: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every upgrade token is handed out. If the owner adds tokens, a signer with real code breaks signed upgrades.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  name: CollectingMetaUpgrade
  code: verified
  code_url: https://etherscan.io/address/0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc9751cfb46448ce8bb2ed5fa62ef63bbfc237b9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  file: contracts/CollectingMetaUpgrade.sol
  line: 84
  has: address txSigner = ECDSA.recover(hash, sig);
  says: validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  file: contracts/CollectingMetaUpgrade.sol
  line: 85
  has: require(txSigner == signer, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  file: contracts/CollectingMetaUpgrade.sol
  line: 88
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  file: 'contracts/CollectingMetaUpgrade.sol'
  line: 47
  has: 'require(goldIndex < goldTokens.length, "Gold upgrade currently unavailable");'
  says: 'goldUpgrade, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  fn: 'goldIndex()(uint256)'
  is: 450
  says: 'At the block goldIndex() is 450, the length of goldTokens, so the guard fails'
  for:
  - what
  - evidence-3
  - notes
- id: guard-setter
  source: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  file: 'contracts/CollectingMetaUpgrade.sol'
  lines:
  - 113
  - 115
  has: 'function addGoldTokens(uint256[] memory tokens) external onlyOwner{'
  says: 'The owner can add tokens with addGoldTokens'
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  fn: 'owner()(address)'
  is: '0xbc9751cfb46448ce8bb2ed5fa62ef63bbfc237b9'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-3
  - notes
- id: gold-last
  call: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  fn: 'goldTokens(uint256)(uint256)'
  args:
  - '449'
  is: 6178
  says: 'goldTokens(449) is the last gold token'
  for:
  - what
  - evidence-3
  - notes
- id: gold-end
  call: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  fn: 'goldTokens(uint256)(uint256)'
  args:
  - '450'
  reverts: true
  says: 'goldTokens has 450 entries: goldTokens(450) reverts'
  for:
  - what
  - evidence-3
  - notes
- id: royal-index
  call: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  fn: 'royalIndex()(uint256)'
  is: 30
  says: 'royalIndex is 30'
  for:
  - what
  - evidence-3
  - notes
- id: royal-end
  call: '0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3'
  fn: 'royalTokens(uint256)(uint256)'
  args:
  - '30'
  reverts: true
  says: 'royalTokens has 30 entries: royalTokens(30) reverts'
  for:
  - what
  - evidence-3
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSig requires ECDSA.recover == stored signer (lines 84-85), no 1271 selector; slot 3 signer 0xbc97\u2026 is a live EOA that can rotate via changeSigner (line 88)."
  claims: "eb0e6787db7306237abfa67a9288da05760be99f8efb103a091e721a5c9de1d4"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: goldUpgrade, the signed entry, reverts unless this guard holds; At the block goldIndex() is 450, the length of goldTokens, so the guard fails; The owner can add tokens with addGoldTokens; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "39c4ed91b9ecf1a92bfa530a1ff494c59e069af6f2a31e39bdc9a6c12991a665"
related: []
---

## What happens

CollectingMetaUpgrade checks the signer's ECDSA signature for signed upgrades, but every gold and royal token has been handed out. The owner can add tokens; then a signer that takes real code breaks signed upgrades. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validateSig](https://etherscan.io/address/0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3#code) changes the signer.
- [addGoldTokens](https://etherscan.io/address/0xba24bbf3616abaedc4cc6ca5400123a962cf0ca3#code) can add upgrade tokens; all are handed out; only the owner can call it.

## Reviewer notes

### Mechanism

validateSig (contracts/CollectingMetaUpgrade.sol, line 82) recovers a signer on line 84 and tests it on line 85 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/CollectingMetaUpgrade.sol, line 88) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: goldIndex() is 450, the length of goldTokens (goldTokens(449) exists, goldTokens(450) reverts), so goldUpgrade, the signed entry, reverts at line 47; royalUpgrade is used up the same way (royalIndex 30, royalTokens(30) reverts). The owner, an account without code that has sent transactions, can add tokens with addGoldTokens (line 113); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
