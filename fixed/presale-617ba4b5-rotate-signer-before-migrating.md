---
id: presale-617ba4b5-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No sale round has ever been opened. If the owner opens one, a signer with real code breaks signed purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e#code
  copies: 3
  family: 7b2ad47634985acea10cae6dc1fa1678
  upgradeable: 'no'
  admin: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: contracts/PreSale.sol
  line: 828
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: contracts/PreSale.sol
  line: 326
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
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
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: 'contracts/PreSale.sol'
  line: 799
  has: '_verifyInRound(round);'
  says: '_validatePurchase, which every signed purchase calls before _verifyMessage, checks the round'
  for:
  - what
  - justification
  - notes
- id: guard-condition
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: 'contracts/Rounds.sol'
  lines:
  - 216
  - 217
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: 'A purchase reverts unless the round it names is open; a round never created has end time 0'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  fn: 'getRoundCount()(uint32)'
  is: 0
  says: 'At the block no round has been created, so every round has end time 0 and the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-round-zero
  call: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  fn: 'rounds(uint32)(uint256,uint256,uint256)'
  args:
  - 0
  is:
  - 0
  - 0
  - 0
  says: 'Round 0 holds no times'
  for:
  - what
  - notes
- id: guard-setter
  source: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  file: 'contracts/Rounds.sol'
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: 'The owner can open a round with createNewRound'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e'
  fn: 'owner()(address)'
  is: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
  is: empty
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xe733a9b6db083c6219d18c25b90ad49f4e91509a'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: PreSale.sol:828 compares ECDSA.recover with the stored signerWallet (0x8002\u2026b9d5, no code) and has no 1271 selector; the owner can call changeSigner (line 326) to replace it."
  claims: "d10b14265b75f7d24798f280c8db7218330b29fd7eb0cd2da8cffd268a436706"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dormant signed path: getRoundCount 0 so every round has endTime 0 and _verifyInRound (Rounds.sol:216, via PreSale.sol:799) reverts before _verifyCode; owner-only createNewRound opens one"
  claims: "72dbd6a85f0e1dbf13e0ded14008186b819779648fe747741ef4c799500eecb1"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for purchases, but no sale round has ever been opened. The owner can open one; then a signer that takes real code breaks signed purchases. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x617ba4b5dadedb85f05914bd01d1df4f8b3b833e#code) change the signer and open a sale round; no round is open; only the owner can call them.
- The signer at the block is [0x8002…b9d5](https://etherscan.io/address/0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 827) recovers a signer on line 828 and tests it on line 828 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 326) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 0, so no round has been created and every round has end time 0; the four signed purchase functions revert in _verifyInRound (contracts/Rounds.sol, line 216, called at contracts/PreSale.sol, line 799) before the signature check. buyEnabled() is true. The owner, an account without code that has sent transactions, can open a round with createNewRound (contracts/Rounds.sol, line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
