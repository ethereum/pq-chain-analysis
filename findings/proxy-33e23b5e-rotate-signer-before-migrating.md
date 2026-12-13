---
id: proxy-33e23b5e-rotate-signer-before-migrating
format: 2
title: Account's user keys stop signing transfers once they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user key moves to real code; a Config admin can first add a new key the user signs.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  name: Proxy
  code: bytecode
  code_url: https://etherscan.io/address/0x33e23b5e4c396fc945220a54624fd5b9adc20e22#code
  proxy_of: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  copies: 12
  family: 1f654935e2a467d6c9992012af6476a2
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have a Config admin send addUser for a new key, signed by a current user key, before that key's account
  takes real code.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  slot: 0
  is: '0x000000000000000000000000e64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  says: the proxy's master copy in slot 0 is 0xe64d...8b53
  for:
  - proxy_of
- id: impl
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  fn: implementation()(address)
  is: '0xe64dc5F7F9068C9B385154f2F9a4038f5DA38b53'
  says: the proxy reports 0xe64d...8b53 as its implementation
  for:
  - evidence-1
  - proxy_of
- id: init
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  fn: isInitialized()(bool)
  is: 'true'
  says: the account is initialized
  for:
  - notes
- id: sel-transfer
  selector: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  fn: transferByUser(address,address,uint256,uint256,bytes)
  says: the master has transferByUser
  for:
  - evidence-1
  - what
- id: sel-add
  selector: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  fn: addUser(address,uint256,bytes)
  says: the master has addUser
  for:
  - action
  - evidence-1
  - justification
- id: txt-transfer
  bytecode: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  has: 4163636f756e743a3a7472616e73666572427955736572
  says: the master carries the 'Account::transferByUser' label
  for:
  - what
- id: txt-add
  bytecode: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  has: 4163636f756e743a3a61646455736572
  says: the master carries the 'Account::addUser' label
  for:
  - action
  - justification
- id: txt-header
  bytecode: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the master hashes with the signed-message header before recovering
  for:
  - evidence-1
- id: ecrecover-call
  bytecode: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the master calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: add-isuser
  bytecode: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  has: 5b600160a060020a03811660009081526002602052604090205490955060ff16151561102c
  says: after recovery, addUser looks the signer up in the user mapping (slot 2) and branches to the unauthorized-signer
    error when it is not a user
  for:
  - action
  - justification
- id: tbu-isuser
  bytecode: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  has: 5349474e45525f4e4f545f415554484f52495a45445f574954485f4143434f55
  says: the master carries the SIGNER_NOT_AUTHORIZED_WITH_ACCOUNT error text for a signer that is not a user
  for:
  - whose
- id: no-1271
  selector: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the master never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the master has no legacy ERC-1271 call either
  for:
  - what
- id: transfer-gate
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  data: '0x0b94a945000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ADMIN_ACCOUNT
  says: transferByUser from an address that is not a Config admin reverts
  for:
  - evidence-1
  - what
- id: add-gate
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  data: '0x6a44f65f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ADMIN_ACCOUNT
  says: addUser from an address that is not a Config admin reverts
  for:
  - action
  - evidence-1
  - justification
- id: handler-gate
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  data: '0x93ef43df000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Account::_ INVALID_ACC_HANDLER
  says: transferBySystem reverts unless an account handler sends it
  for:
  - what
- id: config
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  fn: config()(address)
  is: '0x431F429035a1e3059d5c6a9a83208c6D3143D925'
  says: the account uses Config 0x431f...d925
  for:
  - notes
- id: users
  call: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  fn: getAllUsers()(address[])
  is:
  - '0x1A552039C127ed8536F9F6351621e60fC2794566'
  - '0x4dA2e85D64bEcE663CCaB06E89B970b6b077f22F'
  says: the account has two user keys
  for:
  - evidence-2
  - what
  - whose
- id: user1-code
  code: '0x1a552039c127ed8536f9f6351621e60fc2794566'
  is: empty
  says: the first user key's address has no code
  for:
  - evidence-2
- id: user2-code
  code: '0x4da2e85d64bece663ccab06e89b970b6b077f22f'
  is: empty
  says: the second user key's address has no code
  for:
  - evidence-2
- id: admin-valid
  call: '0x431f429035a1e3059d5c6a9a83208c6d3143d925'
  fn: isAdminValid(address)(bool)
  args:
  - '0x3E990e787a88cD4426fB3AF9B90DD1D951E2cb87'
  is: 'true'
  says: 0x3e99...cb87 is a valid admin of the account's Config
  for:
  - action
  - justification
