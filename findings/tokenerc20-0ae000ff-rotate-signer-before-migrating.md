---
id: tokenerc20-0ae000ff-rotate-signer-before-migrating
format: 2
title: Mint request signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop counting if the minter key takes real code; an admin can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae000ffc25899e1021f40ac5d97cb6539c8666a'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xc9002be5497eb71e2bd010fa24c3802b953e0866#code
  proxy_of: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  copies: 40
  family: cd5a8ee012feccfbe13439c324804986
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke the old one before moving the minter key's account to real
  code.
evidence_level: source
checks:
- id: name
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: contracts/prebuilts/token/TokenERC20.sol
  line: 42
  has: contract TokenERC20 is
  says: the contract is named TokenERC20
  for:
  - name
- id: recover
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 255
  - 257
  has: .recover(_signature)
  says: the mint request signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 167
  - 170
  has: hasRole(MINTER_ROLE, signer)
  says: the recovered account must hold the minter role and the uid be unused
  for:
  - evidence-1
  - justification
  - what
- id: window
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 238
  - 253
  has: request expired
  says: the request must be inside its validity window
  for:
  - what
- id: grant
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin role of a role can grant it
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin role of a role can revoke it
  for:
  - action
- id: roleadmin
  call: '0x0ae000ffc25899e1021f40ac5d97cb6539c8666a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - action
  - evidence-2
- id: count
  call: '0x0ae000ffc25899e1021f40ac5d97cb6539c8666a'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one account reads as a member of the minter role
  for:
  - what
- id: signer
  call: '0x0ae000ffc25899e1021f40ac5d97cb6539c8666a'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xd5d3fe6dcb088625f1622b2efe5ed55c4e5fe78a'
  says: the account reading as the minter role member
  for:
  - justification
  - what
- id: signeradmin
  call: '0x0ae000ffc25899e1021f40ac5d97cb6539c8666a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd5d3fe6dcb088625f1622b2efe5ed55c4e5fe78a'
  is: true
  says: the same account holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0xd5d3fe6dcb088625f1622b2efe5ed55c4e5fe78a'
  is: empty
  says: that account holds no code
  for:
  - justification
  - what
- id: signernonce
  nonce: '0xd5d3fe6dcb088625f1622b2efe5ed55c4e5fe78a'
  is: 16
  says: that account has sent 16 transactions
  for:
  - what
- id: direct
  source: '0xc9002be5497eb71e2bd010fa24c3802b953e0866'
  file: contracts/prebuilts/token/TokenERC20.sol
  lines:
  - 161
  - 164
  has: require(hasRole(MINTER_ROLE, _msgSender()), "not minter.");
  says: a minter-role caller can mint directly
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
- who: r-0x0ae000ff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mint signatures stop counting if the minter key takes real code; an admin
    can replace it first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TokenERC20.sol:167-170) and verifyRequest (238-253) show ECDSA recover then hasRole(MINTER_ROLE) with no ERC-1271 call; count 1, signer no code, nonce 16 and admin reads back the rest."
  claims: "a66d1e88763b0cd78607f00b94d360f82f350e2ce53f465a2ac3e981741990d1"
related: []
---

## What happens

A mint request is accepted when its signature recovers by ECDSA to an account holding the minter role. The one account reading that role holds no code and has sent 16 transactions; a request needs an open validity window and an unused uid. The minter can also mint by a direct call.

## Evidence

- [The signature check](https://etherscan.io/address/0xc9002be5497eb71e2bd010fa24c3802b953e0866#code) recovers the signer and requires the minter role.
- [grantRole](https://etherscan.io/address/0xc9002be5497eb71e2bd010fa24c3802b953e0866#code) lets the role's admin role add a signer.

## Reviewer notes

### Mechanism

recover shows the mint request signature recovered with ECDSA; verify shows the recovered account must hold the minter role and the uid be unused; window shows the validity window; count, signer, signercode and signernonce show the single account with the role and its state; grant, revoke, roleadmin and signeradmin show the role's admin role holds the replacement path. direct shows a minter-role caller can mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 40 addresses run this code.
- Ruled out: an ERC-1271 branch: recover and verify show the signature goes to ECDSA recovery and then hasRole, with nothing asked of the account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
