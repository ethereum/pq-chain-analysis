---
id: guardianmodule-628b183f-rotate-signer-before-migrating
format: 2
title: Puffer's guardian must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the guardian's account takes real code, and the DAO multisig can replace the
  guardian first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  name: GuardianModule
  project: puffer-finance
  code: verified
  code_url: https://etherscan.io/address/0x628b183f248a142a598aa2dcccd6f7e480a7ccf2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 283
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new guardian and remove the old one before the guardian's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 452
  has: ECDSA.tryRecover(signedMessageHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  lines:
  - 453
  - 456
  has: if (currentSigner == signers[i]) {
  says: a signature counts only when the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 460
  has: 'return validSignatures < _threshold ? false : true;'
  says: the counted signatures must reach the threshold
  for:
  - evidence-1
  - what
- id: eoa-list
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 218
  has: return _validateSignatures(_guardians.values(), eoaSignatures, signedMessageHash);
  says: guardian messages are checked against the stored guardian set
  for:
  - what
- id: add
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 255
  has: function addGuardian(address newGuardian) external restricted {
  says: addGuardian adds a guardian, restricted by the access manager
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 264
  has: function removeGuardian(address guardian) external restricted {
  says: removeGuardian removes a guardian, restricted by the access manager
  for:
  - action
  - evidence-2
- id: split
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 117
  has: payable(_guardians.at(i)).sendValue(amountPerGuardian);
  says: the ETH the contract holds is split among the guardians
  for:
  - whose
- id: team
  source: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  file: src/GuardianModule.sol
  line: 18
  has: '@author Puffer Finance'
  says: the verified source names Puffer Finance as its author
  for:
  - project
- id: guardians
  call: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  fn: getGuardians()(address[])
  is:
  - '0x65d2dd7a66a2733a36559fe900a236280a05fbd6'
  says: one guardian is stored
  for:
  - what
- id: threshold
  call: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  fn: getThreshold()(uint256)
  is: 1
  says: one signature is enough
  for:
  - evidence-1
  - what
- id: guardian-code
  code: '0x65d2dd7a66a2733a36559fe900a236280a05fbd6'
  is: empty
  says: the guardian's account has no code at the block
  for:
  - what
- id: guardian-nonce
  nonce: '0x65d2dd7a66a2733a36559fe900a236280a05fbd6'
  min: 22504
  says: the guardian's key has sent transactions
  for:
  - notes
- id: authority
  call: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  fn: authority()(address)
  is: '0x8c1686069474410e6243425f4a10177a94ebee11'
  says: the access manager that decides who may call restricted functions
  for:
  - evidence-2
- id: role-add
  call: '0x8c1686069474410e6243425f4a10177a94ebee11'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  - '0xa526d83b'
  is: 77
  says: addGuardian needs role 77
  for:
  - action
  - evidence-2
  - justification
- id: role-remove
  call: '0x8c1686069474410e6243425f4a10177a94ebee11'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  - '0x71404156'
  is: 77
  says: removeGuardian needs role 77
  for:
  - action
  - evidence-2
- id: safe-role
  call: '0x8c1686069474410e6243425f4a10177a94ebee11'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 77
  - '0xc0896ab1a8cae8c2c1d27d011eb955cca955580d'
  is:
  - true
  - 0
  says: the Safe holds role 77 with no execution delay
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0xc0896ab1a8cae8c2c1d27d011eb955cca955580d'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0xc0896ab1a8cae8c2c1d27d011eb955cca955580d'
  fn: getOwners()(address[])
  is:
  - '0x610d9cd415dbc57afc9db0a6bf8dd6b17905b456'
  - '0x6e7646a64324722c971f6a7c5807b65fb6cb7f59'
  - '0x1bfaec64abfddcc8c5da134880d1e71f3e03689e'
  - '0xd70aa9d7280e6fee89b86f53c0b2a363478d5e94'
  - '0x8f97bf67182122d2f1745216a81724143db97e43'
  - '0x206846de1f372a9a603e672ba97a5238cc89aeaa'
  says: the Safe has six owners
  for:
  - notes
- id: protocol
  call: '0xf7b6b32492c2e13799d921e84202450131bd238b'
  fn: GUARDIAN_MODULE()(address)
  is: '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  says: PufferProtocol uses this module
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x628b183f248a142a598aa2dcccd6f7e480a7ccf2'
  is: 157076417567088184
  says: the module holds about 0.157 ETH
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
- who: r-628b183f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Puffer GuardianModule counts only its one stored guardian''s ECDSA signature; the role-77 Safe
    can replace it: INFORMATIONAL under PQ-17. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignatures (GuardianModule.sol:442-461) counts only ECDSA.tryRecover matches of the one stored code-less guardian (threshold 1); add/removeGuardian are role 77, held by a 3-of-6 Safe with no delay"
  claims: "8fe9efffd30f3b342ce9f372a212c2822df8a9533e92da2845c55ae73ea5b1dc"
related: []
---

## What happens

Puffer's protocol asks this module to approve guardian messages; it counts a signature when ECDSA recovers the one stored guardian, and the threshold is one. If that guardian's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [The signature check](https://etherscan.io/address/0x628b183f248a142a598aa2dcccd6f7e480a7ccf2#code) counts a signature only when ECDSA recovers the stored guardian, and needs the threshold, which is 1.
- [addGuardian and removeGuardian](https://etherscan.io/address/0x628b183f248a142a598aa2dcccd6f7e480a7ccf2#code) need a role that a 3-of-6 Safe holds without delay in Puffer's access manager.

## Reviewer notes

### Mechanism

validateBatchWithdrawals, validateSkipProvisioning and validateTotalNumberOfValidators (lines 125-208) rebuild the message hash and call validateGuardiansEOASignatures, which passes the stored guardian set to _validateSignatures (line 218). _validateSignatures (lines 442-461) runs ECDSA.tryRecover on each signature, counts it when the recovered address equals the guardian at the same index, and reverts the caller's check below _threshold. At the block there is one guardian, 0x65d2dd7a, with no code and 22,504 transactions, and the threshold is 1. validateProvisionNode checks enclave keys the same way; a guardian replaces its own enclave key with rotateGuardianKey (lines 302-333). addGuardian, removeGuardian and setThreshold are restricted through the AccessManager 0x8c168606 (authority()); all three map to role 77, held by the Safe 0xc0896ab1 (3 of 6 owners) with no execution delay. Both addGuardian and removeGuardian first call splitGuardianFunds (lines 109-120), which sends the contract's ETH to each guardian with all gas; a guardian whose new code refuses ETH would make both revert while the contract holds ETH, which is one more reason to replace the guardian before it moves. PufferProtocol 0xf7b6b324 names this module in GUARDIAN_MODULE().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a guardian with code: _validateSignatures has only ECDSA.tryRecover (lines 442-461).
- Ruled out: an unused module: PufferProtocol's GUARDIAN_MODULE() returns this address at the block.
- Ruled out: a key that is unset or already a contract: the guardian 0x65d2dd7a has no code and 22,504 transactions at the block.
- Ruled out: a fixed gas amount: the OpenZeppelin ECDSA library calls the precompile with all remaining gas, so the higher price breaks nothing by itself.
- Ruled out: a setter nobody can call: role 77 for addGuardian and removeGuardian is held by a 3-of-6 Safe 1.3.0 with no execution delay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
