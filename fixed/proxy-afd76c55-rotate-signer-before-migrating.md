---
id: proxy-afd76c55-rotate-signer-before-migrating
format: 2
title: Account's user can't sign token transfers once its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the user key moves to real code; an admin can first add a new key the user signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  name: Proxy
  label: 'created by Nuo Network: Account Factory v2'
  code: bytecode
  code_url: https://etherscan.io/address/0xd1eb703dc966d67236fd94a66ab87fb9aeff092c#code
  proxy_of: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  copies: 2702
  family: 5b1bfd640dabed0beacce4c09914fcee
value:
  usd: 22091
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
  storage: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  slot: 0
  is: '0x000000000000000000000000d1eb703dc966d67236fd94a66ab87fb9aeff092c'
  says: the proxy's master copy in slot 0 is 0xd1eb...092c
  for:
  - proxy_of
- id: impl-fn
  call: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  fn: implementation()(address)
  is: '0xD1EB703dC966D67236fD94a66aB87Fb9AEFf092c'
  says: the proxy reports 0xd1eb...092c as its implementation
  for:
  - evidence-1
  - proxy_of
- id: sel-transfer
  selector: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  fn: transferByUser(address,address,uint256,uint256,bytes)
  says: the master has transferByUser
  for:
  - evidence-1
  - justification
  - what
- id: sel-add
  selector: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  fn: addUser(address,uint256,bytes)
  says: the master has addUser
  for:
  - action
  - evidence-1
  - justification
- id: txt-transfer
  bytecode: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  has: 4163636f756e743a3a7472616e73666572427955736572
  says: the master carries the 'Account::transferByUser' label
  for:
  - what
- id: txt-add
  bytecode: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  has: 4163636f756e743a3a61646455736572
  says: the master carries the 'Account::addUser' label
  for:
  - action
- id: txt-header
  bytecode: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the master hashes with the signed-message header before recovering
  for:
  - evidence-1
  - what
- id: txt-signer-err
  bytecode: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  has: 5349474e45525f4e4f545f415554484f52495a45445f574954485f4143434f55
  says: the master carries the SIGNER_NOT_AUTHORIZED_WITH_ACCOUNT error text
  for:
  - justification
  - what
- id: no-1271
  selector: '0xd1eb703dc966d67236fd94a66ab87fb9aeff092c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the master never asks a signer through ERC-1271
  for:
  - what
- id: transfer-gate
  call: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  data: '0x0b94a945000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ADMIN_ACCOUNT
  says: transferByUser from an address that is not a Config admin reverts
  for:
  - evidence-1
  - what
- id: add-gate
  call: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  data: '0x6a44f65f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ADMIN_ACCOUNT
  says: addUser from an address that is not a Config admin reverts
  for:
  - action
  - evidence-1
  - justification
- id: handler-gate
  call: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  data: '0x93ef43df000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ACC_HANDLER
  says: transferBySystem reverts unless an account handler sends it
  for:
  - what
- id: config
  call: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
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
- id: users
  call: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  fn: getAllUsers()(address[])
  is:
  - '0x13Dc08f5Ddbcbfdf6EBc04C909C3052A2aA7A111'
  says: the account has one user key, 0x13dc...a111
  for:
  - evidence-2
  - what
  - whose
- id: user-eoa
  code: '0x13dc08f5ddbcbfdf6ebc04c909c3052a2aa7a111'
  is: empty
  says: the user key has no code at the block
  for:
  - evidence-2
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  is: 12241980471955809007
  says: the account holds 12.24 WETH
  for:
  - evidence-2
  - what
  - whose
- id: tx-2019
  tx: '0x4927de4d9fbe226801371a05d5a747c27eb596238b296ac79cbc83e539591ac6'
  to: '0xafd76c55ff82fb73f60855730ca37eddd6446ec7'
  ok: true
  says: a 2019 transaction to this account succeeded (a transferByUser sent by an admin)
  for:
  - notes
- id: auth-slot
  storage: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  slot: 0
  is: '0x000000000000000000000000de4a88ef731cc55450c76e9307a64e94146006f7'
  says: the Config's DSAuth authority is DSGuard 0xde4a...06f7
  for:
  - what
- id: cfg-owner
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the Config's owner is zero, so only the authority grants access
  for:
  - what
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
  - what
- id: sel-set-handler
  selector: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: setAccountHandler(address,bool)
  says: the Config has setAccountHandler
  for:
  - what
- id: dead-cannot
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  data: '0xc7276e92000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: DSAuth::_ SENDER_NOT_AUTHORIZED
  says: setAccountHandler from a sender the authority does not permit reverts
  for:
  - what
