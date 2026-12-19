---
id: dice2win-255ada48-rotate-signer-before-migrating
format: 2
title: Dice2Win bets stop if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code; the owner can set another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x255ada4861eb06a7b77a3b823280194923b12079'
  name: Dice2Win
  code: verified
  code_url: https://etherscan.io/address/0x255ada4861eb06a7b77a3b823280194923b12079#code
  copies: 1
  upgradeable: 'no'
  admin: '0x694f59266d12e339047353a170e21233806ab900'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signer with setSecretSigner before reopening bets, and replace it before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x255ada4861eb06a7b77a3b823280194923b12079'
  file: d1ceeee3ecfff60d9532c37c9d24f68ca0e96453_Dice2Win.sol
  line: 210
  has: require (secretSigner == ecrecover(signatureHash, 27, r, s));
  says: placeBet accepts only a signature that recovers to the stored secretSigner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x255ada4861eb06a7b77a3b823280194923b12079'
  file: d1ceeee3ecfff60d9532c37c9d24f68ca0e96453_Dice2Win.sol
  lines:
  - 138
  - 140
  has: function setSecretSigner(address newSecretSigner) external onlyOwner { secretSigner = newSecretSigner;
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x255ada4861eb06a7b77a3b823280194923b12079'
  file: d1ceeee3ecfff60d9532c37c9d24f68ca0e96453_Dice2Win.sol
  line: 112
  has: secretSigner = DUMMY_ADDRESS;
  says: the constructor writes a placeholder signer
  for:
  - what
- id: dummy
  source: '0x255ada4861eb06a7b77a3b823280194923b12079'
  file: d1ceeee3ecfff60d9532c37c9d24f68ca0e96453_Dice2Win.sol
  line: 65
  has: address constant DUMMY_ADDRESS = 0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE;
  says: the placeholder is 0xEeee...EEeE
  for:
  - what
- id: signer-unset
  call: '0x255ada4861eb06a7b77a3b823280194923b12079'
  fn: secretSigner()(address)
  is: '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  says: the signer at the block is still the deployment placeholder
  for:
  - action
  - what
- id: owner
  call: '0x255ada4861eb06a7b77a3b823280194923b12079'
  fn: owner()(address)
  is: '0x694f59266d12e339047353a170e21233806ab900'
  says: the owner who can set the signer
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x694f59266d12e339047353a170e21233806ab900'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x694f59266d12e339047353a170e21233806ab900'
  is: 119
  says: the owner key has sent 119 transactions
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x255ada4861eb06a7b77a3b823280194923b12079'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: no-1271
  bytecode: '0x255ada4861eb06a7b77a3b823280194923b12079'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x255ada4861eb06a7b77a3b823280194923b12079'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-255ada48, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: dormant stored-signer notice, placeholder signer, live owner can set one; INFORMATIONAL'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet requires secretSigner == ecrecover (line 210), setSecretSigner is onlyOwner (138-140); node reads the placeholder signer, a plain owner with nonce 119, no ETH and no 1271 selectors."
  claims: "4df51fe1c01abaab4b00ade176c9aa708062cf9e74089e2329a406ef1934c6d7"
related: []
---

## What happens

Dice2Win takes a bet only with an ECDSA signature of the signer it keeps in storage. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is dormant: its signer is still the placeholder set at deployment and it holds no ETH; its owner can set a signer.

## Evidence

- [placeBet](https://etherscan.io/address/0x255ada4861eb06a7b77a3b823280194923b12079#code) requires the ECDSA recovery to equal secretSigner, which the owner sets with setSecretSigner.

## Reviewer notes

### Mechanism

placeBet (lines 195-251) hashes (commitLastBlock, commit) and requires secretSigner == ecrecover(hash, 27, r, s) on line 210; there is no ERC-1271 branch and neither isValidSignature selector is in the runtime code. setSecretSigner (lines 138-140, onlyOwner) replaces the signer. The constructor writes the placeholder 0xEeee...EEeE (line 112, constant on line 65), and secretSigner() still returns it at the block, so no bet can be signed today. The owner 0x694f...b900 is a plain account (no code, nonce 119) and can call setSecretSigner, so the path can be reopened. The ecrecover call is a Solidity 0.4 built-in that forwards all gas, so no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and placeBet compares only the recovery (line 210).
- Ruled out: path closed for good: the signer is the deployment placeholder, but a live owner (no code, nonce 119) can call setSecretSigner.
- Ruled out: copies: copies_at_block.tsv lists only this address for its family, with no other account running the code.
- Ruled out: holdings: only ETH (0) was read; token balances were not listed, so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
