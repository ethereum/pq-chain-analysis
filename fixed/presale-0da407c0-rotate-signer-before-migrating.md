---
id: presale-0da407c0-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sale rounds have ended. If the owner opens a new round, a signer with real code breaks purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x0da407c0eadddb43f3839b3203fa073e5c1f0bde#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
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
  source: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  file: contracts/PreSale.sol
  line: 654
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  file: contracts/PreSale.sol
  line: 237
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  fn: signerWallet()(address)
  is: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  says: The signer it keeps in storage is 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  file: contracts/Rounds.sol
  line: 200
  has: if (block.timestamp >= dataRound.endTime) {
  says: Every signed purchase reverts in _verifyInRound once the round's end time has passed
  for:
  - what
  - justification
  - notes
- id: guard-call
  source: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  file: contracts/PreSale.sol
  line: 625
  has: _verifyInRound(round);
  says: _validatePurchase checks the round before the signature is checked
  for:
  - what
  - notes
- id: guard-count
  call: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  fn: getRoundCount()(uint32)
  is: 1
  says: At the block round 1 is the last round created; a later round has no end time and counts as ended
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  call: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1718480700
  - 1718480760
  - 2600000000000000
  says: Round 1 ended at 1718480760, before the block, so the guard fails for every round
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  file: contracts/Rounds.sol
  line: 98
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: The owner can open a new sale round with createNewRound
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0da407c0eadddb43f3839b3203fa073e5c1f0bde'
  fn: owner()(address)
  is: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
  is: empty
  says: The owner's account has no code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
  min: 1
  says: The owner's account has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 654 of PreSale.sol compares ECDSA.recover with the stored signerWallet, with no 1271 path. changeSigner (line 237) replaces the signer, and 0x3088\u202616eb has no code."
  claims: "8339ab3e73cfe35f4b814a03a143968f667d2d37d9bbe105934348031f4abc4e"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all four signed purchases run _verifyInRound before _verifyMessage (PreSale.sol:625,709,725); round 1, the last, ended 1718480760; owner EOA can reopen with createNewRound (Rounds.sol:98)"
  claims: "5e0b33246dc9b656167fb9c1c32347b53424771cae3222f81b9e7794af3119c1"
related: []
---

## What happens

PreSale checks the signer's ECDSA signature for every purchase, but its last sale round has ended. The owner can open a new round; then a signer that takes real code breaks purchases. EIP-7702 delegations still work. changeSigner changes the signer.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x0da407c0eadddb43f3839b3203fa073e5c1f0bde#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x0da407c0eadddb43f3839b3203fa073e5c1f0bde#code) change the signer and open a new sale round; every round has ended, and only the owner can call them.
- The signer at the block is [0x3088…16eb](https://etherscan.io/address/0x3088149945e0dfdf78f10650a36cd0c1fb8816eb), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 653) recovers a signer on line 654 and tests it on line 654 against the signer it keeps in storage (signerWallet() returns 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 237) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: round 1, the last round created, ended in June 2024 (end time 1718480760), and a later round has no end time, so every signed purchase reverts in _verifyInRound (Rounds.sol, line 200), which _validatePurchase calls before the signature check (PreSale.sol, line 625). The owner, an account without code that has sent transactions, can open a new round with createNewRound (Rounds.sol, line 98, onlyOwner); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