- id: appointer-eoa
  code: '0x3e990e787a88cd4426fb3af9b90dd1d951e2cb87'
  is: empty
  says: 0x3e99...cb87 has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-afd76c55, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: tokens also leave without any user signature via transferBySystem from a Config account
    handler, which the operator (DSGuard owner EOA 0x3e99...cb87) can appoint; the card should say the user''s signature
    is needed only for transferByUser and that the operator can still move the funds after a migration (the card
    was edited after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: In-use Nuo account proxy (12.24 WETH): transferByUser needs the user key''s ECDSA signature, and
    a Config admin can replace the key with addUser first, so the issue is rotate-signer-before-migrating, INFORMATIONAL
    PQ-17, not signer-upgrade-only HIGH. The refuter objected that tokens also leave through transferBySystem, called
    by an account handler with no user signature, and that 0x3e99…cb87 may call setAccountHandler through the Config''s
    DSGuard. The author confirmed both on the node, rewrote What happens, added six checks, and resubmitted. Impact
    is liveness. Account code is unverified, so the card stays a candidate.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the proxy runs master 0xd1eb\u2026092c; transferByUser and addUser need a Config admin and recover the user key; transferBySystem needs an account handler; DSGuard lets 0x3e99\u2026cb87 call setAccountHandler; the user key has no code; the account holds 12.24 WETH. No other card covers this address."
  claims: "819152e6d03376dbdf616860afdc054f353dad3161d185b41b123c3cccf6864c"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only contract.code changed: the proxy at this address is verified (Proxy), as the tool reads; its master stays unverified and the card's open question about it keeps it a candidate. Every check passes on the node and backs the card's claims."
  claims: "15b29712bf4d6e5faa04e0a7e814cb674997c7cd4fe426a3ec4b8f62c5b2bc76"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of '0xd1eb703, not verified on Sourcify or Blockscout (#1114)"
  claims: "8939315f380202d3b9da4de51e2210ae209f65b83abe3ba63b68dccadc8ed205"
related: []
---

## What happens

This account sends its tokens when an admin submits a transfer its user key signs, or when an account handler calls it unsigned. One operator key can appoint handlers. If that key's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. It holds 12.24 WETH.

## Evidence

- The [account code](https://etherscan.io/address/0xd1eb703dc966d67236fd94a66ab87fb9aeff092c#code) recovers the signer with ecrecover in transferByUser and addUser, and needs a Config admin as sender.
- The [account](https://etherscan.io/address/0xafd76c55ff82fb73f60855730ca37eddd6446ec7#readContract) has one user key, an address without code, and holds 12.24 WETH.

## Reviewer notes

### Mechanism

The address is a Proxy (verified) that delegates every call to the master in slot 0, 0xd1eb...092c (unverified; judged from a heimdall decompile of the bytecode read at the block). transferByUser(address,address,uint256,uint256,bytes) 0x0b94a945 calls Config.isAdminValid(msg.sender) (reverts 'Account::_ INVALID_ADMIN_ACCOUNT'), hashes the action with the signed-message header, ecrecovers a 65-byte signature and transfers only when the recovered address is a user (else logs SIGNER_NOT_AUTHORIZED_WITH_ACCOUNT). addUser 0x6a44f65f and removeUser 0xb91ab1a6 follow the same gate and signature check and change the stored users. changeImpl 0x792280c3 does the same and calls changeMasterCopy, which only the account itself can call. transferBySystem 0x93ef43df moves tokens to any address without a signature when an account handler of the Config sends it. The Config's owner is zero, but its DSAuth authority (slot 0) is DSGuard 0xde4a...06f7, whose canCall lets 0x3e99...cb87 (an address without code, also a Config admin) call setAccountHandler; a sender without that permission reverts DSAuth::_ SENDER_NOT_AUTHORIZED. So the tokens stay movable after a migration, through a handler that key appoints. At the block: config() = 0x431f...d925 with 7 admins and admin control on; the only user is 0x13dc...a111, an address without code; 12.24 WETH held, no ETH. Tx 0x4927de4d... (block 8,229,114, sent by admin 0x681d...a28b) was a successful transferByUser to the user.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,702 addresses run this code.
- Ruled out: signer-upgrade-only: the stored user keys change through addUser and removeUser, not only through a code change; the row's root issue is rotate-signer-before-migrating.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the master's code.
- Ruled out: unused implementation: this address is an initialized account proxy with its own user and holdings, not the master.
- Ruled out: breaks by itself: no replay or fixed gas on the recovery is recorded for this code (scan ec_gas_const null, no replays).
- Ruled out: other copies: about 2,700 account proxies run the same master with their own users; this card covers this address only.
- Ruled out: a direct path for the user: transferByUser, addUser and changeImpl revert unless a Config admin sends them. transferBySystem is a second exit with no user signature, open to account handlers that 0x3e99...cb87 can appoint, so the funds are not locked if the user key takes real code; impact is liveness.

### Questions

- Whether the unverified master 0xd1eb703dc966d67236fd94a66ab87fb9aeff092c requires the recovered signer to be a current user in transferByUser and addUser, as the decompile and its error texts suggest; no verified source shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: code fix, #1114.
