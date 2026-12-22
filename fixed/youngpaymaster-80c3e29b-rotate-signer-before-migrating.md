---
id: youngpaymaster-80c3e29b-rotate-signer-before-migrating
format: 2
title: A paymaster's signer must be replaced before that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until signer 0xb897...e515 moves to real code; the live owner can install another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  name: YoungPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x80c3e29b80098314c49558cd85a9e898fd016f0b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x763fa2536d1bcd4153e40b7c8f07429e96306e84'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Install a new signer with addSigners (then removeSigners for the old key) before 0xb897...e515 moves its
  account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  file: src/paymaster/Paymaster.sol
  has: address recoveredSigner = ECDSA.recover(
  says: the paymaster signature is recovered with ECDSA and looked up in the allowed-signer list
  lines:
  - 416
  - 421
  for:
  - evidence-1
  - what
- id: setter
  source: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  file: src/paymaster/BasePaymaster.sol
  has: function addSigners(address[] memory signers) external onlyOwner {
  says: the owner adds signers (removeSigners drops them)
  lines:
  - 82
  - 88
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  fn: isAllowedSigner(address)(bool)
  args:
  - '0xb897609fa27f5506dc09b174ae52f115500ae515'
  is: true
  says: 0xb897...e515 is an allowed signer
  for:
  - justification
  - what
- id: signernonce
  nonce: '0xb897609fa27f5506dc09b174ae52f115500ae515'
  is: 193
  says: the signer is a live account
  for:
  - justification
  - what
- id: owner
  call: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  fn: owner()(address)
  is: '0x763fa2536d1bcd4153e40b7c8f07429e96306e84'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x763fa2536d1bcd4153e40b7c8f07429e96306e84'
  is: 9
  says: the owner is a live account
  for:
  - action
  - justification
- id: setowner
  call: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  fn: addSigners(address[])()
  args:
  - - '0xb897609fa27f5506dc09b174ae52f115500ae515'
  from: '0x763fa2536d1bcd4153e40b7c8f07429e96306e84'
  is: ''
  says: the owner can call the setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  fn: addSigners(address[])()
  args:
  - - '0xb897609fa27f5506dc09b174ae52f115500ae515'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit
  call: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  fn: getDeposit()(uint256)
  is: '757927336032086115'
  says: the EntryPoint deposit is 0.76 ETH
  for:
  - whose
- id: withdraw
  call: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  fn: withdrawFromEntryPoint(address,uint256)()
  args:
  - '0x763fa2536d1bcd4153e40b7c8f07429e96306e84'
  - '757927336032086115'
  from: '0x763fa2536d1bcd4153e40b7c8f07429e96306e84'
  is: ''
  says: the owner withdraws the deposit without a signature
  for:
  - whose
- id: guard
  source: '0x80c3e29b80098314c49558cd85a9e898fd016f0b'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 63
  - 64
  has: if (owner() != _msgSender()) {
  says: onlyOwner checks only that the caller is the owner and recovers no signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80c3e29b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A paymaster''s signer must be replaced before that key takes real code. This ERC-4337 paymaster sponsors
    user operations only when their paymaster signature recovers to an approved signer, today 0xb897...e515. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working). Install a new
    signer with addSigners (then removeSigners for the old key) before 0xb897...e515 moves its INFORMATIONAL PQ-17
    (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner 0x763f...6e84, a live account (owner, ownernonce), calls addSigners and removeSigners directly behind onlyOwner, a plain caller check (setter, guard, setowner, setother), and installs a new signer without any signature being recovered."
related: []
---

## What happens

This ERC-4337 paymaster sponsors user operations only when their paymaster signature recovers to an approved signer, today 0xb897...e515. If that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working).

## Evidence

- [The code](https://etherscan.io/address/0x80c3e29b80098314c49558cd85a9e898fd016f0b#code) recovers the signature with ECDSA and checks isAllowedSigner; owner-only addSigners and removeSigners edit the list.

## Reviewer notes

### Mechanism

YoungPaymaster. _verifySigner (lines 409-422) recovers the 65-byte paymaster signature with ECDSA and returns isAllowedSigner[recovered]; both the ETH and ERC-20 modes use it (lines 237, 277). addSigners and removeSigners (BasePaymaster lines 82-104) are owner-only. 0xb897...e515 is allowed (nonce 193, no code); the owner 0x763f...6e84 has nonce 9. The 0.76 ETH EntryPoint deposit is the operator's: withdrawFromEntryPoint is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: _verifySigner uses ECDSA.recover only (lines 409-422).
- Ruled out: Other allowed signers: the list is a mapping, so other approved keys need event logs; each would need the same rotation.

### Questions

- Which addresses are allowed signers at block 26,438,999 (SignerAdded / SignerRemoved logs of 0x80c3e29b80098314c49558cd85a9e898fd016f0b)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigners and removeSigners replace the key by a direct caller-checked call.
