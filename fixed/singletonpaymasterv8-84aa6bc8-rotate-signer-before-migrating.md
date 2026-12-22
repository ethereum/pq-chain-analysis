---
id: singletonpaymasterv8-84aa6bc8-rotate-signer-before-migrating
format: 2
title: A paymaster's signer must be replaced before that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until signer 0x2d1d...15c7 moves to real code; an admin or manager can install another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  name: SingletonPaymasterV8
  code: verified
  code_url: https://etherscan.io/address/0x84aa6bc812da07b6b6590d63bb419e92859b6909#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the admin or a manager add a new signer and remove 0x2d1d...15c7 before that account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  file: lib/singleton-paymaster/src/SingletonPaymasterV7.sol
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: the paymaster signature is recovered with ECDSA and looked up in the signer map
  lines:
  - 170
  - 172
  for:
  - evidence-1
  - what
- id: setter
  source: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  file: lib/singleton-paymaster/src/base/MultiSigner.sol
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
  call: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  fn: signers(address)(bool)
  args:
  - '0x2d1d9abae8b5bdb5012c01364255f7e6a83e15c7'
  is: true
  says: 0x2d1d...15c7 is an approved signer
  for:
  - justification
  - what
- id: deposit
  call: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  fn: getDeposit()(uint256)
  is: '32675810276835019'
  says: the EntryPoint deposit is 0.0327 ETH
  for:
  - whose
- id: wdsrc
  source: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  file: lib/singleton-paymaster/src/base/BasePaymaster.sol
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyRole(DEFAULT_ADMIN_ROLE)
    {
  says: the admin withdraws the deposit without a signature
  line: 35
  for:
  - whose
- id: signernonce
  nonce: '0x2d1d9abae8b5bdb5012c01364255f7e6a83e15c7'
  is: 569
  says: the signer's transaction count
  for:
  - justification
  - what
- id: notadmin
  call: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2d1d9abae8b5bdb5012c01364255f7e6a83e15c7'
  is: false
  says: the signer is not the admin
  for:
  - action
  - justification
- id: notmgr
  call: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x2d1d9abae8b5bdb5012c01364255f7e6a83e15c7'
  is: false
  says: the signer is not a manager
  for:
  - action
  - justification
- id: setother
  call: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  fn: addSigner(address)()
  args:
  - '0x2d1d9abae8b5bdb5012c01364255f7e6a83e15c7'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: an address without a role is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  file: lib/singleton-paymaster/src/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: addSigner is called directly behind onlyAdminOrManager and recovers no signature
  for:
  - notes
- id: guard
  source: '0x84aa6bc812da07b6b6590d63bb419e92859b6909'
  file: lib/singleton-paymaster/src/base/ManagerAccessControl.sol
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
- who: r-84aa6bc8, the row's refuter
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
    user operations only when their paymaster signature recovers to an approved signer, today 0x2d1d...15c7. If
    that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working). Have the admin
    or a manager add a new signer and remove 0x2d1d...15c7 before that account moves to real INFORMATIONAL PQ-17
    (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the paymaster's admin or manager calls addSigner and removeSigner directly behind onlyAdminOrManager, a plain msg.sender role check (addsigner, setter, guard, setother), and installs a new signer without any signature being recovered. No check shows a live admin or manager; this rests on the presumption that an admin is unable to act only when that is shown."
related: []
---

## What happens

This ERC-4337 paymaster sponsors user operations only when their paymaster signature recovers to an approved signer, today 0x2d1d...15c7. If that account takes real code, sponsored operations fail (an EIP-7702 delegation keeps working).

## Evidence

- [The code](https://etherscan.io/address/0x84aa6bc812da07b6b6590d63bb419e92859b6909#code) checks the ECDSA-recovered address against its signer map; admin- or manager-only addSigner and removeSigner edit it.

## Reviewer notes

### Mechanism

Pimlico singleton paymaster (v0.8 EntryPoint). _validateVerifyingMode and _validateERC20Mode (lines 170-172, 199-201) recover the paymaster signature with ECDSA and accept it only if signers[recovered] is true. addSigner and removeSigner (MultiSigner lines 43-50) need the admin or manager role. 0x2d1d...15c7 is an approved signer (no code, nonce 569) and holds neither role; the role holders are set in the constructor and need event logs. The 0.0327 ETH EntryPoint deposit is the operator's: admin-only withdrawTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: the paymaster uses ECDSA.recover only (lines 170, 199).

### Questions

- Who holds DEFAULT_ADMIN_ROLE (0x00) and MANAGER_ROLE (0x241e...1b08) at block 26,438,999, and are they live (RoleGranted / RoleRevoked logs of 0x84aa6bc812da07b6b6590d63bb419e92859b6909)?
- Which addresses are approved signers at block 26,438,999 (SignerAdded / SignerRemoved logs of 0x84aa6bc812da07b6b6590d63bb419e92859b6909)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: addSigner and removeSigner replace the key by a direct caller-checked call.
