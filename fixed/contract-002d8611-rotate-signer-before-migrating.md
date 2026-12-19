---
id: contract-002d8611-rotate-signer-before-migrating
format: 2
title: Account guardians must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a guardian's account takes real code; the active signer can replace guardians first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4'
  code: verified
  code_url: https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code
  copies: 65
  family: ccb91722ad9a5d4a48d1e43198851954
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a guardian with removeGuardian and addGuardian from the active signer before that guardian's account
  takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4'
  is: delegation
  target: '0xc915be4674907da70301b93544edfc8b581f32c2'
  says: the address is a user account delegated by EIP-7702 to the AccountXCareModular code
  for:
  - what
  - whose
- id: ecdsa
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  line: 88
  has: address recovered = hash.recover(signature);
  says: the signature of an operation is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signerok
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  line: 94
  has: if (recovered == activeSigner) {
  says: the active signer's signature is accepted
  for:
  - evidence-1
  - what
- id: accept
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  line: 98
  has: if (guardians[recovered]) {
  says: any guardian's signature is also accepted
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  lines:
  - 121
  - 123
  has: require(guardians[recovered], 'guardian signature not valid');
  says: recover takes one guardian's ECDSA signature
  for:
  - evidence-1
  - what
- id: recoverset
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  line: 126
  has: activeSigner = newSigner;
  says: recover then installs the new active signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  lines:
  - 72
  - 74
  has: require(msg.sender == activeSigner, 'not signer');
  says: addGuardian is called directly by the active signer
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0xc915be4674907da70301b93544edfc8b581f32c2'
  file: src/contracts/accounts/AccountXCareModular.sol
  lines:
  - 78
  - 80
  has: guardians[guardian] = false;
  says: removeGuardian, gated the same way, removes a guardian
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4'
  fn: activeSigner()(address)
  is: '0x9cab6287b969a7167f42c9ff4a81717565212795'
  says: the active signer at the block, which can replace guardians
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0x9cab6287b969a7167f42c9ff4a81717565212795'
  is: empty
  says: the active signer is a key with no code
  for:
  - notes
- id: g1
  call: '0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4'
  fn: guardians(address)(bool)
  args:
  - '0xefebac00e4a1f07e430a069542209881b1d443ba'
  is: true
  says: the first guardian is set
  for:
  - evidence-2
  - what
- id: g2
  call: '0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4'
  fn: guardians(address)(bool)
  args:
  - '0x4f070631a2c43787e1ccb8174148771fb42e3de5'
  is: true
  says: the second guardian is set
  for:
  - evidence-2
  - what
- id: g2code
  code: '0x4f070631a2c43787e1ccb8174148771fb42e3de5'
  is: delegation
  target: '0x9ae4367be2f8b4077c4e9fa59e324338188b1de3'
  says: the second guardian holds an EIP-7702 delegation, which still signs under the change
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4'
  is: 0
  says: the account holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-002d8611, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to guardian-account logic: it accepts operations signed with
    ECDSA by its active signer or either of its two stored guardians, and one guardian alone can name a new active
    signer; no ERC-1271 path (ECDSA.recover with all gas). A guardian that takes real code stops counting, and the
    active signer can replace guardians with removeGuardian and addGuardian first: a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL, impact liveness. It holds no ETH. The refuter agreed, and checked that no
    guardian path acts by a direct call. 65 accounts run this logic, each with its own signer and guardians; the
    dossier names none, so no rows were added. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (AccountXCareModular.sol:84-103) and recover (105-128) accept stored guardians by ECDSA only; add/removeGuardian (72-82) let the live signer rotate; node checks pass"
  claims: "9870bd521938f3316468f8fbc449cb7a7e19acf51a98e3e56221f7fefa1e15b2"
related: []
---

## What happens

This EIP-7702 account accepts operations signed by its active signer or either of its two guardians; one guardian's signature alone can also name a new active signer. A guardian whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [The account code](https://etherscan.io/address/0xc915be4674907da70301b93544edfc8b581f32c2#code) recovers with ECDSA and accepts the active signer or a guardian; one guardian's signature can replace the signer.
- [This account](https://etherscan.io/address/0x002d86112ceb467eaa7e2ec9dbec2c55feb419a4) has two guardians set, and its active signer can remove or add guardians.

## Reviewer notes

### Mechanism

The address is an EIP-7702 account delegated to AccountXCareModular. Operations through the ERC-4337 entry point and ERC-1271 isValidSignature both go to _checkSignature (lines 84-103): it recovers the signer with ECDSA and accepts the stored activeSigner or any address marked in guardians. recover (lines 105-128) recovers a personal-sign message 'Recover:' plus the new signer and, if the recovered address is a guardian, stores it as activeSigner. addGuardian and removeGuardian (lines 72-82) require msg.sender == activeSigner. At block 26,438,999 activeSigner is 0x9cab...2795 (no code, nonce 0, presumed live) and both 0xefeb...43ba (no code) and 0x4f07...3de5 (an EIP-7702 delegation, which still recovers) are guardians. A guardian that takes real code loses both signing and recovery, and has no direct call here: callExternal admits only the entry point, the active signer and the account itself (lines 229-234).

### Checks

- Header facts: this address alone, at block 26,438,999; 65 addresses run this code.
- Ruled out: an ERC-1271 path for a guardian or signer with code: _checkSignature and recover use ECDSA only (lines 88, 121).
- Ruled out: a separate notice for the active signer: if its account takes real code it loses signed operations but still acts by direct call (callExternal, setActiveSigner, addGuardian, removeGuardian), which is the signed-shortcut case, not a lock.
- Ruled out: the account's own key: with an active signer set, _checkSignature no longer accepts it, but the account still calls execute directly as itself (msg.sender == address(this)).
- Ruled out: an uninitialized account: initialize reverts with 'Already initialized' and activeSigner is set at the block.
- Ruled out: 64 other addresses delegate to the same code (the study's family); each has its own signer and guardians and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
