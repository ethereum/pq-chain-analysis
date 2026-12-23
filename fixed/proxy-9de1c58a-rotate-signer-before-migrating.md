---
id: proxy-9de1c58a-rotate-signer-before-migrating
format: 2
title: Account's user key stops signing transfers once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the user key moves to real code; a Config admin can first add a new key the user signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  name: Proxy
  label: 'created by Nuo Network: Account Factory'
  code: verified
  code_url: https://etherscan.io/address/0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6#code
  copies: 222
  family: df72af5ad91e0ab1d9449dd5ad1458b9
value:
  usd: 1893
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have a Config admin send addUser for a new key, signed by the user's current key, before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  slot: 0
  is: '0x00000000000000000000000017e575b719b043d33d93fe9445b0f8df0598ac67'
  says: the proxy's master copy in slot 0 is 0x17e5...ac67
  for:
  - notes
- id: impl-fn
  call: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  fn: implementation()(address)
  is: '0x17E575b719B043d33D93FE9445b0F8df0598Ac67'
  says: the proxy reports 0x17e5...ac67 as its implementation
  for:
  - evidence-1
- id: sel-transfer
  selector: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  fn: transferByUser(address,address,uint256,uint256,bytes)
  says: the master has transferByUser
  for:
  - evidence-1
  - what
- id: sel-add
  selector: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  fn: addUser(address,uint256,bytes)
  says: the master has addUser
  for:
  - action
  - evidence-1
  - justification
- id: txt-transfer
  bytecode: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  has: 4163636f756e743a3a7472616e73666572427955736572
  says: the master carries the 'Account::transferByUser' label
  for:
  - what
- id: txt-add
  bytecode: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  has: 4163636f756e743a3a61646455736572
  says: the master carries the 'Account::addUser' label
  for:
  - action
  - justification
- id: txt-header
  bytecode: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the master hashes with the signed-message header before recovering
  for:
  - evidence-1
  - what
- id: ecrecover-call
  bytecode: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the master calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: txt-signer-err
  bytecode: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  has: 5349474e45525f4e4f545f415554484f52495a45445f574954485f4143434f55
  says: the master carries the SIGNER_NOT_AUTHORIZED_WITH_ACCOUNT error text
  for:
  - what
- id: no-1271
  selector: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the master never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x17e575b719b043d33d93fe9445b0f8df0598ac67'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the master has no legacy ERC-1271 call either
  for:
  - what
- id: transfer-gate
  call: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  data: '0x0b94a945000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ADMIN_ACCOUNT
  says: transferByUser from an address that is not a Config admin reverts
  for:
  - evidence-1
  - what
- id: add-gate
  call: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  data: '0x6a44f65f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ADMIN_ACCOUNT
  says: addUser from an address that is not a Config admin reverts
  for:
  - action
  - evidence-1
  - justification
- id: handler-gate
  call: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  data: '0x93ef43df000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ACC_HANDLER
  says: transferBySystem reverts unless an account handler sends it
  for:
  - what
- id: config
  call: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  fn: config()(address)
  is: '0x431F429035a1e3059d5c6a9a83208c6D3143D925'
  says: the account uses Config 0x431f...d925
  for:
  - action
- id: admins
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: getAllAdmins()(address[])
  is:
  - '0x3E990e787a88cD4426fB3AF9B90DD1D951E2cb87'
  - '0x4F29bF61bE2Dc963B8AABFE862a18dE558551424'
  - '0x681D2475Bd0cDAA134Dc5179D95f9ed4B354a28b'
  - '0x8A333C59eAb0Ad608F857A02C3702B910e24493B'
  - '0xB1A019dD9155d2376CB87f3A2e57d00d65B5ADa4'
  - '0x24f392F59DF620024D0437d31e4fEaf74E88d114'
  - '0xb665E606F09dE09CCF90AC5271629ce228B35EBf'
  says: the Config has 7 admins at the block
  for:
  - action
  - justification
- id: admin-control
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: disableAdminControl()(bool)
  is: false
  says: admin control is on, so only listed admins pass the gate
  for:
  - action
  - justification
- id: users
  call: '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  fn: getAllUsers()(address[])
  is:
  - '0x8423C58300d6ED56B5E95Aa42d8328b289E04AC7'
  says: the account has one user key, 0x8423...4ac7
  for:
  - evidence-2
  - whose
- id: user-eoa
  code: '0x8423c58300d6ed56b5e95aa42d8328b289e04ac7'
  is: empty
  says: the user key has no code at the block
  for:
  - evidence-2
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6'
  is: 1049147221808026104
  says: the account holds 1.049 WETH
  for:
  - evidence-2
  - what
  - whose
