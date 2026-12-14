---
id: auctionhouse-7bb88072-rotate-signer-before-migrating
format: 2
title: Auction house stops creating auctions if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the main multisig can hand the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7bb8807250928fc57c1eb01a4b65860439f94e36'
  name: AuctionHouse
  project: digital-original
  code: verified
  code_url: https://etherscan.io/address/0x75264a38d89013ea157d75ed73a928e4ce4e35a7#code
  proxy_of: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa6d10309e4dbc8259a80e37eef09ead6d08f92c9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Move SIGNER_ROLE to a new key with transferUniqueRole from the main multisig before the signer's account
  takes real code.
evidence_level: source
checks:
- id: create
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/auction-house/AuctionHouse.sol
  line: 136
  has: _requireAuthorizedAction(permit.hash(), permit.deadline, permitSignature);
  says: create checks the auction permit's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/utils/EIP712Signature.sol
  line: 30
  has: signer = ECDSA.recover(digest, signature);
  says: the permit signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/utils/Authorization.sol
  lines:
  - 38
  - 40
  has: if (_uniqueRoleOwner(Roles.SIGNER_ROLE) != signer) {
  says: the recovered address must be the stored holder of the signer role
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/utils/role-system/RoleSystem.sol
  lines:
  - 95
  - 104
  has: $.uniqueRoleOwner[uniqueRole] = newOwner;
  says: transferUniqueRole replaces the holder of a unique role such as the signer role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlymain
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/utils/role-system/RoleSystem.sol
  line: 21
  has: if (msg.sender != MAIN) {
  says: only MAIN can call transferUniqueRole
  for:
  - action
  - evidence-2
  - what
- id: main
  call: '0x7bb8807250928fc57c1eb01a4b65860439f94e36'
  fn: MAIN()(address)
  is: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  says: MAIN is the Safe 0x4454...f8a5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x445458607007b26db4f80dcf0f26bd6e1a4af8a5'
  fn: getThreshold()(uint256)
  is: '2'
  says: MAIN is a multisig with threshold 2
  for:
  - evidence-2
- id: signer
  call: '0x7bb8807250928fc57c1eb01a4b65860439f94e36'
  fn: uniqueRoleOwner(bytes32)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0xffe3f7f57d2564a4bbd43ba48154414f39499ff5'
  says: one key holds the signer role at the block
  for:
  - what
- id: signercode
  code: '0xffe3f7f57d2564a4bbd43ba48154414f39499ff5'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: escrow
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/utils/CurrencyTransfers.sol
  line: 72
  has: SafeERC20.safeTransferFrom(IERC20(currency), from, address(this), value);
  says: bids are pulled from bidders into the contract and held in escrow
  for:
  - whose
- id: team
  source: '0x75264a38d89013ea157d75ed73a928e4ce4e35a7'
  file: contracts/utils/role-system/RoleSystemStorage.sol
  line: 12
  has: digital-original.storage.RoleSystem
  says: the verified source names its storage namespace digital-original
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7bb88072, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DigitalOriginal AuctionHouse proxy: create opens an auction only with a permit that ECDSA-recovers
    to the single signer role holder, with no ERC-1271 path; MAIN, a 2-of-3 Safe, can replace the key with transferUniqueRole.
    Bids and finish need no signature. LOW to INFORMATIONAL: a migration notice. Project digital-original rests
    on the source''s storage namespace. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create requires an ECDSA-recovered permit signer equal to the single signer role holder, the signer has no code, and only MAIN, a 2-of-3 Safe, can move the role. The project rests on a source line. INFORMATIONAL fits."
  claims: "2cdae63b0b743a47de906059f7fca3d7791ef81e39c7c41942698c3b2e26e578"
related: []
---

## What happens

New auctions open only with a permit signed by the one key holding the signer role, checked with ECDSA. If that account takes real code, new auctions stop until the main multisig gives the role to another key; an EIP-7702 delegation keeps working.

## Evidence

- [create](https://etherscan.io/address/0x75264a38d89013ea157d75ed73a928e4ce4e35a7#code) recovers the permit signer with ECDSA and requires it to be the holder of the signer role.
- The [main multisig](https://etherscan.io/address/0x445458607007b26db4f80dcf0f26bd6e1a4af8a5) can hand the signer role to a new key with transferUniqueRole.

## Reviewer notes

### Mechanism

create (AuctionHouse.sol line 136) calls _requireAuthorizedAction, which recovers the EIP-712 permit signer with OpenZeppelin ECDSA.recover (EIP712Signature.sol line 30, Authorization.sol line 38) and reverts unless it equals uniqueRoleOwner(SIGNER_ROLE) (Authorization.sol line 40). At the block that owner is 0xffe3...9ff5, an account with no code. transferUniqueRole (RoleSystem.sol lines 95-104) replaces it and is onlyMain; MAIN is the immutable 0x4454...f8a5, a 2-of-3 Safe that also owns the ProxyAdmin. raise, raiseInitial and finish need no signature, so auctions already created can still be bid on and settled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _requireAuthorizedAction only compares the ECDSA-recovered address (Authorization.sol lines 38-40).
- Ruled out: a direct path to create an auction without a permit: create is the only function that writes a new auction, and it always checks the permit.
- Ruled out: a lock of funds: bidding (raise, raiseInitial) and settlement (finish) take no signature, so escrowed bids are not held by the signed path.
- Ruled out: a fixed gas amount for the recovery: the code uses OpenZeppelin ECDSA.recover, which forwards all gas; the 2,300-gas ETH send in CurrencyTransfers is a value transfer with a WETH fallback, not a recovery, and ETH is not an allowed currency at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
