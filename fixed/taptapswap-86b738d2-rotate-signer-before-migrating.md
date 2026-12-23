---
id: taptapswap-86b738d2-rotate-signer-before-migrating
format: 2
title: TapTapSwap claim signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop when a signer's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86b738d26d791c76411bd32935416a5a37078abd'
  name: TapTapSwap
  code: verified
  code_url: https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before a signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x86b738d26d791c76411bd32935416a5a37078abd'
  file: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol
  line: 36
  has: address signer = ecrecover(message, v, r, s);
  says: claim recovers the signer with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x86b738d26d791c76411bd32935416a5a37078abd'
  file: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol
  line: 37
  has: require(hasRole(SIGNER_ROLE, signer), "Invalid signer");
  says: the recovered address must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: claim-transfer
  source: '0x86b738d26d791c76411bd32935416a5a37078abd'
  file: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol
  line: 39
  has: require(baseToken.transfer(msg.sender, amount));
  says: a valid claim pays the base token to the caller
  for:
  - evidence-1
  - what
- id: grant
  source: '0x86b738d26d791c76411bd32935416a5a37078abd'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 135
  - 139
  has: function grantRole(bytes32 role, address account) public virtual {
  says: the role's admin can grant the signer role to a new key
  for:
  - action
  - justification
- id: revoke
  source: '0x86b738d26d791c76411bd32935416a5a37078abd'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 150
  - 154
  has: function revokeRole(bytes32 role, address account) public virtual {
  says: the role's admin can revoke a signer key
  for:
  - action
- id: roleadmin
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-count
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-member
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xcb0510D1c4eA88CcD1F2395D075Af9e831C2F15d'
  says: the admin is 0xcb0510d1…
  for:
  - action
  - evidence-2
  - justification
- id: admin-eoa
  code: '0xcb0510d1c4ea88ccd1f2395d075af9e831c2f15d'
  is: empty
  says: the admin account has no code
  for:
  - action
  - justification
- id: admin-nonce
  nonce: '0xcb0510d1c4ea88ccd1f2395d075af9e831c2f15d'
  is: 200
  says: the admin account has sent 200 transactions
  for:
  - notes
- id: signers
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '2'
  says: two accounts hold SIGNER_ROLE
  for:
  - evidence-2
- id: signer0
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0'
  is: '0xcb0510D1c4eA88CcD1F2395D075Af9e831C2F15d'
  says: the first signer is the admin
  for:
  - evidence-2
- id: signer1
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '1'
  is: '0x7D93D4CF3BEac27f1D84587f22925003FF753Fa1'
  says: the second signer is 0x7d93d4cf…
  for:
  - evidence-2
- id: signer1-eoa
  code: '0x7d93d4cf3beac27f1d84587f22925003ff753fa1'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: zero
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: the zero address is not a signer
  for:
  - notes
- id: base
  call: '0x86b738d26d791c76411bd32935416a5a37078abd'
  fn: getBaseToken()(address)
  is: '0x7f1F2D3dFa99678675ECE1C243d3f7bC3746db5D'
  says: the base token is 0x7f1f2d3d…
  for:
  - what
- id: base-sym
  call: '0x7f1f2d3dfa99678675ece1c243d3f7bc3746db5d'
  fn: symbol()(string)
  is: TAP
  says: the base token's symbol is TAP
  for:
  - notes
- id: bal
  call: '0x7f1f2d3dfa99678675ece1c243d3f7bc3746db5d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x86b738d26d791c76411bd32935416a5a37078abd'
  is: '0'
  says: the contract holds no TAP
  for:
  - what
- id: drain
  source: '0x86b738d26d791c76411bd32935416a5a37078abd'
  file: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol
  lines:
  - 59
  - 62
  has: require(hasRole(DEFAULT_ADMIN_ROLE, msg.sender), "Caller is not an admin");
  says: an admin can take the base token out without a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-86b738d2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: TapTapSwap claim checks plain ecrecover against SIGNER_ROLE (no ERC-1271);
    the admin can rotate signers with grantRole/revokeRole. Holds 0 TAP and 0 ETH; whose left empty at $0 after
    the refuter''s objection; refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (TapTapSwap.sol:36-39) pays TAP only on an ecrecover signer with SIGNER_ROLE; node shows 2 EOA signers, one EOA admin able to rotate via grantRole/revokeRole, 0 TAP held"
  claims: "e5b3e69c68c8ea88bb75dcdb64dd236f88340f8230b7f2d39278049e2a3eb575"
related: []
---

## What happens

TapTapSwap pays its base token, TAP, to a caller who shows a claim signed with ECDSA by a holder of its signer role. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no TAP at this block, so claims cannot pay until it is refilled.

## Evidence

- [claim](https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#code) recovers the signer with ecrecover and requires it to hold SIGNER_ROLE before paying.
- [Two accounts](https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#readContract) hold the signer role; one of them is also the only admin.

## Reviewer notes

### Mechanism

claim(amount, trans, v, r, s) (TapTapSwap.sol, lines 30-43) rebuilds the eth_sign hash of caller, amount, trans and the contract, recovers the signer with ecrecover (line 36), requires hasRole(SIGNER_ROLE, signer) (line 37), then transfers amount of the base token to the caller and marks trans claimed. The signer set is an OpenZeppelin AccessControl role; its admin role is DEFAULT_ADMIN_ROLE, held by one account, 0xcb0510d1…, which grantRole and revokeRole (AccessControl.sol, lines 135-154) let replace signers. At the block SIGNER_ROLE has two members: 0xcb0510d1… (no code, nonce 200) and 0x7d93d4cf… (no code, nonce 0, presumed live). The base token is Tapmydata (TAP) at 0x7f1f2d3d…, and the contract holds 0 of it and 0 ETH, so the path is dormant; the admin can refill it or change the token with setBaseToken (lines 64-67).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: claim has none (lines 30-43).
- Ruled out: a zero-address signer: ecrecover failing returns address(0), and hasRole(SIGNER_ROLE, 0x0) is false at the block.
- Ruled out: a signature checked later on chain that the signer cannot take back: the admin, also a signer, can already drain the base token (drain, lines 59-62) without migrating, and the contract holds no TAP at the block; so a notice, not a rated finding.
- Ruled out: a direct path for users: claim is the only function that pays a user; drain pays only an admin.
- Ruled out: a gas amount fixed in code: claim calls ecrecover as a Solidity builtin, which forwards all available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
