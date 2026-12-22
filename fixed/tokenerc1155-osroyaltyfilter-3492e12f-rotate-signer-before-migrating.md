---
id: tokenerc1155-osroyaltyfilter-3492e12f-rotate-signer-before-migrating
format: 2
title: 'TY by 1984: replace the minter key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the minter's account takes real code; the admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  name: TokenERC1155_OSRoyaltyFilter
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x28673750bef2c88f276c449268e84640dc89a572#code
  proxy_of: '0x28673750bef2c88f276c449268e84640dc89a572'
  copies: 1
  upgradeable: 'no'
  admin: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant MINTER_ROLE to a replacement key with grantRole before the minter's account takes real code; its EIP-7702
  delegation can stay.
evidence_level: source
checks:
- id: clone
  code: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  is: contract
  bytes: 45
  says: the address users call runs a 45-byte fixed minimal proxy
  for:
  - upgradeable
- id: clone-target
  bytecode: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  has: 363d3d373d3d3d363d7328673750bef2c88f276c449268e84640dc89a5725af4
  says: the proxy delegates to the implementation 0x28673750bef2c88f276c449268e84640dc89a572
  for:
  - upgradeable
- id: impl-owner
  call: '0x28673750bef2c88f276c449268e84640dc89a572'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own storage has no owner
  for:
  - notes
- id: impl-minter-count
  call: '0x28673750bef2c88f276c449268e84640dc89a572'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 0
  says: no minter role holder exists at the implementation's own address
  for:
  - notes
- id: impl-1967
  storage: '0x28673750bef2c88f276c449268e84640dc89a572'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the implementation is no upgradeable proxy
  for:
  - upgradeable
- id: verify
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  line: 179
  has: return (!minted[_req.uid] && hasRole(MINTER_ROLE, signer), signer);
  says: a request counts only when the recovered signer holds the minter role and its uid is unused
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  line: 346
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the request's signer is recovered over its EIP-712 hash with ECDSA
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  line: 372
  has: require(success, "invalid signature");
  says: a request whose signature check fails reverts
  for:
  - what
- id: no-1271
  bytecode: '0x28673750bef2c88f276c449268e84640dc89a572'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x28673750bef2c88f276c449268e84640dc89a572'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: price
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  lines:
  - 405
  - 406
  has: CurrencyTransferLib.transferCurrency(_req.currency, _msgSender(), platformFeeRecipient, platformFees);
  says: the paid claim takes the buyer's price from the caller in the same call
  for:
  - evidence-3
  - what
