---
id: slaytoearnclaimrewards-053d905b-fixed-signer
format: 2
title: Players cannot claim game rewards once the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; no function here can then name another signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  name: SlayToEarnClaimRewards
  project: slay-to-earn
  code: verified
  code_url: https://etherscan.io/address/0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before moving the signer to real code, deploy a new claim contract with a new signer and grant it the item
  role.
evidence_level: source
checks:
- id: claim
  source: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  file: contracts/SlayToEarnClaimRewards.sol
  lines:
  - 33
  - 39
  has: function claimRewards(
  says: claimRewards is public and takes a seed, item lists and a signature
  for:
  - evidence-1
  - what
- id: sender
  source: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  file: contracts/SlayToEarnClaimRewards.sol
  line: 47
  has: uint256(uint160(msg.sender)), // claimant
  says: the signed message names the caller as the claimant, so the player sends the claim
  for:
  - what
- id: recover
  source: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  file: contracts/SlayToEarnClaimRewards.sol
  lines:
  - 65
  - 69
  has: ecrecover(messageHash, 27, r, s) == _signerAddress
  says: the claim reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  file: contracts/SlayToEarnClaimRewards.sol
  lines:
  - 16
  - 21
  has: _signerAddress = signerAddress;
  says: the constructor stores the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  file: contracts/SlayToEarnClaimRewards.sol
  line: 93
  has: _itemCollection.mintBatch(msg.sender, mintedItems, amounts);
  says: a claim mints the items to the player who calls
  for:
  - what
  - whose
- id: dispatch
  bytecode: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  has: 60003560e01c8063654e8bb8146100465780637ac3c02f1461005b578063fa5784f814610084575b600080fd
  says: 'the whole dispatcher: claimRewards, getSigner and getItemCollection, then revert; no function replaces
    the signer'
  for:
  - action
  - justification
- id: signer
  call: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  fn: getSigner()(address)
  is: '0xb30192dacf0f86651d96001794bbe013b976483f'
  says: the signer at the block
  for:
  - what
- id: nocode
  code: '0xb30192dacf0f86651d96001794bbe013b976483f'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - what
- id: items
  call: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  fn: getItemCollection()(address)
  is: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  says: the item collection this contract mints from
  for:
  - evidence-3
- id: role
  call: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  is: true
  says: this contract holds the collection's minting role at the block
  for:
  - evidence-3
  - what
- id: mintrole
  source: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  file: contracts/SlayToEarnItems.sol
  lines:
  - 126
  - 130
  has: public override onlyRole(INVENTORY_ADMIN_ROLE)
  says: minting items needs the inventory role
  for:
  - action
  - evidence-3
- id: grant
  source: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it to another contract
  for:
  - action
  - evidence-3
- id: admin
  call: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf4e2d80d3dc4d95a5a806349d81de1b615cea5d5'
  is: true
  says: an account holds the collection's admin role at the block
  for:
  - action
  - evidence-3
- id: adminmint
  call: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0xf4e2d80d3dc4d95a5a806349d81de1b615cea5d5'
  is: true
  says: the same account holds the minting role at the block
  for:
  - notes
- id: roleadmin
  call: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minting role is granted by the collection's admin role
  for:
  - action
  - evidence-3
- id: newkey
  source: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  file: contracts/SlayToEarnClaimRewards.sol
  lines:
  - 9
  - 10
  has: the KMS key needs to be switched
  says: the source calls the contract immutable and unowned and asks for a new key at an update
  for:
  - action
- id: claimtx
  tx: '0xdf1e4dfedc8fed2d609854b5f526499b3aa4fc9d2ca82c9ca620dca81f91b094'
  to: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  ok: true
  says: a claimRewards call sent directly to this contract by the claimant succeeded
  for:
  - evidence-2
  - what
  - whose
- id: claimlog
  logs: '0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4'
  topic: '0x5be7b37b7ae80357f21f98f47a82c81e97a8e954895752d0386db8c294b3daa3'
  from: 14827038
  to: 14827038
  has: 36953419462cac4c1eeed442fc0f258a371eb489
  says: the ClaimRewards event names the transaction's sender as the claimant and lists one minted item
  for:
  - evidence-2
- id: uri
  call: '0xb2d45d740646f3890fe17536d4a9878d9a80db4a'
  fn: uri(uint256)(string)
  args:
  - 1
  is: https://staging.api.slaytoearn.io/item/metadata?id=1
  says: the item collection's metadata is served from slaytoearn.io, which names the project Slay to Earn
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-053d905b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks as if the game were running here and never gives the state. It should
    say that the claim path is still open (role held, no pause), that the cited claim is from May 2022, and that
    the same team later set up another item collection, with claim contracts that can replace their signer, where
    this contract cannot mint. The finding, pattern, severity and unfixed stand. (the card was edited after this
    answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: SlayToEarnClaimRewards mints game items on a voucher from a signer only the constructor sets;
    the player sends the claim and nothing here replaces the key, so unfixed third-party (the owner''s ruling of
    2026-12-19). PQ-17 INFORMATIONAL, liveness; the way round is a new claim contract with the collection''s minting
    role. The refuter disagreed on one sentence, which read as a running game: the reader now says claims were made
    in 2022 and still can be, dates the cited claim, and notes that none came in the last 2,000 blocks before the
    pinned block.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: SlayToEarnClaimRewards mints game items on a voucher from a signer only the constructor sets; the player sends the claim and nothing here replace"
  claims: "8f939d3e29dcec44290bd810b5a108dbe777af38497fe93838a900f5847911fc"
related: []
---

## What happens

Players claimed game items here in 2022, and still can, with vouchers signed by one fixed key. If that key's account moves to real code, claims with its vouchers fail. The player sends the claim and cannot make the signer's account vouch for the voucher, so the player goes without the items.

## Evidence

- [claimRewards](https://etherscan.io/address/0x053d905bfe6ccd33776e35a29a1b60dcb9ec78b4#code) requires the recovered address to equal the signer stored by the constructor.
- In May 2022 a player [claimed an item](https://etherscan.io/tx/0xdf1e4dfedc8fed2d609854b5f526499b3aa4fc9d2ca82c9ca620dca81f91b094) with a signed voucher in a transaction the player sent.
- The [item collection](https://etherscan.io/address/0xb2d45d740646f3890fe17536d4a9878d9a80db4a#code) still lets this contract mint; its admin can give another contract the same role.

## Reviewer notes

### Mechanism

claimRewards (SlayToEarnClaimRewards.sol, lines 33-76) hashes the caller, a seed and three item lists, and recovers the 64-byte signature with v 27 and then 28. One result must equal _signerAddress (lines 65-69). It then checks, burns and mints items for msg.sender through the item collection. _signerAddress is written only in the constructor (line 20). The runtime dispatcher has three functions: claimRewards, getSigner and getItemCollection. Under EIP-8151 both recoveries return nothing once the signer has real code, the comparison with the non-zero signer fails, and the call reverts, which also undoes the seed marking at line 44. The amended text does not cover it: the player sends the claim and only the signer's own code can vouch. There is no upgrade path here. The way round is outside this contract: the item collection's admin 0xf4e2d80d3dc4d95a5a806349d81de1b615cea5d5 can grant the minting role to a new claim contract, or mint items itself. The source comment asks for a new key at each redeployment, because the used seeds are not carried over. The signed path is live at the block: there is no pause or deadline in claimRewards, the signer has no code and this contract holds the minting role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claimRewards has none (lines 33-76).
- Ruled out: a setter, an owner or an upgrade: the dispatcher has three functions and none writes the signer; the contract is not a proxy.
- Ruled out: a direct call without a signature: the player has none here. An account with the collection's minting role can mint to a player; the collection's admin holds that role at the block.
- Ruled out: a closed path: no pause, deadline or cap in claimRewards, and the minting role is held at the block, so the path is open. It looks unused: over a hundred claims came in the 2,000 blocks after deployment in May 2022 and none in the last 2,000 blocks to the pinned block. The date of the last claim was not established.
- Ruled out: an unset signer: getSigner returns a non-zero address without code at the block.
- Ruled out: a fixed gas amount: the recovery is Solidity's built-in ecrecover, which forwards the remaining gas.
- Ruled out: a voucher another party already acted on (rated issue): the voucher is checked in the one call that uses it. Whether players give something up off chain before they receive a voucher is not known from the chain.
- Ruled out: production use: the collection's metadata address is a staging host of slaytoearn.io at the block, so this may be a test deployment on mainnet. Several accounts claimed through it in May 2022.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
