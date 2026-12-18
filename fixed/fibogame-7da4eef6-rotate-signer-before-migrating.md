---
id: fibogame-7da4eef6-rotate-signer-before-migrating
format: 2
title: The withdraw signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed withdraw compares the recovered address with a stored signer that changeSigner replaces.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  name: FiboGame
  code: verified
  code_url: https://etherscan.io/address/0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6#code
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
  source: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  file: contracts/FiboGame.sol
  line: 11
  has: contract FiboGame is Pausable, AccessControl
  says: the contract is named FiboGame
  for:
  - name
- id: fn
  source: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  file: contracts/FiboGame.sol
  line: 97
  has: function withdraw(
  says: withdraw is a function of the contract
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  file: contracts/FiboGame.sol
  lines:
  - 139
  - 142
  has: recover(signature) == SIGNER
  says: withdraw compares the address recovered from the signature with SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  file: contracts/FiboGame.sol
  line: 22
  has: address private SIGNER;
  says: SIGNER is a stored address
  for:
  - notes
- id: setter
  source: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  file: contracts/FiboGame.sol
  line: 61
  has: function changeSigner(address _signer) public onlyRole(DEFAULT_ADMIN_ROLE)
  says: changeSigner has an admin-role guard
  for:
  - justification
  - what
- id: setter-body
  source: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  file: contracts/FiboGame.sol
  line: 62
  has: SIGNER = _signer;
  says: changeSigner assigns SIGNER
  for:
  - notes
- id: price
  call: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  fn: TICKET_PRICE()(uint256)
  is: '100000000'
  says: the ticket price reads 100000000 and sits in the slot before the signer's
  for:
  - notes
- id: signer
  storage: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  slot: '0x4'
  is: '0x00000000000000000000000028017e59379c454b6d05ef5d0c35db12c65ccf31'
  says: the slot after the ticket price holds the stored signer
  for:
  - what
- id: dev
  call: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  fn: DEV()(address)
  is: '0xD2a6023e7346c6E8586eA89dDF556D3D17a41193'
  says: DEV sits in the next slot, which holds a different address
  for:
  - notes
- id: signer-code
  code: '0x28017e59379c454b6d05ef5d0c35db12c65ccf31'
  is: empty
  says: the stored signer address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x28017e59379c454b6d05ef5d0c35db12c65ccf31'
  is: 0
  says: the stored signer address has sent no transaction
  for:
  - what
- id: paused
  call: '0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6'
  fn: paused()(bool)
  is: false
  says: paused() reads false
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
- who: r-0x7da4eef6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed withdraw compares the recovered address with a stored signer
    that changeSigner replaces.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (FiboGame.sol:139-142) requires recover(signature)==SIGNER; slot 4 reads the codeless nonce-0 signer, changeSigner is admin-guarded (:61), paused() false, so path is live."
  claims: "e537a06b260e268ae9af095e80dc030c75497620c7e81054d68faafd3c088ef9"
related: []
---

## What happens

withdraw pays out when the recovered signature address equals the stored signer. The stored signer is an address with no code that has sent no transaction. changeSigner replaces it and carries an admin-role guard. paused() reads false.

## Evidence

- [withdraw](https://etherscan.io/address/0x7da4eef6e531c1712e957dcfe7c8ef19531ffde6#code) compares the address recovered from the signature with the stored signer.

## Reviewer notes

### Mechanism

fn and recover: withdraw recovers an address from the signature and compares it with the stored signer. decl, dev, price and signer: the stored signer is read from the slot between the ticket price and the dev address. setter: changeSigner assigns it under an admin-role guard. paused: the pause flag reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Who holds the admin role is not read here, so no action is proposed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
