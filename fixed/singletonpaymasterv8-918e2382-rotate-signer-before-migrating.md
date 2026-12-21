---
id: singletonpaymasterv8-918e2382-rotate-signer-before-migrating
format: 2
title: A paymaster's signer must be replaced before that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until signer 0xc268...a1c2 moves to real code; that same admin account can install another
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  name: SingletonPaymasterV8
  code: verified
  code_url: https://etherscan.io/address/0x918e23828ef1ef5ce7a44d8def74f262e8dda79e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Install a new signer with addSigner and removeSigner before 0xc268...a1c2 moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  file: src/SingletonPaymasterV7.sol
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: the paymaster signature is recovered with ECDSA and looked up in the signer map
  lines:
  - 170
  - 172
  for:
  - evidence-1
  - what
- id: setter
  source: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  file: src/base/MultiSigner.sol
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager removes and adds signers
  lines:
  - 43
  - 50
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  fn: signers(address)(bool)
  args:
  - '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  is: true
  says: 0xc268...a1c2 is an approved signer
  for:
  - justification
  - what
- id: deposit
  call: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  fn: getDeposit()(uint256)
  is: '35080413423995628'
  says: the EntryPoint deposit is 0.0351 ETH
  for:
  - whose
- id: wdsrc
  source: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  file: src/base/BasePaymaster.sol
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyRole(DEFAULT_ADMIN_ROLE)
    {
  says: the admin withdraws the deposit without a signature
  line: 35
  for:
  - whose
- id: signernonce
  nonce: '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  is: 3
  says: the signer is a live account
  for:
  - justification
  - what
- id: admin
  call: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  is: true
  says: the signer also holds the admin role
  for:
  - action
  - justification
- id: setowner
  call: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  fn: addSigner(address)()
  args:
  - '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  from: '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  is: ''
  says: the admin can call the setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setother
  call: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  fn: addSigner(address)()
  args:
  - '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  call: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  fn: withdrawTo(address,uint256)()
  args:
  - '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  - '35080413423995628'
  from: '0xc268b355025b81aaffc7b077473c2267f3c7a1c2'
  is: ''
  says: the admin withdraws the deposit without a signature
  for:
  - whose
- id: addsigner
  source: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  file: src/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: addSigner is called directly behind onlyAdminOrManager and recovers no signature
  for:
  - notes
- id: guard
  source: '0x918e23828ef1ef5ce7a44d8def74f262e8dda79e'
  file: src/base/ManagerAccessControl.sol
  line: 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender)) {
  says: onlyAdminOrManager checks only that msg.sender holds the admin or manager role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-918e2382, the row's refuter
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
    user operations only when their paymaster signature recovers to an approved signer, today 0xc268...a1c2. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working). Install a new
    signer with addSigner and removeSigner before 0xc268...a1c2 moves its account to real code. INFORMATIONAL PQ-17
    (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer 0xc268...a1c2 also holds the admin role and has sent transactions (admin, signernonce), so it calls addSigner and removeSigner directly behind onlyAdminOrManager, a plain msg.sender role check (addsigner, setter, guard, setowner), and installs a new signer without any signature being recovered."
related: []
---

## What happens

This ERC-4337 paymaster sponsors user operations only when their paymaster signature recovers to an approved signer, today 0xc268...a1c2. If that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working).

## Evidence

- [The code](https://etherscan.io/address/0x918e23828ef1ef5ce7a44d8def74f262e8dda79e#code) checks the ECDSA-recovered address against its signer map; admin- or manager-only addSigner and removeSigner edit it.

## Reviewer notes

### Mechanism

Pimlico SingletonPaymasterV8. _validateVerifyingMode and _validateERC20Mode (lines 170-172, 199-201) recover the paymaster signature with ECDSA and accept it only if signers[recovered] is true. addSigner and removeSigner (MultiSigner lines 43-50) need the admin or manager role. 0xc268...a1c2 is an approved signer and holds both the admin and manager roles (no code, nonce 3), so it can rotate by a direct call even after its account takes real code. The 0.035 ETH EntryPoint deposit is the operator's: admin-only withdrawTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: the paymaster uses ECDSA.recover only (lines 170, 199).

### Questions

- Which addresses are approved signers at block 26,438,999 (SignerAdded / SignerRemoved logs of 0x918e23828ef1ef5ce7a44d8def74f262e8dda79e)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigner and removeSigner replace the key by a direct caller-checked call.