- id: auth-slot
  storage: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  slot: 0
  is: '0x000000000000000000000000de4a88ef731cc55450c76e9307a64e94146006f7'
  says: the Config's DSAuth authority is DSGuard 0xde4a...06f7
  for:
  - notes
- id: cfg-owner
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the Config's owner is zero, so only the authority grants access
  for:
  - notes
- id: can-call
  call: '0xde4a88ef731cc55450c76e9307a64e94146006f7'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x3e990e787a88cd4426fb3af9b90dd1d951e2cb87'
  - '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  - '0xc7276e92'
  is: true
  says: the DSGuard lets 0x3e99...cb87 call setAccountHandler on the Config
  for:
  - notes
- id: dead-cannot
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  data: '0xc7276e92000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: DSAuth::_ SENDER_NOT_AUTHORIZED
  says: setAccountHandler from a sender the authority does not permit reverts
  for:
  - notes
- id: appointer-eoa
  code: '0x3e990e787a88cd4426fb3af9b90dd1d951e2cb87'
  is: empty
  says: 0x3e99...cb87 has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9de1c58a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: Nuo account proxy, richest (1.049 WETH)
    of the 62 proxies on master 0x17e575b7 and the family''s parent card under the #660 ruling; a Config admin can
    add a new user key signed by the current one, and the account itself cannot be upgraded. The card''s code field
    was corrected to the tool''s reading after verify_card''s first pass; refuter agrees and verify_card accepted
    the corrected card.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle the admin gates, ecrecover, one EOA user and 1.049 WETH; Nuo's published Account.sol shows transferByUser/addUser refuse a recovered signer that is not a user"
  claims: "2cf1f821d5ee6a6bfcd82d165d5074de5dc9b98b728d3413270815baeabb7676"
related: []
---

## What happens

This account sends its tokens when a Config admin submits a transfer its user key signs, or when an account handler calls it unsigned. If the user key's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. It holds 1.05 WETH.

## Evidence

- The [account code](https://etherscan.io/address/0x17e575b719b043d33d93fe9445b0f8df0598ac67#code) recovers the signer with ecrecover in transferByUser and addUser, and needs a Config admin as sender.
- The [account](https://etherscan.io/address/0x9de1c58a7fbd40950eb1b5fd80325e32e8c34be6#readContract) has one user key, an address without code, and holds 1.05 WETH.

## Reviewer notes

### Mechanism

The address is a verified Proxy that delegatecalls every call, with all gas, to the master in slot 0, 0x17e5...ac67 (unverified; judged from its disassembly and error texts at the block). transferByUser 0x0b94a945 requires a Config admin as sender (reverts 'Account::_ INVALID_ADMIN_ACCOUNT'), hashes the action with the signed-message header and calls the ecrecover precompile (PUSH1 0x01 ... GAS CALL at 0x257c, all gas forwarded); a signer that is not a user is reported as SIGNER_NOT_AUTHORIZED_WITH_ACCOUNT. addUser 0x6a44f65f, removeUser 0xb91ab1a6 and changeImpl 0x792280c3 carry the same admin gate and signature check and change the users or the master. transferBySystem 0x93ef43df moves tokens without a signature when a Config account handler sends it (else 'Account::_ INVALID_ACC_HANDLER'). Config 0x431f...d925 has owner zero and DSAuth authority DSGuard 0xde4a...06f7, which lets 0x3e99...cb87 (an address without code, nonce 678, also a Config admin) call setAccountHandler; others revert DSAuth::_ SENDER_NOT_AUTHORIZED. At the block: one user, 0x8423...4ac7 (no code, nonce 0, so it has only signed off chain), 7 Config admins, admin control on, 1.049 WETH and no ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 222 addresses run this code.
- Ruled out: signer-upgrade-only (the row's old issue): the user keys change through addUser and removeUser, sent by a Config admin with the user's signature, not only through a code change.
- Ruled out: an ERC-1271 path for a user with code: neither 0x1626ba7e nor 0x20c13b0b is in the master's code.
- Ruled out: fixed gas on the recovery: the ecrecover call forwards all remaining gas (GAS before CALL at 0x257c), and the dossier lists no replays.
- Ruled out: unused implementation: this address is an initialized account proxy (isInitialized true) with its own user and WETH, not the master.
- Ruled out: funds locked after a migration: transferBySystem moves tokens unsigned for an account handler that 0x3e99...cb87 can appoint, so impact is liveness.
- Ruled out: other copies: 61 other proxies on the same master keep their own users and holdings; this card covers this address only.

### Questions

- Whether the unverified master 0x17e575b719b043d33d93fe9445b0f8df0598ac67 requires the recovered signer to be a current user in transferByUser and addUser, as its error texts suggest; no verified source shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
