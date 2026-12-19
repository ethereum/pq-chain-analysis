---
id: claimaitnft-c02ad364-rotate-signer-before-migrating
format: 2
title: Claim admin key must change before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The claim trusts an admin key that stops counting if its account takes real code; setAdmin changes
  the flag.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  name: ClaimAITNFT
  code: verified
  code_url: https://etherscan.io/address/0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x222d81f2c66574509abcf40a16abd53b1937ebb5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Appoint a new admin with setAdmin and switch the old one off before that account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  file: ClaimAITNFT.sol
  line: 766
  has: contract ClaimAITNFT is Ownable
  says: the contract is named ClaimAITNFT
  for:
  - name
- id: claimfn
  source: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  file: ClaimAITNFT.sol
  line: 812
  has: function claim(bytes calldata signature) external
  says: the claim function takes a signature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  file: ClaimAITNFT.sol
  line: 817
  has: require(admin[ECDSA.recover(ethSignedMessageHash, signature)]
  says: the recovered address must be flagged in the admin mapping
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  file: ClaimAITNFT.sol
  line: 577
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - what
- id: enabledsrc
  source: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  file: ClaimAITNFT.sol
  line: 813
  has: require(claimEnabled
  says: the claim function first requires claimEnabled
  for:
  - what
- id: enabled
  call: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  fn: claimEnabled()(bool)
  is: false
  says: claimEnabled reads false at the block
  for:
  - what
- id: setter
  source: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  file: ClaimAITNFT.sol
  lines:
  - 799
  - 800
  has: function setAdmin(address _admin, bool _status) external onlyOwner()
  says: setAdmin writes the admin flag behind onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x222d81f2c66574509abcf40a16abd53b1937ebb5'
  is: delegation
  says: the owner account holds an EIP-7702 delegation
  for:
  - notes
- id: grant
  logs: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  topic: '0xb2af021da0b83f71009939aa00ceeee22377a547c3ee31497a73122ea42e3864'
  from: 18714157
  to: 18714157
  has: bc7dee8d50785356809468ec75eb7d1d0928d898
  says: a setAdmin log in block 18714157 carries this address
  for:
  - what
- id: isadmin
  call: '0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5'
  fn: admin(address)(bool)
  args:
  - '0xbc7dee8d50785356809468ec75eb7d1d0928d898'
  is: true
  says: the admin mapping holds that address at the block
  for:
  - what
- id: nocode
  code: '0xbc7dee8d50785356809468ec75eb7d1d0928d898'
  is: empty
  says: that address has no code
  for:
  - what
- id: nonce0
  nonce: '0xbc7dee8d50785356809468ec75eb7d1d0928d898'
  is: 0
  says: that address's nonce reads 0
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
- who: r-0xc02ad364, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The claim trusts an admin key that stops counting if its account takes real
    code; setAdmin changes the flag. (candidate); the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (ClaimAITNFT.sol:812-817) requires admin[ECDSA.recover(...)]; logs, isadmin, nocode, nonce0, claimEnabled false and setAdmin onlyOwner are all read by checks."
  claims: "91e1569222d8a5778f7cd64b9aecc750c7e6446647b63fc4c0baa7d4aff35e97"
related: []
---

## What happens

The claim function recovers the signer of a signature with ECDSA and requires the admin mapping to hold that address. The admin read from the SetAdmin logs in block 18714157 has no code and its nonce reads 0. claimEnabled reads false. An admin whose account takes real code would stop counting.

## Evidence

- [claim](https://etherscan.io/address/0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5#code) requires the admin mapping to hold the address recovered from the signature.
- [setAdmin](https://etherscan.io/address/0xc02ad3645f62fb54fb4823ecdea7c25fd31ffaa5#code) changes an address's admin flag and carries the onlyOwner guard.

## Reviewer notes

### Mechanism

ecdsa: the claim function requires admin[recovered address]; rec: the recovery ends in ecrecover; setter: setAdmin writes the mapping behind onlyOwner; enabledsrc and enabled: the claim function first requires claimEnabled, which reads false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: grant, isadmin, nocode, nonce0: the admin read from the SetAdmin logs in block 18714157, its flag, its code and its nonce at the block.

### Questions

- The owner read at the block holds an EIP-7702 delegation (check ownercode); whether it can call setAdmin is not settled here.
- Only block 18714157 is read for SetAdmin logs, so admins set in other blocks are unread.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
