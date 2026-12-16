---
id: ptoken-70b2c1b8-rotate-signer-before-migrating
format: 2
title: Trusted signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Approvals stop matching once the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  name: PToken
  code: verified
  code_url: https://etherscan.io/address/0x70b2c1b8f364da3e721554be34b8988a0584d0c1#code
  copies: 5
  family: b87cf15b0bb790722942104fc30c4afb
  upgradeable: 'no'
  admin: '0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with setTrustedSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 2922
  has: contract PToken is
  says: the contract declaration
  for:
  - name
- id: accept
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  lines:
  - 2808
  - 2842
  has: function acceptRelayedCall(
  says: the whole function that checks the approval signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 2837
  has: recover(signature) == gsnTrustedSigner
  says: the recovered address is compared with the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 2790
  has: function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner
  says: the setter and its owner-only guard
  for:
  - action
  - justification
- id: signer
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: gsnTrustedSigner()(address)
  is: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  says: the stored trusted signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  min: 1
  says: the signer account has sent transactions
  for:
  - what
- id: owner
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: owner()(address)
  is: '0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-code
  code: '0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: supply
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: minter-const
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 2929
  has: bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");
  says: the minter role declaration
  for:
  - what
- id: mint-guard
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 2974
  has: require(hasRole(MINTER_ROLE, _msgSender()), "Caller is not a minter");
  says: minting requires the minter role
  for:
  - evidence-2
- id: count-src
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 664
  has: function getRoleMemberCount(bytes32 role)
  says: the role member count getter
  for:
  - what
- id: hub-src
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 2469
  has: function getHubAddr() public view virtual override returns (address)
  says: the hub getter
  for:
  - notes
- id: grant-guard
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 705
  has: 'require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant");'
  says: granting a role requires its admin role
  for:
  - evidence-2
- id: minter-count
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 0
  says: the minter role has 0 members at the block
  for:
  - what
- id: admin-count
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has 1 member
  for:
  - what
- id: admin-member
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  says: that member is the trusted signer account
  for:
  - what
- id: hub
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: the relay hub address stored
  for:
  - notes
- id: admin-const
  source: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  file: PToken.sol
  line: 624
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: the default admin role id is zero
  for:
  - what
- id: admin-role
  call: '0x70b2c1b8f364da3e721554be34b8988a0584d0c1'
  fn: DEFAULT_ADMIN_ROLE()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role id reads zero at the block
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
- who: r-0x70b2c1b8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Approvals stop matching once the signer''s account takes real code; the
    owner can replace the key first. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a source or call check; the candidate states what it reads (signer compare, owner-only setter, roles) and leaves relay-hub liveness as a stated open question."
  claims: "03456ab3542b2401d984bc83bb9c04a40ab3426fdfd71011a41886dcfaa3fedb"
related: []
---

## What happens

acceptRelayedCall compares the address recovered from the approval signature with gsnTrustedSigner. That signer has no code, has sent transactions and is the default admin role's member. The minter role has 0 members; total supply reads 0.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x70b2c1b8f364da3e721554be34b8988a0584d0c1#code) recovers the signature and compares it with the stored trusted signer.
- [mint](https://etherscan.io/address/0x70b2c1b8f364da3e721554be34b8988a0584d0c1#code) requires the minter role; granting needs the admin role.

## Reviewer notes

### Mechanism

accept (lines 2808-2842) recovers the signer from the approval signature (recover) and compares it with the stored trusted signer (signer). The owner (owner) replaces that key with setter.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a stored-signer read other than the trusted signer: none read.
- Ruled out: an owner account with code: owner-code reads empty.

### Questions

- Whether the relay hub at the stored address currently relays calls to this contract is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
