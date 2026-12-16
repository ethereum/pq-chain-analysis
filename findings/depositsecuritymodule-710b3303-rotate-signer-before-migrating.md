---
id: depositsecuritymodule-710b3303-rotate-signer-before-migrating
format: 2
title: Guardian keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Each recovered signer must be a stored guardian address; the guardian setters carry an owner guard.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  name: DepositSecurityModule
  code: verified
  code_url: https://etherscan.io/address/0x710b3303fb508a84f10793c1106e32be873c24cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: contract DepositSecurityModule {
  says: the contract is named DepositSecurityModule
  line: 26
  for:
  - name
- id: dep
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: function depositBufferedEther(
  says: a deposit function that takes guardian signatures
  line: 421
  for:
  - what
- id: recover
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: address signerAddr = ECDSA.recover(msgHash, sigs[i].r, sigs[i].vs);
  says: each signature is recovered with ECDSA
  lines:
  - 473
  - 474
  for:
  - evidence-1
  - what
- id: isguard
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: require(_isGuardian(signerAddr), "invalid signature");
  says: the recovered address must be a stored guardian
  lines:
  - 473
  - 474
  for:
  - evidence-1
  - justification
  - what
- id: pausedreq
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: require(!paused, "deposits are paused");
  says: the deposit function requires the paused flag to be false
  line: 431
  for:
  - what
- id: quorumreq
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: sortedGuardianSignatures.length >= quorum
  says: the deposit function compares the signature count with the quorum
  line: 432
  for:
  - what
- id: addg
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: function addGuardian(
  says: a function that adds a guardian
  line: 264
  for:
  - evidence-2
  - justification
- id: addgs
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: function addGuardians(
  says: a function that adds a set of guardians
  line: 275
  for:
  - evidence-2
- id: remg
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: function removeGuardian(
  says: a function that removes a guardian
  line: 295
  for:
  - evidence-2
  - justification
- id: modifier
  source: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  file: contracts/0.8.9/DepositSecurityModule.sol
  has: require(msg.sender == owner, "not an owner");
  says: the owner modifier compares the caller with the stored owner
  lines:
  - 108
  - 110
  for:
  - evidence-2
  - justification
- id: owner
  call: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  fn: getOwner()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: the stored owner address
  for:
  - notes
- id: guardians
  call: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  fn: getGuardians()(address[])
  is:
  - '0x5fd0ddbc3351d009eb3f88de7cd081a614c519f1'
  - '0x7912fa976bcde9c2cf728e213e892ad7588e6aaf'
  - '0x14d5d5b71e048d2d75a39ffc5b407e3a3ab6f314'
  - '0xf82d88217c249297c6037ba77ce34b3d8a90ab43'
  - '0xa56b128ea2ea237052b0fa2a96a387c0e43157d8'
  - '0xd4ef84b638b334699bcf5af4b0410b8ccd71943f'
  says: the six stored guardian addresses
  for:
  - what
- id: quorum
  call: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  fn: getGuardianQuorum()(uint256)
  is: 4
  says: the quorum reads 4
  for:
  - what
- id: paused
  call: '0x710b3303fb508a84f10793c1106e32be873c24cd'
  fn: isPaused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - what
- id: g1code
  code: '0x5fd0ddbc3351d009eb3f88de7cd081a614c519f1'
  is: empty
  says: guardian 1 holds no code
  for:
  - what
- id: g1nonce
  nonce: '0x5fd0ddbc3351d009eb3f88de7cd081a614c519f1'
  min: 1
  says: guardian 1 has sent a transaction
  for:
  - what
- id: g2code
  code: '0x7912fa976bcde9c2cf728e213e892ad7588e6aaf'
  is: empty
  says: guardian 2 holds no code
  for:
  - what
- id: g2nonce
  nonce: '0x7912fa976bcde9c2cf728e213e892ad7588e6aaf'
  min: 1
  says: guardian 2 has sent a transaction
  for:
  - what
- id: g3code
  code: '0x14d5d5b71e048d2d75a39ffc5b407e3a3ab6f314'
  is: empty
  says: guardian 3 holds no code
  for:
  - what
- id: g3nonce
  nonce: '0x14d5d5b71e048d2d75a39ffc5b407e3a3ab6f314'
  min: 1
  says: guardian 3 has sent a transaction
  for:
  - what
- id: g4code
  code: '0xf82d88217c249297c6037ba77ce34b3d8a90ab43'
  is: empty
  says: guardian 4 holds no code
  for:
  - what
- id: g4nonce
  nonce: '0xf82d88217c249297c6037ba77ce34b3d8a90ab43'
  min: 1
  says: guardian 4 has sent a transaction
  for:
  - what
- id: g5code
  code: '0xa56b128ea2ea237052b0fa2a96a387c0e43157d8'
  is: empty
  says: guardian 5 holds no code
  for:
  - what
- id: g5nonce
  nonce: '0xa56b128ea2ea237052b0fa2a96a387c0e43157d8'
  min: 1
  says: guardian 5 has sent a transaction
  for:
  - what
- id: g6code
  code: '0xd4ef84b638b334699bcf5af4b0410b8ccd71943f'
  is: empty
  says: guardian 6 holds no code
  for:
  - what
- id: g6nonce
  nonce: '0xd4ef84b638b334699bcf5af4b0410b8ccd71943f'
  min: 1
  says: guardian 6 has sent a transaction
  for:
  - what
- id: locator
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: depositSecurityModule()(address)
  is: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  says: the contract at 0xC1d0b3DE returns 0x39BB5d49 for its deposit security module, a different address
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
- who: Re128AU710b3303, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4/in-use: the locator reports another module as current, so this address looks retired;
    the card should be a removal (not in use) or say plainly it did not read whether this module can still deposit;
    action: empty'
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL (candidate): Each recovered signer must be a stored guardian address; the
    guardian setters carry an owner guard.; two refuters disagreed (the locator names another deposit module; action
    empty); the reader keeps it a candidate: the card states in Questions the Lido-side gate that was not shown,
    and a retired module is still filed (no removal without a read that closes the path).'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 421,431,432,473-474 and onlyOwner setters; six guardians read with no code and nonce>=1, paused false, quorum 4, locator returns another module."
  claims: "a3435a16784b85d523c96f89baecfbd0943b682892b2a2644f8cdf5609f5650b"
related: []
---

## What happens

A deposit call carries guardian signatures; each is recovered with ECDSA and must match a stored guardian. The six guardians read have no code and have sent transactions. The paused flag reads false; quorum reads 4. The contract at 0xC1d0b3DE returns 0x39BB5d49 as its deposit security module.

## Evidence

- [The signature check](https://etherscan.io/address/0x710b3303fb508a84f10793c1106e32be873c24cd#code) recovers each signature and requires a stored guardian.
- [The guardian setters](https://etherscan.io/address/0x710b3303fb508a84f10793c1106e32be873c24cd#code) carry the owner check.

## Reviewer notes

### Mechanism

recover and isguard: each signature's recovered address must be a stored guardian. addg, addgs, remg and modifier: the guardian setters carry the owner check; owner reads the stored owner. guardians, g1code to g6nonce: the six stored guardians hold no code and have sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: paused and pausedreq: the paused flag reads false and the deposit function requires it false.
- Ruled out: quorum and quorumreq: the quorum reads 4 and the deposit function compares the signature count with it.
- Ruled out: locator: the contract at 0xC1d0b3DE returns a different address for its deposit security module.

### Questions

- How the owner address reaches the guardian setters is not read here.
- The deposit root, block hash and keys-op index the deposit function compares are supplied by the caller or read from other contracts and are not read here.
- Whether the contract at 0xC1d0b3DE refuses calls from this module is not read here.
- Nothing in the checks shows who can act on the card.
- A call to the address 0xC1d0b3DE returns as its lido, for two deposit functions from this address and from 0x39BB5d49, reverts with the same text, NON_EMPTY_DATA, so a refusal of this module is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
