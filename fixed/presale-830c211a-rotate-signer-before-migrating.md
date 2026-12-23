---
id: presale-830c211a-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Buying is off. If the owner turns it back on, a signer with real code breaks signed NFT purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x830c211aa523f2ca9ff402914eb04a02b3798f5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b764564639032f61fda5360727577a4cbce75cb'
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
  source: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  file: contracts/PreSale.sol
  line: 651
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  file: contracts/PreSale.sol
  line: 536
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  fn: signerWallet()(address)
  is: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  says: The signer it keeps in storage is 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  file: 'contracts/PreSale.sol'
  lines:
  - 176
  - 177
  has: 'modifier canBuy(IERC20 token, uint256 deadline) { _canBuy(token, deadline);'
  says: 'canBuy, the modifier of every signed purchase, runs _canBuy before the body'
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  file: 'contracts/PreSale.sol'
  lines:
  - 691
  - 692
  has: 'if (!buyEnabled) { revert BuyNotEnabled();'
  says: 'A signed purchase reverts unless buying is enabled'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  fn: 'buyEnabled()(bool)'
  is: false
  says: 'At the block buyEnabled() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  file: 'contracts/PreSale.sol'
  line: 524
  has: 'function enableBuy(bool enabled) external onlyOwner {'
  says: 'The owner can turn buying back on with enableBuy'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x830c211aa523f2ca9ff402914eb04a02b3798f5b'
  fn: 'owner()(address)'
  is: '0x3b764564639032f61fda5360727577a4cbce75cb'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x3b764564639032f61fda5360727577a4cbce75cb'
  is: empty
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x3b764564639032f61fda5360727577a4cbce75cb'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: PreSale.sol:651 compares an ECDSA.recover result with the stored signerWallet (0x8002\u2026b9d5, no code), with no 1271 path; owner-only changeSigner (line 536) can replace it."
  claims: "c7742cf3606384d91aab9630fd6957f356db74ac8a373f31bb549e2ed66ed8d2"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all three signed NFT purchases carry canBuy, whose _canBuy reverts when !buyEnabled (PreSale.sol:691); buyEnabled false at the block; enableBuy onlyOwner, owner an active EOA"
  claims: "9918824f0301cb79d26563dfc4a5f21841ddfda2a0fd1a7de72c4a5cccc7132a"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for node and miner NFT purchases, but buying is off. The owner can turn it back on; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x830c211aa523f2ca9ff402914eb04a02b3798f5b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and enableBuy](https://etherscan.io/address/0x830c211aa523f2ca9ff402914eb04a02b3798f5b#code) change the signer and turn buying on, which is off; only the owner can call them.
- The signer at the block is [0x8002…b9d5](https://etherscan.io/address/0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/PreSale.sol, line 650) recovers a signer on line 651 and tests it on line 651 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 536) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: buyEnabled() is false, so purchaseNodeNFT, purchaseMinerNFT and purchaseMinerNFTDiscount, the signed entries, revert in _canBuy (contracts/PreSale.sol, line 691, run by the canBuy modifier at line 177) before the signature check. The owner, an account without code that has sent transactions, can turn buying back on with enableBuy (line 524); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
