---
id: passregistry-8b2aff81-rotate-signer-before-migrating
format: 2
title: Signed invitation codes stop working if an inviter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for signed codes if an inviter's account takes real code; the admin can grant a new key
  the role first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  name: PassRegistry
  code: verified
  code_url: https://etherscan.io/address/0x746cb2d58ba408f7b3431eb8b83537b78e455ad0#code
  proxy_of: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb16c6b5acc7786e1ff60fe9306d90f44b5562f5a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Grant INVITER_ROLE to a new key with grantRole and have an account with an unnamed pass lock a name for
  quota before the inviter migrates.
evidence_level: source
checks:
- id: impl
  storage: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  says: the proxy's EIP-1967 implementation slot names PassRegistry
  for:
  - evidence-1
  - what
- id: lockpass
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  lines:
  - 120
  - 139
  has: function lockPass( bytes memory _invitationCode, string memory _name, bytes32 _classHash, uint _passId )
    external {
  says: lockPass takes an invitation code and checks it before minting
  for:
  - what
- id: verify
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 390
  has: return recoverSigner(_hashMessage, _sig);
  says: verifyInvitationCode recovers the signer from the invitation code
  for:
  - evidence-1
  - what
- id: recover
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 418
  has: return ecrecover(_hashMessage, v, r, s);
  says: recoverSigner calls ecrecover, forwarding all gas
  for:
  - evidence-1
  - what
- id: quotacheck
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 130
  has: require(userInvitesMax[codeFrom] > userInvitedNum[codeFrom], "IC");
  says: a new pass needs the recovered signer to have spare invitation quota
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 138
  has: require(hasRole(INVITER_ROLE, codeFrom), "IR");
  says: an existing pass id needs the recovered signer to hold the inviter role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 142
  has: _mint(msg.sender, _passId);
  says: the caller receives the minted pass
  for:
  - what
- id: quota-init
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 194
  has: userInvitesMax[msg.sender] = 3 * balanceOf(msg.sender);
  says: an account gets invitation quota when it first locks a name
  for:
  - action
- id: grant
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role admin can grant the inviter role to a new key
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 165
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role admin can revoke the inviter role from the old key
  for:
  - action
- id: inviter
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x639cc15674e3ab889ef8ffacb1499d6c868345f7a98e2158a7d43d23a757f8e0'
  - '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  is: true
  says: 0xf446…40f3 holds the inviter role at the block
  for:
  - evidence-3
- id: inviter-count
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x639cc15674e3ab889ef8ffacb1499d6c868345f7a98e2158a7d43d23a757f8e0'
  is: 1
  says: the inviter role has one member
  for:
  - evidence-2
- id: inviter-member
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x639cc15674e3ab889ef8ffacb1499d6c868345f7a98e2158a7d43d23a757f8e0'
  - 0
  is: '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  says: the inviter role's only member is 0xf446…40f3
  for:
  - evidence-2
- id: admin
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  is: true
  says: 0xf446…40f3 holds the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admin-count
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - evidence-3
- id: role-admin
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x639cc15674e3ab889ef8ffacb1499d6c868345f7a98e2158a7d43d23a757f8e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the inviter role is administered by the default admin role
  for:
  - action
  - evidence-3
- id: quota
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: getUserInvitedNumber(address)(uint256,uint256)
  args:
  - '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  is:
  - 0
  - 3
  says: 0xf446…40f3 has 3 unused invitations
  for:
  - evidence-2
- id: supply
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: totalSupply()(uint256)
  is: 515
  says: 515 passes exist at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  is: empty
  says: the inviter account has no code at the block
  for:
  - evidence-2
- id: zero-quota
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: getUserInvitedNumber(address)(uint256,uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is:
  - 0
  - 0
  says: the zero address has no invitation quota
  for:
  - what
- id: zero-role
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x639cc15674e3ab889ef8ffacb1499d6c868345f7a98e2158a7d43d23a757f8e0'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address holds no inviter role
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account with code vouch only from its own code in the same transaction
  for:
  - what
- id: proxyadmin
  call: '0xb16c6b5acc7786e1ff60fe9306d90f44b5562f5a'
  fn: owner()(address)
  is: '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  says: the proxy admin is owned by 0xf446…40f3
  for:
  - notes
- id: nonce
  nonce: '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  is: 78
  says: the admin account has sent transactions
  for:
  - notes
- id: pass-unnamed
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  line: 181
  has: require(passInfo[_passId].passHash == 0, "AL");
  says: a name can be locked only on a pass that has no name yet
  for:
  - action
- id: xor-branch
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  lines:
  - 379
  - 387
  has: if (_msg == ClassC && _sig.length == 32) {
  says: verifyInvitationCode has a 32-byte class-C branch
  for:
  - what
- id: xor-return
  source: '0x746cb2d58ba408f7b3431eb8b83537b78e455ad0'
  file: contracts/PassRegistry.sol
  lines:
  - 383
  - 386
  has: chunk := xor(chunk, _msg)
  says: the class-C branch XORs the code with ClassC and returns the address
  for:
  - what
- id: xor-call
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: verifyInvitationCode(bytes32,bytes)(address)
  args:
  - '0x017e667f4b8c174291d1543c466717566e206df1bfd6f30271055ddafdb18f72'
  - '0x017e667f4b8c174291d1543cb221416b0917b2d96f2b118ef3cb12ee1434cf81'
  is: '0xf446563d6737df28d0fde28c82ce4f34e98540f3'
  says: a crafted 32-byte class-C code returns 0xf446...40f3
  for:
  - what
- id: xor-lockpass
  call: '0x8b2aff81fec4e7787aeeb257b5d99626651ee43f'
  fn: lockPass(bytes,string,bytes32,uint256)()
  args:
  - '0x017e667f4b8c174291d1543cb221416b0917b2d96f2b118ef3cb12ee1434cf81'
  - zzqqxx
  - '0x017e667f4b8c174291d1543c466717566e206df1bfd6f30271055ddafdb18f72'
  - 0
  from: '0x000000000000000000000000000000000000bEEF'
  is: null
  says: lockPass with a crafted 32-byte class-C code succeeds from a fresh caller
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b2aff81, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract also accepts a 32-byte class-C code that is not a signature (verifyInvitationCode
    lines 379-387 XOR it with ClassC and return the address without ecrecover); lockPass with it succeeds at the
    block using 0xf446...40f3''s quota, so no ECDSA signer is required on that path.; what-2 and title: ''lockPass
    reverts'' and ''Invitation codes stop working'' are overbroad: a 32-byte class-C code never calls ecrecover
    and still mints a class-C pass after the inviter''s account takes real code (the card was edited after this
    answer)'
- who: reader-195, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PassRegistry''s lockPass (proxy 0x8b2aff81, implementation 0x746cb2d5) requires an invitation code:
    a signed code recovers with ecrecover to an address with invitation quota or the inviter role, and a 32-byte
    class-C code is XORed with ClassC without ecrecover. INVITER_ROLE and quota are replaceable by grantRole and
    _lockName, so the issue is rotate-signer-before-migrating (PQ-17), INFORMATIONAL liveness, unfixed third-party:
    the invitee sends lockPass and cannot make the inviter''s account vouch. Reader correction per the refuter:
    the title, justification, what and notes now speak of signed invitation codes only, and the class-C branch is
    backed by source and call checks (xor-branch, xor-return, xor-call, xor-lockpass).'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: lockPass verifies an invitation code; signed codes recover with ecrecover and need quota or INVITER_ROLE, while a 32-byte class-C code is XORed with ClassC without ecrecover and succeeds; grantRole and _lockName replace members and quota; the invitee sends lockPass and cannot make the inviter's account vouch; rotate-signer-before-migrating, unfixed third-party."
  claims: "f8f46422f6bd6fbb28e57e959bb8493594f9f9bcbc1a7634f99c69d27a4ff222"
related: []
---

## What happens

Signed codes need an ECDSA signer with quota or the inviter role. If that account takes real code, recovery returns nothing and signed codes revert (EIP-7702 still recovers); a 32-byte class-C code never calls ecrecover. The invitee sends lockPass and cannot make the signer vouch, losing the mint.

## Evidence

- [The verified source](https://etherscan.io/address/0x746cb2d58ba408f7b3431eb8b83537b78e455ad0#code) recovers the invitation signer with ecrecover and requires invitation quota or the inviter role.
- [The proxy](https://etherscan.io/address/0x8b2aff81fec4e7787aeeb257b5d99626651ee43f) has 515 passes and one inviter-role member, 0xf446…40f3, with 3 unused invitations and no code.
- [grantRole](https://etherscan.io/address/0x746cb2d58ba408f7b3431eb8b83537b78e455ad0#code) lets the role admin grant the inviter role to a new key; the same account is the only admin.

## Reviewer notes

### Mechanism

lockPass (lines 120-139) requires msg.sender not activated. For a new pass (_passId == 0) it calls verifyInvitationCode(_classHash, _invitationCode), requires userInvitesMax[codeFrom] > userInvitedNum[codeFrom] and increments it; for an existing pass id it verifies keccak256(abi.encodePacked(_passId, _classHash)) and requires hasRole(INVITER_ROLE, codeFrom). verifyInvitationCode (379-391) has a class-C branch: a 32-byte code with _msg == ClassC is XORed with ClassC and its low 160 bits returned without ecrecover (380-387); otherwise it prefixes the message and calls recoverSigner, ecrecover(_hashMessage, v, r, s) (418), with all gas. Quota is set in _lockName (194) to 3 * balanceOf(msg.sender) on a first name lock. The proxy runs this code, has 515 passes, and 0xf446563d…40f3 is the only member of INVITER_ROLE and DEFAULT_ADMIN_ROLE, with 3 unused invitations and no code. grantRole (AccessControlUpgradeable 150) is callable by DEFAULT_ADMIN_ROLE, and the ProxyAdmin is owned by the same account. Under EIP-8151 ecrecover returns address(0) for a signer with real code; getUserInvitedNumber(address(0)) is (0,0) and hasRole(INVITER_ROLE, address(0)) is false, so both signed branches revert; a crafted class-C code still succeeds at the block. The invitee sends lockPass and receives the pass; the signer's code cannot vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verifyInvitationCode and recoverSigner only call ecrecover (lines 379-419); no isValidSignature.
- Ruled out: a fixed gas amount: recoverSigner forwards all gas to ecrecover (line 418); the failure is the empty recovery.
- Ruled out: a direct path: lockPass mints to msg.sender; lockName and claimDoid act for the pass owner.
- Ruled out: the implementation: this row is the proxy in use; the implementation's own row was removed.
- Ruled out: the fixed-signer issue: INVITER_ROLE and quota are stored; grantRole/revokeRole replace members and the ProxyAdmin owner can upgrade, so rotate-signer-before-migrating fits.
- Ruled out: the amended text covering it: the invitee sends lockPass and cannot make the inviter vouch; it loses the mint (unfixed: third-party).
- Ruled out: the 32-byte class-C path: verifyInvitationCode XORs a 32-byte code with ClassC and returns the address without ecrecover (380-387); lockPass with one succeeds at the block, so the card covers the signed paths only.
- Ruled out: a PQ-15 signature rechecked later: lockPass checks and uses it in the same call.
- Ruled out: a direct call for the same act: lockAndMint is limited to DEFAULT_ADMIN_ROLE and mints one class-C pass with a locked name; quota inviters have no such call.
- Ruled out: census table (ecrecover-caller-census tail, fam-6ac1cddcb9a4): 644 recoveries, last at block 16,574,434; activity not established.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