- id: admin-eoa
  code: '0x3e990e787a88cd4426fb3af9b90dd1d951e2cb87'
  is: empty
  says: that admin has no code, so it can still send transactions
  for:
  - action
  - justification
- id: guard
  call: '0xde4a88ef731cc55450c76e9307a64e94146006f7'
  fn: canCall(address,address,bytes4)(bool)
  args:
  - '0x3E990e787a88cD4426fB3AF9B90DD1D951E2cb87'
  - '0x431F429035a1e3059d5c6a9a83208c6D3143D925'
  - '0xc7276e92'
  is: 'true'
  says: the Config's authority lets admin 0x3e99...cb87 call setAccountHandler
  for:
  - notes
- id: relay-tx
  tx: '0xd8ef686988797c376e9555941c44162fbe50ed32b983cc1115777b181d416fa7'
  to: '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  ok: true
  says: a Config admin sent this account a successful transaction
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33e23b5e4c396fc945220a54624fd5b9adc20e22'
  is: '1000000000000'
  says: the account holds 0.000001 WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33e23b5e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Nuo-style account proxy (unverified master 0xe64dc5f7): transferByUser, addUser, changeImpl and
    removeUser check the ECDSA-recovered signer against the stored user keys, relayed by a Config admin, with no
    ERC-1271 path; a relayed signed addUser can install a new key first. INFORMATIONAL PQ-17 notice, not LOW. Bytecode
    evidence, so a candidate. Refuter agreed (upgradeability left not established).'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: master bytecode has transferByUser/addUser, ecrecover call with all gas, isUser lookup, no 1271; node: both users have no code, admin gate reverts for non-admins, admin 0x3e99 valid"
  claims: "a74aba4133cbc7e3ec75d9b955dc38dc9c2bcf493bcdceda0ada3ff3189fb151"
related: []
---

## What happens

This account moves its tokens when a Config admin relays a transfer signed by one of its two user keys, or when an account handler calls it unsigned. A user key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds 0.000001 WETH.

## Evidence

- The [account code](https://etherscan.io/address/0xe64dc5f7f9068c9b385154f2f9a4038f5da38b53#code) recovers the signer with ecrecover in transferByUser and addUser, and needs a Config admin as sender.
- The [account](https://etherscan.io/address/0x33e23b5e4c396fc945220a54624fd5b9adc20e22#readProxyContract) has two user keys, both addresses without code.

## Reviewer notes

### Mechanism

The address is a verified Proxy that delegatecalls every call, with all gas, to the master in slot 0, 0xe64d...8b53 (unverified; judged from its disassembly and error texts). addUser 0x6a44f65f reverts unless the new user is not yet a user, the account is initialized and Config 0x431f...d925 says isAdminValid(msg.sender) (else 'Account::_ INVALID_ADMIN_ACCOUNT'); it hashes the ADD_USER action with the signed-message header, skips a hash already used (actionCompleted, slot 3), recovers the signer by calling the ecrecover precompile (address 1, all gas, at 0x24e4-0x2500), and adds the user only if isUser[signer] (slot 2, at 0x0f84-0x0fa6); otherwise it logs SIGNER_NOT_AUTHORIZED_WITH_ACCOUNT and returns. transferByUser, removeUser and changeImpl carry the same admin gate and texts. transferBySystem 0x93ef43df moves tokens without a signature when a Config account handler sends it (else 'Account::_ INVALID_ACC_HANDLER'). At the block: users 0x1a55...4566 (no code, nonce 0) and 0x4da2...f22f (no code, nonce 733), 7 Config admins, admin 0x3e99...cb87 valid with no code, 0.000001 WETH and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for a user with code: neither 0x1626ba7e nor 0x20c13b0b is in the master's code.
- Ruled out: fixed gas on the recovery: the ecrecover call forwards all remaining gas (GAS before CALL at 0x24ff), and the dossier lists no replays.
- Ruled out: unused implementation: this address is an initialized account proxy (isInitialized true) with its own two users; a Config admin sent it a successful transaction in 2019 (tx 0xd8ef6869...).
- Ruled out: a direct call by a user: transferByUser and addUser revert for a sender that is not a Config admin.
- Ruled out: funds locked after a migration: transferBySystem moves tokens unsigned for a Config account handler, and the DSGuard authority of the Config lets admin 0x3e99...cb87 call setAccountHandler.
- Ruled out: other copies: 11 other addresses share the code family; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