- id: mintto
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  lines:
  - 188
  - 193
  has: ) external onlyRole(MINTER_ROLE) {
  says: the direct mint is open to a minter role caller without a signature
  for:
  - what
- id: mintto-ok
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  data: '0xb03f4528000000000000000000000000e3a8f118fa278750e80e86ab8b85421c2722e692ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
  is: 0x
  says: the minter can still mint by a direct call at the block
  for:
  - what
- id: setter
  selector: '0x28673750bef2c88f276c449268e84640dc89a572'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
- id: role-admin
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - justification
  - what
- id: grant-ok
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000000000000000000000000000000000000001234'
  from: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
  is: 0x
  says: the admin can grant the minter role to a replacement key at the block
  for:
  - action
  - justification
  - what
- id: minter
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
  says: the minter role's one holder
  for:
  - evidence-2
  - what
- id: minter-count
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: one account holds the minter role
  for:
  - evidence-2
  - what
- id: admin
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
  says: the default admin role's one holder, the same account
  for:
  - evidence-2
  - what
- id: admin-count
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the default admin role
  for:
  - evidence-2
  - what
- id: minter-code
  code: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the minter's account holds an EIP-7702 delegation, which the change still recovers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter-live
  nonce: '0xe3a8f118fa278750e80e86ab8b85421c2722e692'
  min: 1
  says: the account has sent transactions
  for:
  - evidence-2
  - what
- id: setup
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  line: 152
  has: _setupRole(MINTER_ROLE, _defaultAdmin);
  says: the minter role is granted to the default admin at setup
  for:
  - notes
- id: supply-ids
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: nextTokenIdToMint()(uint256)
  is: 9
  says: nine token ids exist
  for:
  - evidence-3
- id: supply-0
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 333
  says: 333 tokens of the first id exist
  for:
  - evidence-3
- id: held-0
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 0
  is: 0
  says: the contract holds no token of id 0
  for:
  - evidence-3
- id: held-1
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 1
  is: 0
  says: the contract holds no token of id 1
  for:
  - evidence-3
- id: held-2
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 2
  is: 0
  says: the contract holds no token of id 2
  for:
  - evidence-3
- id: held-3
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 3
  is: 0
  says: the contract holds no token of id 3
  for:
  - evidence-3
- id: held-4
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 4
  is: 0
  says: the contract holds no token of id 4
  for:
  - evidence-3
- id: held-5
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 5
  is: 0
  says: the contract holds no token of id 5
  for:
  - evidence-3
- id: held-6
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 6
  is: 0
  says: the contract holds no token of id 6
  for:
  - evidence-3
- id: held-7
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 7
  is: 0
  says: the contract holds no token of id 7
  for:
  - evidence-3
- id: held-8
  call: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  - 8
  is: 0
  says: the contract holds no token of id 8
  for:
  - evidence-3
- id: team
  source: '0x28673750bef2c88f276c449268e84640dc89a572'
  file: contracts/token/TokenERC1155_OSRoyaltyFilter.sol
  line: 5
  has: from "@thirdweb-dev/contracts/interfaces/token/ITokenERC1155.sol"
  says: the verified source is the thirdweb contracts package, which names the team
  for:
  - project
- id: creation-direct
  logs: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  topic: '0x04133ee4cb027e1c5fce5e3481289278a93bd16a65a3b65b428a6d239e706bfb'
  from: 16330249
  to: 16332232
  count: 3
  says: three direct mintTo events at the collection's creation
  for:
  - notes
- id: burst-direct
  logs: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  topic: '0x04133ee4cb027e1c5fce5e3481289278a93bd16a65a3b65b428a6d239e706bfb'
  from: 16659050
  to: 16659400
  count: 5
  says: five direct mintTo events in the later burst
  for:
  - notes
- id: id8-direct
  logs: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  topic: '0x04133ee4cb027e1c5fce5e3481289278a93bd16a65a3b65b428a6d239e706bfb'
  from: 16686100
  to: 16686200
  count: 1
  says: the ninth id's direct mintTo event
  for:
  - notes
- id: no-signed-creation
  logs: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  topic: '0x0b35afaf155daeef41cc46df86f058df2855c57d30ab134647a6b587e7cc8c39'
  from: 16330249
  to: 16332232
  count: 0
  says: no signed mint at the creation
  for:
  - notes
- id: no-signed-burst
  logs: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  topic: '0x0b35afaf155daeef41cc46df86f058df2855c57d30ab134647a6b587e7cc8c39'
  from: 16659050
  to: 16659400
  count: 0
  says: no signed mint in the burst
  for:
  - notes
- id: no-signed-late
  logs: '0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f'
  topic: '0x0b35afaf155daeef41cc46df86f058df2855c57d30ab134647a6b587e7cc8c39'
  from: 26437000
  to: 26438999
  count: 0
  says: no signed mint in the last window before the block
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
- who: r-3492e12f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: a live thirdweb TokenERC1155 clone whose paid mint accepts only a voucher ECDSA-recovered to
    the sole minter/admin (no ERC-1271), so the PQ-17 migration notice stands. Its nine token ids were all minted
    by the admin''s own direct mintTo calls (three at creation, five in a later burst, the ninth after); the signed
    path never ran in the event history read (full through block 19,554,248, sampled beyond), and the last event
    read is a transfer at block 19,556,069. The refuter agreed; the row''s open question is answered in the card''s
    History.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: the paid mintWithSignature accepts only a voucher ECDSA-recovered to the sole minter role holder (verify at line 179, recover over the EIP-712 hash, ecrecover precompile, no ERC-1271 selector in the code), so when that account takes real code the signed mint stops until the role is replaced; grantRole by the live admin is the update path, making the migration-notice INFORMATIONAL rating right. All 42 checks re-ran ok at the block, including the six activity checks: the direct mintTo event counts (3 at creation, 5 in the burst, 1 for the ninth id) match the nine mints found, the signed-path event count is zero in both mint windows and the last window before the block, nextTokenIdToMint stays 9 (no signed mint ever created a new id), and the full transfer-from-zero scan through block 19,554,248 pairs every mint with a direct event."
  claims: "33629bcdac1be62f398c296540b2404d3d15219ed9f785a82765684e958eca1d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: the paid mintWithSignature accepts only a voucher ECDSA-recovered to the sole minter role holder (verify at line 179, recover over the EIP-712 hash, ecrecover precompile, no ERC-1271 selector in the code), so when that account takes real code the signed mint stops until the role is replaced; grantRole by the live admin is the update path, making the migration-notice INFORMATIONAL rating right. All checks re-ran ok at the block, including the six activity checks: the direct mintTo event counts (3 at creation, 5 in the burst, 1 for the ninth id) match the nine mints found, the signed-path event count is zero in both mint windows and the last window before the block, nextTokenIdToMint stays 9 (no signed mint ever created a new id), and the completed transfer-from-zero scan from creation to the block (about 5,050 two-thousand-block reads) pairs every mint with a direct event and finds the last event of any kind, a transfer at block 26,197,789."
  claims: "fa1fed8801679b8628dc018fc69848b1b05af41305515619ef68b20f1c8acd59"
related: []
---

## What happens

This ERC-1155 collection mints to a paying buyer only on a request its one minter key signed. The minter and admin are one live account; its EIP-7702 delegation keeps counting. If the account takes real code, its requests stop until the role is replaced; the direct mint stays, unpaid.

## Evidence

- [recoverAddress](https://etherscan.io/address/0x28673750bef2c88f276c449268e84640dc89a572#code) recovers each signer with ecrecover; verify accepts only a minter role holder; no ERC-1271 path exists.
- The sole minter and admin is [0xE3a8…2692](https://etherscan.io/address/0xe3a8f118fa278750e80e86ab8b85421c2722e692), a live account holding an EIP-7702 delegation to 0x63c0…e32b.
- [Nine token ids](https://etherscan.io/address/0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f) exist (333 of the first), none held by the contract; a paid claim takes the buyer's price in the same call.

## Reviewer notes

### Mechanism

Users call 0x3492e12f9b3cdf8df96b544a6409d4011ea7a56f, a 45-byte fixed clone delegating to the verified implementation 0x28673750bef2c88f276c449268e84640dc89a572; the clone holds the state. mintWithSignature (line 220) calls verifyRequest (lines 370-378): verify (lines 177-179) recovers the request's EIP-712 hash with recoverAddress (lines 345-346), OZ's ECDSAUpgradeable, which calls the ecrecover precompile (line 157), and accepts a request only when the signer holds MINTER_ROLE and the uid is unused; a failed check reverts 'invalid signature' (line 372). collectPrice (lines 387-406) transfers the request's price from the caller to the fee and sale recipients. mintTo (lines 188-193) mints without a signature for a minter role caller and takes no payment, so it cannot replace a buyer's paid claim. The minter role's admin role is the default admin role, whose sole holder is also the sole minter: 0xe3a8f118fa278750e80e86ab8b85421c2722e692, an account holding a 23-byte EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 a delegation still recovers, so the signed mint keeps working; if that account ever takes real code, ecrecover returns no address, hasRole fails, and every request it signed stops counting. grantRole can add a replacement minter while the admin can still act; an account with real code can no longer originate a transaction, so the rotation must come first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the implementation's code, and verify only tests the minter role.
- Ruled out: the direct mint as the same act: the paid claim takes the buyer's price in the same call, which the minter's mintTo cannot do.
- Ruled out: a fixed gas amount on the recovery: the recovery is OZ's plain ecrecover call with no constant gas operand.
- Ruled out: an upgrade path: the address users call is a fixed 45-byte clone and the implementation is no proxy (its registry slot is empty).
- Ruled out: the implementation's own address in use: its storage has no owner and no minter, so the code runs only through the clone.
- Ruled out: the key unset or dead: the minter role has one holder, the admin, holding an EIP-7702 delegation, so the signed path is open.
- Ruled out: another signature path: the code's only recovery is the mint request's; the trusted-forwarder context reads the sender from calldata.
- Ruled out: a signed mint in its history: every 2,000-block window from its creation to the block was read for transfers from zero; the only ones are the nine mints, each paired with a direct mintTo event (the signed path emits its own event and a from-zero transfer without one); the last event of any kind is a transfer at block 26,197,789

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
