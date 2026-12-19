---
id: presale-10ab46cc-rotate-signer-before-migrating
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
  address: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x10ab46cc6b126078f19d82882408dc067601ec16#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc5031c5aa0e730b97a5fb16725bfac9480fa727'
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
  source: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  file: contracts/PreSale.sol
  line: 930
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  file: contracts/PreSale.sol
  line: 346
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x10ab46cc6b126078f19d82882408dc067601ec16'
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
- id: round-condition
  source: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  file: Rounds.sol
  lines:
  - 216
  - 217
  has: if (block.timestamp >= dataRound.endTime) { revert RoundEnded();
  says: A purchase reverts once its round has ended
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-check-call
  source: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  file: PreSale.sol
  line: 893
  has: _verifyInRound(round);
  says: Every purchase validation checks the round
  for:
  - what
  - evidence-1
  - notes
- id: round-2-ended
  call: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 1741878600
  - 1743091200
  - 310000000000000
  says: Round 2 ended at 1743091200 (March 2025)
  for:
  - what
  - evidence-3
  - notes
- id: no-round-3
  call: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 0
  - 0
  - 0
  says: No round 3 exists
  for:
  - what
  - evidence-3
  - notes
- id: round-setter
  source: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  file: Rounds.sol
  line: 97
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: The owner can open a new round
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x10ab46cc6b126078f19d82882408dc067601ec16'
  fn: owner()(address)
  is: '0xbc5031c5aa0e730b97a5fb16725bfac9480fa727'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 930 compares the ECDSA recover result with signerWallet, which is stored and has no 1271 path; onlyOwner changeSigner (l.346) replaces it; the signer 0x8002\u2026 has no code; owner is an EOA."
  claims: "9b726e5daa0b6acf48bff5a3be0758f3738cb2409e651a1c628b80bca25f132e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every purchase calls _verifyInRound (PreSale.sol:893); round 2 ended at 1743091200 and rounds(3) is empty; the owner can add a round (Rounds.sol:97)."
  claims: "8a92c4c87af0730f1265da81e033332d96bea4c86cdb7285a54ebe44e725d5c6"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, and every sale round has ended: the last closed in March 2025. The owner can create a new round; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x10ab46cc6b126078f19d82882408dc067601ec16#code) recovers the signature with ECDSA against the stored signer; each purchase also requires its round to be open.
- [createNewRound](https://etherscan.io/address/0x10ab46cc6b126078f19d82882408dc067601ec16#code) opens a new round; only the owner can call it.
- Round 2 ended in March 2025 and no round 3 exists. The owner is [0xbc50…a727](https://etherscan.io/address/0xbc5031c5aa0e730b97a5fb16725bfac9480fa727), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 929) recovers a signer on line 930 and tests it on line 930 against the signer it keeps in storage (signerWallet() returns 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 346) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: round 2 ended at 1743091200 and rounds(3) is empty, so _verifyInRound (PreSale.sol:893, Rounds.sol:216) reverts for every round. The owner, an account without code that has sent transactions, can open a round with createNewRound (Rounds.sol:97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that every sale round has ended and the owner's way to open one; migration notice and rating stand.
