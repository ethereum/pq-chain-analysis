---
id: retrorollers-c747e855-rotate-signer-before-migrating
format: 2
title: Score signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Only a stored key is recovered, and it is unset now; an operator or owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  name: RetroRollers
  code: verified
  code_url: https://etherscan.io/address/0xc747e855fa8d46a38752aaac119f4ffd19b1354e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the score signer with setScoreSignerAddress before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  file: contracts/RetroRollers.sol
  line: 35
  has: contract RetroRollers is
  says: the contract is named RetroRollers
  for:
  - name
- id: ecdsa
  source: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  file: contracts/Scorekeeper.sol
  lines:
  - 92
  - 94
  has: if(signer != scoreSigner) revert InvalidSignature();
  says: the recovered address must equal the stored scoreSigner
  for:
  - evidence-1
  - justification
  - what
- id: signer0
  call: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  fn: scoreSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the score signer is zero
  for:
  - justification
  - what
- id: zero
  source: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  file: contracts/Scorekeeper.sol
  line: 96
  has: if(signer == address(0)) revert ECDSAInvalidSignature();
  says: a zero recovered address is refused
  for:
  - what
- id: setter
  source: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  file: contracts/RetroRollers.sol
  lines:
  - 294
  - 295
  has: function setScoreSignerAddress(address _scoreSigner) external onlyOperator {
  says: setScoreSignerAddress replaces the signer and is onlyOperator
  for:
  - action
  - justification
  - what
- id: guard
  source: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  file: contracts/RetroRollers.sol
  lines:
  - 85
  - 87
  has: if(!(hasRole(OPERATOR_ROLE, msg.sender)||owner()==msg.sender)) revert CallerIsNotOperator();
  says: onlyOperator admits an operator role holder or the owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xc747e855fa8d46a38752aaac119f4ffd19b1354e'
  fn: owner()(address)
  is: '0x053Dd6e48a503275B9e6C16C272EE96BBd5AeE6D'
  says: the owner is this address
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc747e855, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: recordHighScore needs an ecrecover result equal to the stored score signer,
    which is unset (zero) at the block so the path is dormant; an operator or the owner can set one; refuter agreed,
    no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Scorekeeper.sol:92-96 compares ecrecover to scoreSigner, which reads zero (dormant); setScoreSignerAddress is onlyOperator (owner or operator role), RetroRollers.sol:294,85-87."
  claims: "4db5fba1d028cc05078c4ad199a15a787d89fff7ff62077251227bfc80acfa92"
related: []
---

## What happens

recordHighScore accepts a score only when ecrecover returns the stored score signer. The score signer is unset (zero) now, so the path is dormant. An operator or the owner can set a new one; a signer whose account takes real code stops being recovered.

## Evidence

- [recordHighScore](https://etherscan.io/address/0xc747e855fa8d46a38752aaac119f4ffd19b1354e#code) recovers with ecrecover and compares to the stored scoreSigner.

## Reviewer notes

### Mechanism

ecdsa: the signature is recovered by ecrecover and compared with scoreSigner. signer0: scoreSigner reads zero. setter and guard: setScoreSignerAddress is limited to an operator or the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: ecdsa shows ecrecover compared with the stored signer, with no other branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
