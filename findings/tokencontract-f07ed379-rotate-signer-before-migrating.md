---
id: tokencontract-f07ed379-rotate-signer-before-migrating
format: 2
title: Token mint and burn signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; the roles are replaceable, so the holder
  must rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  name: TokenContract
  code: verified
  code_url: https://etherscan.io/address/0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: 'Rotate a signer key before its account takes real code: queue a replacement, revoke the old role, or move
  it to ERC-1271-capable code.'
evidence_level: source
checks:
- id: mint-role
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  line: 703
  has: (bool isValid, ) = _isValidSignature(digest, signature, MINTER_ROLE);
  says: mint verifies the submitted signature against the stored MINTER role
  for:
  - evidence-1
  - what
- id: burn-plain
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 748
  - 756
  has: BURN_PLAIN_TYPEHASH
  says: burn passes its digest through the shared burn validator
  for:
  - what
- id: burn-redeem
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 804
  - 812
  has: BURN_REDEEM_TYPEHASH
  says: burnAndRedeem passes its digest through the same shared burn validator
  for:
  - what
- id: burn-role
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  line: 885
  has: (bool isValid, ) = _isValidSignature(digest, signature, BURNER_ROLE);
  says: both burn paths verify the submitted signature against the stored BURNER role
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 935
  - 944
  has: hasRole(requiredRole, recovered)
  says: each signature is recovered with ECDSA (the precompile) and accepted only when the recovered address holds
    the required role
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 947
  - 963
  has: IERC1271(walletAddress).isValidSignature(
  says: a signature whose first 20 bytes name a role-holding contract is asked through ERC-1271 and accepted on
    the magic value
  for:
  - what
- id: grant
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 1002
  - 1021
  has: function grantRole(
  says: an admin queues a role grant, which becomes executable after a delay
  for:
  - action
  - justification
- id: execute
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 1037
  - 1050
  has: function executeRoleGrant(
  says: the queued grant is executed once the delay has passed and installs the replacement signer
  for:
  - action
- id: revoke
  source: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  file: project/contracts/TokenContract.sol
  lines:
  - 1106
  - 1117
  has: function revokeRole(
  says: the role's admin can revoke a signer role
  for:
  - action
  - justification
- id: role-admin
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role, so its holders can rotate the signer
  for:
  - action
- id: admins
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 3
  says: three addresses hold the default admin role at the block
  for:
  - action
- id: admin-live
  nonce: '0x56c2317ded0501519ea725452ba4b0d2448084d6'
  min: 1
  says: one of the three admins has sent 371 transactions, so the admin role can act
  for:
  - action
- id: seat-m0
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x56c2317ded0501519ea725452ba4b0d2448084d6'
  says: minter seat 0
  for:
  - what
- id: seat-m1
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 1
  is: '0xce8c297dab6c8d6471ac2651ce1dfff37cad3dd2'
  says: minter seat 1
  for:
  - what
- id: seat-m2
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 2
  is: '0x130faec81403e26505155ffa297c71e0c607cd5a'
  says: minter seat 2
  for:
  - what
- id: seat-m3
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 3
  is: '0x40560481b85850cff90bef237ff08068e471367f'
  says: minter seat 3
  for:
  - what
- id: seat-m4
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 4
  is: '0x2d60ed0729fd48302836b753cf20c472d335a38a'
  says: minter seat 4
  for:
  - what
- id: seat-b0
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - 0
  is: '0x56c2317ded0501519ea725452ba4b0d2448084d6'
  says: burner seat 0
  for:
  - what
- id: seat-b1
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - 1
  is: '0xce8c297dab6c8d6471ac2651ce1dfff37cad3dd2'
  says: burner seat 1
  for:
  - what
- id: seat-b2
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - 2
  is: '0x130faec81403e26505155ffa297c71e0c607cd5a'
  says: burner seat 2
  for:
  - what
- id: seat-b3
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - 3
  is: '0x40560481b85850cff90bef237ff08068e471367f'
  says: burner seat 3
  for:
  - what
- id: seat-b4
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - 4
  is: '0xd699789cf2ecc3fd5c25327551ba078f3522e758'
  says: burner seat 4
  for:
  - what
- id: s1-code
  code: '0x56c2317ded0501519ea725452ba4b0d2448084d6'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: this signer and admin holds an EIP-7702 delegation, which still recovers under the change
  for:
  - justification
  - what
- id: s2-code
  code: '0xce8c297dab6c8d6471ac2651ce1dfff37cad3dd2'
  is: empty
  says: this signer and admin holds no code
  for:
  - justification
  - what
- id: s3-code
  code: '0x130faec81403e26505155ffa297c71e0c607cd5a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: this signer and admin holds an EIP-7702 delegation, which still recovers under the change
  for:
  - justification
  - what
- id: s4-code
  code: '0x40560481b85850cff90bef237ff08068e471367f'
  is: empty
  says: this signer holds no code
  for:
  - justification
  - what
- id: s5-code
  code: '0x2d60ed0729fd48302836b753cf20c472d335a38a'
  is: empty
  says: this minter-only signer holds no code
  for:
  - justification
  - what
- id: s6-code
  code: '0xd699789cf2ecc3fd5c25327551ba078f3522e758'
  is: empty
  says: this burner-only signer holds no code
  for:
  - justification
  - what
- id: mint-tx
  tx: '0xacddefefd6ba0e37ba7d91dd1a947438c4d6084b1bbf54f43f11612b6b5d8f49'
  to: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  ok: true
  says: a mint call to this contract succeeded at block 26,140,063, within the last 90 days
  for:
  - evidence-2
- id: minted-ev
  logs: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  topic: '0xd711f18ed395577a5cfbad811210a5808f30d8ccd64764753d7f8d5b56a226a5'
  from: 26140063
  to: 26140063
  min: 1
  says: the contract emitted its mint event in the block of the cited mint
  for:
  - evidence-2
- id: minter-tx-role
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x40560481b85850cff90bef237ff08068e471367f'
  is: true
  says: the address the study's trace recovered in the real mints holds the minter role
  for:
  - evidence-2
- id: redeem-tx
  tx: '0x2bf4b2d710bacd942baf1b3967c35ceaedad584ddf94a6d4f62fbf8a8bdb6223'
  to: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  ok: true
  says: a burn-and-redeem call to this contract succeeded at block 26,054,025, within the last 90 days
  for:
  - evidence-3
- id: burned-ev
  logs: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  topic: '0x5fe69fd503bc9e61188e964d512b01a0ffb3f9d7ab1e4006309976827f6e43d5'
  from: 26054025
  to: 26054025
  min: 1
  says: the contract emitted its burn event in the block of the cited burn-and-redeem
  for:
  - evidence-3
- id: burner-tx-role
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - '0xd699789cf2ecc3fd5c25327551ba078f3522e758'
  is: true
  says: the address the study's trace recovered in the real burn-and-redeem holds the burner role
  for:
  - evidence-3
- id: supply
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: totalSupply()(uint256)
  is: 725048773038725929600000
  says: the token's supply is 725,048.77 GD20 at the block
  for:
  - notes
- id: self-balance
  call: '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd'
  is: 0
  says: the contract holds none of its own token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f07ed379, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GD20 token (verified source): the mint (line 703) and both burn paths (line 885 via _validateAndBurn)
    are the only mint/burn entries, each requiring a signature that ECDSA.recover must match a stored MINTER/BURNER
    role holder (5 seats each, 6 addresses, none holding real code at the block; the refuter closed the author''s
    seat-count gap with getRoleMemberCount), with an ERC-1271 escape (lines 947-963) that only fires when the caller
    encodes the wallet address into the signature''s first 20 bytes — a plain 65-byte signature from a migrated
    account fails, so the notice stands. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — a signer whose
    account takes real code stops counting until an admin rotates the role; rotation is cheap and live (grantRole
    with a 1-second timelock plus revokeRole under DEFAULT_ADMIN_ROLE; three admin holders, two demonstrably active
    at nonces 371 and 31); two signers already hold EIP-7702 delegations, which keep recovering. Paths in real use:
    a successful mint (block 26,140,063) and burn-and-redeem (block 26,054,025) ran within the 90-day window. The
    725,048.77 GD20 supply sits with users; the contract holds nothing. Author and refuter agree (21 re-run checks);
    no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by source and node: mint and both burns recover to stored roles (703/885/935-963); both roles hold exactly the 5 enumerated members, none with real code; unpaused; no duplicate."
  claims: "7a547fe7ecdf01e28d86f696fce30ca4f99848c4cd63d03f4e201e043b9178fb"
related: []
---

## What happens

Minting and both burns of token GD20 need a signature recovered to an address holding a stored signer role. A signer whose account takes real code stops counting unless the caller uses the ERC-1271 branch; an EIP-7702 delegation keeps counting. None of its signer addresses has real code.

## Evidence

- The [verified source](https://etherscan.io/address/0xf07ed379cf65c8724091c7fc4e9f57d21ace40cd#code) recovers each mint and burn signature with the precompile and matches it against the stored role.
- A [mint](https://etherscan.io/tx/0xacddefefd6ba0e37ba7d91dd1a947438c4d6084b1bbf54f43f11612b6b5d8f49) succeeded; the study's trace recovered its signature to an address holding the minter role.
- A [burn-and-redeem](https://etherscan.io/tx/0x2bf4b2d710bacd942baf1b3967c35ceaedad584ddf94a6d4f62fbf8a8bdb6223) succeeded; the study's trace recovered its signature to a burner-role address.

## Reviewer notes

### Mechanism

mint (673), burn (737) and burnAndRedeem (792) build an EIP-712 digest verified against MINTER_ROLE (703) or, through the shared burn validator (848), BURNER_ROLE (885). _isValidSignature (930) recovers with ECDSA.tryRecover (935), a call to the precompile, and accepts only when hasRole(requiredRole, recovered) (942) passes. Otherwise, if the submitted signature exceeds 20 bytes, its first 20 bytes name a wallet address; when that address holds the role and has code, IERC1271(walletAddress).isValidSignature (957) must return magic 0x1626ba7e (962). So a plain 65-byte signature stops being accepted once the signer's account takes real code; a caller who prepends the wallet address and supplies ERC-1271 data can still route through a role-holding contract. The signer sets are stored member lists: grantRole (1002) queues a grant for DEFAULT_ADMIN_ROLE holders, executable after the 1-second delay (127) by anyone (1037); revokeRole (1106) belongs to the role admin, DEFAULT_ADMIN_ROLE (0x00) for both signer roles; the holder can renounce (1080). At the block the two roles list five members each, six addresses in all. None has real code: 0x56c2…84d6 and 0x130f…cd5a hold EIP-7702 delegations to 0x63c0…e32b, the rest are plain EOAs. Three addresses hold DEFAULT_ADMIN_ROLE; the two delegated ones have sent 371 and 31 transactions. The contract is unpaused; its 725,048.77 GD20 supply sits with users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No live recovery: the precompile call (935) is there and real mints and a burn-and-redeem succeeded in the last 90 days; the signed paths are live.
- Ruled out: A signer already broken: the ten role seats name six addresses and none holds real code at the block; the two with EIP-7702 delegation code still recover under the change.
- Ruled out: An automatic ERC-1271 continuation: the branch (947-963) runs only when the submitted signature carries a wallet address in its first 20 bytes; a plain 65-byte signature from a migrated account has its r field read as the wallet and fails. The branch needs a new encoding; it does not continue the old signatures.
- Ruled out: A signatureless mint or burn: the only _mint call is in mint (711) and the only _burn calls are in the two burns (760, 816); no other function changes supply.
- Ruled out: A fixed-gas recovery: the scan records no fixed gas constant, and the source shows OpenZeppelin's tryRecover, which gives the precompile the call's remaining gas.
- Ruled out: A rechecked signature (the voucher pattern): each signature is checked in the same call that acts on it, so nothing a party relied on is voided by a later migration.
- Ruled out: An unused address or proxy: the tool read no proxy here, the scan lists no copies, and five transactions called the address in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
