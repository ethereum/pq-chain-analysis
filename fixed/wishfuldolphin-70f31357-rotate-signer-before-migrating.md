---
id: wishfuldolphin-70f31357-rotate-signer-before-migrating
format: 2
title: 'WishfulDolphin: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale round is Wait. If the owner opens a round, a signer with real code then breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70f31357800b670350af0f15ce23300d6f382848'
  name: WishfulDolphin
  code: verified
  code_url: https://etherscan.io/address/0x70f31357800b670350af0f15ce23300d6f382848#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x70f31357800b670350af0f15ce23300d6f382848'
  file: contracts/WishfulDolphin.sol
  line: 93
  has: require( messageSigner(messageHash, signature) == _signer, "Signat?ure validation failed");
  says: mintNFT recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x70f31357800b670350af0f15ce23300d6f382848'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70f31357800b670350af0f15ce23300d6f382848'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x70f31357800b670350af0f15ce23300d6f382848'
  file: contracts/WishfulDolphin.sol
  line: 178
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: round-condition
  source: '0x70f31357800b670350af0f15ce23300d6f382848'
  file: contracts/WishfulDolphin.sol
  line: 89
  has: require( currentSalesRound > salesRound.Wait, "Whitelist Sales has not begun yet.");
  says: mintNFT (whitelist) requires a round after Wait, before messageSigner is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-is-wait
  call: '0x70f31357800b670350af0f15ce23300d6f382848'
  fn: contractStatus()(uint256,uint256,uint256,uint8,uint8,uint8)
  is:
  - '0'
  - '20000000000000000'
  - '2500'
  - '0'
  - '0'
  - '0'
  says: currentSalesRound is 0 (Wait) at the block, so the whitelist mint always reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sales-setter
  source: '0x70f31357800b670350af0f15ce23300d6f382848'
  file: contracts/WishfulDolphin.sol
  lines:
  - 62
  - 66
  has: 'function updateSales(uint8 sRound, uint8 sStatus, uint8 sType) external onlyOwner { currentSalesRound = salesRound(sRound);'
  says: The owner can set any round, status and type with no guard
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x70f31357800b670350af0f15ce23300d6f382848'
  fn: owner()(address)
  is: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
  says: The owner is a live account that can open a round and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xdf5b3a5cebb78a15a5017d056a260969c902e317'
  min: 1
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintNFT checks the recovered signer against stored _signer (WishfulDolphin.sol:93), no 1271 selector in code; owner-only updateSigner (line 178) rotates it; owner is a live EOA"
  claims: "5d0fd0d2cbd71d543141407e172fce0c14fc94ff5129ed566af034dccd0a0784"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintNFT checks stored _signer (WishfulDolphin.sol:93); round is Wait; owner EOA can updateSales (:62) and updateSigner (:178); no 1271"
  claims: "755ce861a70de08e0fc4bb692588b57c7d514737cb9e4b92d036333a3357a500"
related: []
---

## What happens

WishfulDolphin's signed whitelist mint, mintNFT, is dormant: the round is still Wait. The owner can open a round; the mint then needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace it first.

## Evidence

- [mintNFT](https://etherscan.io/address/0x70f31357800b670350af0f15ce23300d6f382848#code) requires a round after Wait, then recovers the signature with ECDSA against the stored signer.
- [updateSigner and updateSales](https://etherscan.io/address/0x70f31357800b670350af0f15ce23300d6f382848#code) replace the signer and set any round, status or type; only the owner can call them.
- The sale round is Wait; the owner is [0xdf5b…2e317](https://etherscan.io/address/0xdf5b3a5cebb78a15a5017d056a260969c902e317), an account without code.

## Reviewer notes

### Mechanism

mintNFT (contracts/WishfulDolphin.sol, line 85) recovers a signer on line 93 and tests it on line 93 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/WishfulDolphin.sol, line 178) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentSalesRound is 0 (Wait) and mintNFT (line 89) requires a round after Wait. The owner, an account without code that has sent transactions, can reopen it with updateSales (line 62), unguarded; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the Wait round and the owner's updateSales that reopens it; migration notice and rating stand.
