---
id: presale-df5c53d1-rotate-signer-before-migrating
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
  address: '0xdf5c53d1a6532a1349440758851b994348bafced'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xdf5c53d1a6532a1349440758851b994348bafced#code
  copies: 1
  upgradeable: 'no'
  admin: '0x19de7783854827ce488f27405ea9ef20609483ce'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 89
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdf5c53d1a6532a1349440758851b994348bafced'
  file: contracts/PreSale.sol
  line: 567
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdf5c53d1a6532a1349440758851b994348bafced'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdf5c53d1a6532a1349440758851b994348bafced'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdf5c53d1a6532a1349440758851b994348bafced'
  file: contracts/PreSale.sol
  line: 273
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdf5c53d1a6532a1349440758851b994348bafced'
  fn: signerWallet()(address)
  is: '0x6f176fc8880f512c7b24e599e5f69ac932b7e235'
  says: The signer it keeps in storage is 0x6f176fc8880f512c7b24e599e5f69ac932b7e235 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6f176fc8880f512c7b24e599e5f69ac932b7e235'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x6c6e6c3c4c8adae064931a6d1ecf9b02f72491d2a9deb2e640105158816cdd37'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: guard-condition
  source: '0xdf5c53d1a6532a1349440758851b994348bafced'
  file: contracts/Rounds.sol
  lines:
  - 227
  - 228
  has: 'if (block.timestamp >= dataRound.endTime) { revert RoundEnded();'
  says: A purchase reverts once its round has ended
  for:
  - what
  - justification
  - notes
- id: guard-call
  source: '0xdf5c53d1a6532a1349440758851b994348bafced'
  file: contracts/PreSale.sol
  line: 538
  has: '_verifyInRound(round);'
  says: _validatePurchase, which both purchases run before the signature check, checks the round
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xdf5c53d1a6532a1349440758851b994348bafced'
  fn: getCurrentOngoingRound()(uint32)
  is: 0
  says: No round is open at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-count
  call: '0xdf5c53d1a6532a1349440758851b994348bafced'
  fn: getRoundCount()(uint32)
  is: 4
  says: Four rounds exist at the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-round-4
  call: '0xdf5c53d1a6532a1349440758851b994348bafced'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 4
  is:
  - 1789383600
  - 1789988400
  - 35000000000000000
  says: Round 4, the last, ended at 1789988400 (September 2026), before the block
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xdf5c53d1a6532a1349440758851b994348bafced'
  file: contracts/Rounds.sol
  line: 97
  has: 'function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {'
  says: The owner can open a new round with createNewRound
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xdf5c53d1a6532a1349440758851b994348bafced'
  fn: owner()(address)
  is: '0x19de7783854827ce488f27405ea9ef20609483ce'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x19de7783854827ce488f27405ea9ef20609483ce'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: The owner is a key-held account with an EIP-7702 delegation
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x19de7783854827ce488f27405ea9ef20609483ce'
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
  note: "tools/verify_card.py, another model, from --prepare: PreSale.sol:567 recovers vs signerWallet (EOA); both purchases run _verifyInRound (538) first; getCurrentOngoingRound 0, round 4 ended Sep 2026; owner (7702-delegated key) can createNewRound"
  claims: "dce8417ee18e34fc67a849b2cbe74d697d23301ce56d9629d07693655c6d3b5a"
related: []
---

## What happens

PreSale checks the stored signer's ECDSA signature on every purchase, but every sale round has ended. The owner can open a new round; then purchases fail if that signer takes real code. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0xdf5c53d1a6532a1349440758851b994348bafced#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner and createNewRound](https://etherscan.io/address/0xdf5c53d1a6532a1349440758851b994348bafced#code) change the signer and open a round; no round is open, the last ended in September 2026. Only the owner can call them.
- The signer at the block is [0x6f17…e235](https://etherscan.io/address/0x6f176fc8880f512c7b24e599e5f69ac932b7e235), an account without code.

## Reviewer notes

### Mechanism

_verifyMessage (contracts/PreSale.sol, line 566) recovers a signer on line 567 and tests it on line 567 against the signer it keeps in storage (signerWallet() returns 0x6f176fc8880f512c7b24e599e5f69ac932b7e235). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/PreSale.sol, line 273) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getCurrentOngoingRound() is 0, getRoundCount() is 4 and round 4 ended at 1789988400, so _verifyInRound (PreSale.sol line 538, Rounds.sol line 227), which runs before the signature check, reverts for every round. The owner, a key-held account with an EIP-7702 delegation that has sent transactions, can open a round with createNewRound (Rounds.sol line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
