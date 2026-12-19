---
id: presale-20361bc4-rotate-signer-before-migrating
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
  address: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x20361bc401ea01e5d6e01596c445af1a48e1171b#code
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
  source: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  file: contracts/PreSale.sol
  line: 690
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  file: contracts/PreSale.sol
  line: 262
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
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
- id: round-condition
  source: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  file: Rounds.sol
  lines:
  - 200
  - 201
  has: if (block.timestamp >= dataRound.endTime) { revert RoundEnded();
  says: A purchase reverts once its round has ended
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-check-call
  source: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  file: PreSale.sol
  line: 661
  has: _verifyInRound(round);
  says: Every purchase validation checks the round
  for:
  - what
  - evidence-1
  - notes
- id: round-5-ended
  call: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 5
  is:
  - 1721012400
  - 1723647600
  - 4400000000000000
  says: Round 5 ended at 1723647600 (August 2024)
  for:
  - what
  - evidence-3
  - notes
- id: no-round-6
  call: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 6
  is:
  - 0
  - 0
  - 0
  says: No round 6 exists
  for:
  - what
  - evidence-3
  - notes
- id: round-setter
  source: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  file: Rounds.sol
  line: 98
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: The owner can open a new round
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x20361bc401ea01e5d6e01596c445af1a48e1171b'
  fn: owner()(address)
  is: '0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: PreSale.sol:690 compares ECDSA.recover with the stored signerWallet (0x3088\u202616eb, no code), has no 1271 path, and the owner can replace the signer with changeSigner (line 262)."
  claims: "4441978edc6d9f03ed7cb23eb624cc95894ef03954e60d8a5103a7d72b3bf8a0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every purchase calls _verifyInRound (PreSale.sol:661); round 5 ended at 1723647600 and rounds(6) is empty; the owner can add a round (Rounds.sol:98)."
  claims: "4326f6a6e9286e531fa0877ebb56b61f5fd96cd89cb0d6f4a2d75f596eecf402"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, and every sale round has ended: the last closed in August 2024. The owner can create a new round; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x20361bc401ea01e5d6e01596c445af1a48e1171b#code) recovers the signature with ECDSA against the stored signer; each purchase also requires its round to be open.
- [createNewRound](https://etherscan.io/address/0x20361bc401ea01e5d6e01596c445af1a48e1171b#code) opens a new round; only the owner can call it.
- Round 5 ended in August 2024 and no round 6 exists. The owner is [0xf414…c1d1](https://etherscan.io/address/0xf414b6cf553c65adb145b78f2e87694aa3c9c1d1), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 689) recovers a signer on line 690 and tests it on line 690 against the signer it keeps in storage (signerWallet() returns 0x3088149945e0dfdf78f10650a36cd0c1fb8816eb). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 262) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: rounds 1 to 5 ended by 1723647600 and rounds(6) is empty, so _verifyInRound (PreSale.sol:661, Rounds.sol:200) reverts for every round. The owner, an account without code that has sent transactions, can open a round with createNewRound (Rounds.sol:98); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that every sale round has ended and the owner's way to open one; migration notice and rating stand.
