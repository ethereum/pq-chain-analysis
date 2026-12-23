---
id: presale-9990b5a3-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Every sale round has ended. If the owner opens a round, a signer with real code breaks purchases.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x9990b5a321a5571262a2a82e278492c3ccbd8c69#code
  copies: 7
  family: 77a61bc4b84ffd0988d3055449216900
  upgradeable: 'no'
  admin: '0x88e1fbef5102dc80de4b8ef32cf718d75b9d743e'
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
  source: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  file: contracts/PreSale.sol
  line: 862
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  file: contracts/PreSale.sol
  line: 322
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: The signer it keeps in storage is 0x3359eece2aa7d9b624a75ba964a0f0d8970927e4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  file: contracts/Rounds.sol
  lines:
  - 216
  - 217
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: A purchase reverts once its round has ended
  for:
  - what
  - justification
  - notes
- id: guard-call
  source: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  file: contracts/PreSale.sol
  line: 824
  has: '_verifyInRound(round);'
  says: _validatePurchase, which every purchase runs before the signature check, checks the round
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  fn: getRoundCount()(uint32)
  is: 1
  says: One round exists at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-round-1
  call: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1765985580
  - 1765985640
  - 6000000000000000
  says: Round 1, the only one, ended at 1765985640 (December 2025), before the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  file: contracts/Rounds.sol
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: The owner can open a new round with createNewRound
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9990b5a321a5571262a2a82e278492c3ccbd8c69'
  fn: owner()(address)
  is: '0x88e1fbef5102dc80de4b8ef32cf718d75b9d743e'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x88e1fbef5102dc80de4b8ef32cf718d75b9d743e'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x88e1fbef5102dc80de4b8ef32cf718d75b9d743e'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PreSale.sol:862 recovers vs signerWallet (EOA); _validatePurchase:824 runs _verifyInRound before it; roundCount 1, round 1 ended 1765985640; createNewRound onlyOwner"
  claims: "74d835e76404e9ee88953ec26b679d55c3b36553f709794516a5418f3c028445"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, but its only sale round has ended. The owner can open a new round; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x9990b5a321a5571262a2a82e278492c3ccbd8c69#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0x9990b5a321a5571262a2a82e278492c3ccbd8c69#code) change the signer and open a round; the only round ended in December 2025. Only the owner can call them.
- The signer at the block is [0x3359…27e4](https://etherscan.io/address/0x3359eece2aa7d9b624a75ba964a0f0d8970927e4), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 861) recovers a signer on line 862 and tests it on line 862 against the signer it keeps in storage (signerWallet() returns 0x3359eece2aa7d9b624a75ba964a0f0d8970927e4). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 322) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getRoundCount() is 1 and round 1 ended at 1765985640, so _verifyInRound (PreSale.sol line 824, Rounds.sol line 216), which runs before the signature check, reverts for every round. The owner, an account without code that has sent transactions, can open a round with createNewRound (Rounds.sol line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
