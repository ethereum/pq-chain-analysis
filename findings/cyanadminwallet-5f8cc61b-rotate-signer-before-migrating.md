---
id: cyanadminwallet-5f8cc61b-rotate-signer-before-migrating
format: 2
title: Role-holder signature check needs the holder rotated before it takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the role admin can grant the role to a new account before a holder takes real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd'
  name: CyanAdminWallet
  code: verified
  code_url: https://etherscan.io/address/0x352522edeb48730eeb064980705409c4dae994ad#code
  proxy_of: '0x352522edeb48730eeb064980705409c4dae994ad'
  copies: 1
  upgradeable: 'yes'
  admin: '0x891222addfaf54ab043152e651d7908433941374'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the role's admin grant the role to a new account before a current holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 9
  has: contract CyanAdminWallet is AccessControlUpgradeable
  says: the implementation's contract declaration
  for:
  - name
- id: hdr
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 73
  has: function isValidSignature(bytes32 data, bytes calldata signature)
  says: the signature-check function's header
  for:
  - evidence-1
  - what
- id: recover-call
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 75
  has: address signer = recoverSigner(data, signature);
  says: the function recovers a signer from the signature
  for:
  - justification
  - what
- id: role-req
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 76
  has: require(hasRole(CYAN_ROLE, signer), "Forbidden");
  says: the recovered account must hold CYAN_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: magic
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 77
  has: return ERC1271_MAGIC_VALUE;
  says: the function returns the ERC-1271 magic value
  for:
  - what
- id: ecrecover
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 98
  has: address recoveredAddress = ecrecover(signedHash, v, r, s);
  says: the recovery uses ecrecover
  for:
  - justification
  - what
- id: role-decl
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: contracts/internal/CyanAdminWallet.sol
  line: 27
  has: bytes32 public constant CYAN_ROLE = keccak256("CYAN_ROLE");
  says: the role's declaration
  for:
  - what
- id: grant-hdr
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole requires the caller to hold the role's admin role
  for:
  - action
  - justification
- id: admin-decl
  source: '0x352522edeb48730eeb064980705409c4dae994ad'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 63
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: the default admin role is zero
  for:
  - action
  - justification
- id: role-id
  call: '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd'
  fn: CYAN_ROLE()(bytes32)
  is: '0x321163fcbab3bac890d4fb1f03b22c5c6bd95bc472ee55584937974a1db03356'
  says: the role id at the proxy
  for:
  - what
- id: role-admin
  call: '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x321163fcbab3bac890d4fb1f03b22c5c6bd95bc472ee55584937974a1db03356'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the role's admin role reads zero
  for:
  - action
  - justification
- id: diff-own
  call: '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd'
  data: '0x1626ba7e5fe7f977e71dba2ea1a68e21057beebb9be2ac30c6410aa38d4f3fbe41dcffd2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aca83bd06b3743ff1b787babb7e827cd67ef819fc1a802711385f4d785adb6908b4a386d46070fb4b8e337416041d586adfc773a0a65bdd3f22825665e602c71b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd':
      stateDiff:
        '0x0037269fc3b658fecf8a7bd0fa8b07fd188da914e98a20c7708f7291c8b628e4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with a throwaway key given the role in the simulation, its signature returns the magic value
  for:
  - what
- id: diff-none
  call: '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd'
  data: '0x1626ba7e5fe7f977e71dba2ea1a68e21057beebb9be2ac30c6410aa38d4f3fbe41dcffd2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aca83bd06b3743ff1b787babb7e827cd67ef819fc1a802711385f4d785adb6908b4a386d46070fb4b8e337416041d586adfc773a0a65bdd3f22825665e602c71b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Forbidden
  says: the same call without the role given reverts with Forbidden
  for:
  - what
- id: diff-other
  call: '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd'
  data: '0x1626ba7e5fe7f977e71dba2ea1a68e21057beebb9be2ac30c6410aa38d4f3fbe41dcffd200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041898cfc849f56f7334854597064c0c069293d6f176f022b33a076d72f6b881b754ee8c2da35f4b10d86c3d82aafdc31a464abd82ca7b6692eaa95e0305978a9031b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x5f8cc61bf0b0a756f6ec724d3b1e4ccdadca04dd':
      stateDiff:
        '0x0037269fc3b658fecf8a7bd0fa8b07fd188da914e98a20c7708f7291c8b628e4': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Forbidden
  says: with the role given to the throwaway key, another key's signature reverts with Forbidden
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5f8cc61b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the role admin can grant the role to a new account before a holder
    takes real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (CyanAdminWallet.sol:73-77) recovers via ecrecover (l.98) and requires hasRole(CYAN_ROLE); the override pair diff-own/diff-other and getRoleAdmin=0 back every sentence."
  claims: "e8e7834c32581f06bbba7b60380ffc8f393f664ce2ec677b763ffdb5123bf5f7"
related: []
---

## What happens

isValidSignature recovers a signature with ecrecover and returns the ERC-1271 magic value when the recovered account holds CYAN_ROLE. In a simulation a key given the role passes and another key fails.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x352522edeb48730eeb064980705409c4dae994ad#code) requires the recovered account to hold the role.

## Reviewer notes

### Mechanism

hdr, recover-call, ecrecover, role-req and magic show the path. diff-own, diff-none and diff-other tie the check to the role membership with one variable changed. grant-hdr, role-admin and admin-decl show how the role is granted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: recover-call and ecrecover show the path recovers with ecrecover.

### Questions

- Which accounts hold the role at the block is not read: the holders are not listed on chain and the RoleGranted logs of the contract's life exceed the gateway's log window.
- Which account holds the admin role that grants it, and whether it has real code, is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
