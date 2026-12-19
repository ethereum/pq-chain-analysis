---
id: ey3k0nnft-1c410e4c-rotate-signer-before-migrating
format: 2
title: 'Ey3k0nNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed mint is closed: the supply is used up. The owner reopens it with updateMaxSupply.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c410e4c1701f88a2a504f4506251624e8166419'
  name: Ey3k0nNFT
  code: verified
  code_url: https://etherscan.io/address/0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb#code
  proxy_of: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  copies: 2
  family: 61c1272d5bc0871993fe41bc508675df
  upgradeable: 'yes'
  admin: '0xb637b38a0c6b5488d59f5d3f7eaf2059055f381f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 183
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  file: contracts/Ey3k0nNFT.sol
  line: 125
  has: signerAddress == _messageHash.toEthSignedMessageHash().recover(signature),
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  file: contracts/Ey3k0nNFT.sol
  line: 74
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1c410e4c1701f88a2a504f4506251624e8166419'
  fn: signerAddress()(address)
  is: '0xae76434f359c5adb3455c17ad0190129f5fdc774'
  says: The signer it keeps in storage is 0xae76434f359c5adb3455c17ad0190129f5fdc774 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xae76434f359c5adb3455c17ad0190129f5fdc774'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  file: contracts/Ey3k0nNFT.sol
  lines: [113, 116]
  has: 'maxSupply >= lastTokenId + _numTokens, "Minted tokens would exceed supply."'
  says: mint reverts once the supply is used up
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  call: '0x1c410e4c1701f88a2a504f4506251624e8166419'
  fn: lastTokenId()(uint256)
  is: 10000
  says: Last token id at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  call: '0x1c410e4c1701f88a2a504f4506251624e8166419'
  fn: maxSupply()(uint256)
  is: 10000
  says: The cap at the block, reached
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb'
  file: contracts/Ey3k0nNFT.sol
  line: 84
  has: function updateMaxSupply(uint256 _maxSupply) external onlyOwner
  says: Only the owner can raise the cap
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x1c410e4c1701f88a2a504f4506251624e8166419'
  fn: owner()(address)
  is: '0x83f3ca8e47ed439b6f082511921b411198a4379b'
  says: The owner at the block
  for:
  - action
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  code: '0x83f3ca8e47ed439b6f082511921b411198a4379b'
  is: empty
  says: The owner is an account without code
  for:
  - action
  - notes
- id: guard-7
  nonce: '0x83f3ca8e47ed439b6f082511921b411198a4379b'
  is: 219
  says: The owner has sent 219 transactions
  for:
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source shows the supply check (contracts/Ey3k0nNFT.sol:113) reverts before the recover (:125) and the node reads lastTokenId 10000 of maxSupply 10000, so the signed path is closed but the owner can reopen it"
  claims: "25084de230d78a35d97914de737684f946046216c0c2f0477153ba8494ecc1bb"
related: []
---

## What happens

Ey3k0nNFT's mint reverts before its ECDSA signature check: the supply is used up. The owner reopens it with updateMaxSupply. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb#code) takes a signature but reverts while the supply is used up (lastTokenId 10,000 of maxSupply 10,000); the owner raises the cap with updateMaxSupply.
- [updateSignerAddress](https://etherscan.io/address/0xac16699ee3b7a0744f8d4f9542bfb5f6105bf1cb#code) changes the signer; only the owner can call it.
- The signer at the block is [0xae76…c774](https://etherscan.io/address/0xae76434f359c5adb3455c17ad0190129f5fdc774), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Ey3k0nNFT.sol, line 104) requires maxSupply >= lastTokenId + _numTokens on line 114 before it recovers a signer on line 125 and tests it on line 125 against the signer it keeps in storage (signerAddress() returns 0xae76434f359c5adb3455c17ad0190129f5fdc774). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/Ey3k0nNFT.sol, line 74) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: mint reverts at the block: lastTokenId 10,000 equals maxSupply 10,000, so the supply require fails for any _numTokens above 0. The owner 0x83f3…379b (no code, nonce 219) reopens it with updateMaxSupply (line 84).
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2022-07-05, recovering 0x74d4…7b52; 183 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: states the signed mint closed at the card block (supply used up) and its reopening condition.
