---
id: contract-1ecdb32e-own-signature-only-exit
format: 2
title: Order holders lose signed order transfers once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: No order moved since the upgrade; breaks only if an order party takes real code, and the admin can
  grant it the role.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  label: 'Whales Market: Markets'
  code: decompiled
  code_url: code/0x8011caa7ccb26d3061679c354a0c99a275d2a057c089ad3cf3edbd078f98d6a9.sol
  proxy_of: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  copies: 2
  family: 4af46768fd13a396a0c0c3cf2ee5092d
  upgradeable: 'yes'
  admin: '0xeb5e772919661f455619a4cabd9b2b64715505e6'
value:
  usd: 291532
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell order holders to transfer orders before migrating, or grant a migrated holder TRANSFERABLE_ROLE to
  transfer directly.
evidence_level: bytecode
checks:
- id: sig-gate
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 5b600080516020615bc3833981519152610ac581613e3f56
  says: 0x012fe806 first requires the caller to hold the role whose id sits at code offset 0x5bc3, then runs routine
    0x3e49
  for:
  - evidence-1
  - what
- id: batch-gate
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 5b611de4613df5565b600080516020615bc3833981519152611dfc81613e3f56
  says: the batch form 0x61ac7433 requires the same role
  for:
  - evidence-1
  - what
- id: batch-call
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 5b6020026020010151613e49565b50600101
  says: the batch form calls the signed-transfer routine 0x3e49 for each order
  for:
  - what
- id: role-const
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398
  says: the role id stored in the code is 0x9b0c...0398
  for:
  - evidence-1
  - what
- id: role-name
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  fn: TRANSFERABLE_ROLE()(bytes32)
  is: '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  says: that role id is TRANSFERABLE_ROLE
  for:
  - what
- id: party
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 85613e7f5760028101546001600160a01b0316613e8e565b60038101546001600160a01b0316
  says: the routine reads the order's seller (field 2) or buyer (field 3), chosen by the isBuyer argument
  for:
  - evidence-1
  - what
  - whose
- id: msg
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 46608984015233901b1660a9820152
  says: the signed message includes the chain id and the caller's address
  for:
  - notes
- id: cmp
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 5b9050866001600160a01b0316816001600160a01b031614613fc55760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address must equal that party, else the call reverts with 'Invalid signature'
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: rec-gas
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: order
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  data: '0xa85c38ef0000000000000000000000000000000000000000000000000000000000003ccb'
  is: '0x0000000000000000000000000000000000000000000000000000000000003b4f00000000000000000000000000000000000000000000000000000000bebc2000000000000000000000000000d2f297d6823699359817fca58b4c46cf09e465a8000000000000000000000000cfb7de7229b1c5f2d4f3b560c8ee77ad9fc6753e0000000000000000000000000000000000000000000000000000000000000001'
  says: order 15563 has seller 0xd2f297d6823699359817fca58b4c46cf09e465a8 and buyer 0xcfb7de7229b1c5f2d4f3b560c8ee77ad9fc6753e
  for:
  - whose
- id: sim-relayer
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  data: '0x012fe8060000000000000000000000000000000000000000000000000000000000003ccb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x74ad3f2336753b224b6cf11c5880afa1698c2a85'
  reverts_with: Invalid signature
  says: from a role holder, a valid signature by another key for order 15563's buyer side reverts with 'Invalid
    signature'
  for:
  - evidence-1
- id: sim-other
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  data: '0x012fe8060000000000000000000000000000000000000000000000000000000000003ccb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a01fd9343bce99b2865d4f63e8ece20ca5b741772ead1069e28cc878bf52015f4b8b089c65f5f24b8ca8d3a987c2392a4ea7b379c457f85d7b91cab609d39c441c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xe2517d3f00000000000000000000000000000000000000000000000000000000000000029b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  says: from an address without the role the signed transfer reverts with AccessControlUnauthorizedAccount
  for:
  - evidence-1
- id: direct-gate
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 615bc383398151915261175c81613e3f56
  says: the direct transfer 0x236e786f also requires TRANSFERABLE_ROLE
  for:
  - action
  - justification
  - what
- id: direct-buyer-eq
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 5060038101546001600160a01b0316338114
  says: the direct transfer then requires the caller to be the order's buyer (field 3)
  for:
  - action
  - justification
  - what
- id: direct-seller-eq
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 5060028101546001600160a01b0316338114
  says: or, for the seller side, the order's seller (field 2)
  for:
  - action
- id: direct-buyer
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  data: '0x236e786f0000000000000000000000000000000000000000000000000000000000003ccb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xcfb7de7229b1c5f2d4f3b560c8ee77ad9fc6753e'
  reverts_with: '0xe2517d3f000000000000000000000000cfb7de7229b1c5f2d4f3b560c8ee77ad9fc6753e9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  says: 'order 15563''s buyer calling the direct transfer reverts: it lacks TRANSFERABLE_ROLE'
  for:
  - what
- id: holder
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  - '0x74ad3f2336753b224b6cf11c5880afa1698c2a85'
  is: 'true'
  says: 0x74ad3f2336753b224b6cf11c5880afa1698c2a85 holds TRANSFERABLE_ROLE
  for:
  - what
- id: holder-code
  code: '0x74ad3f2336753b224b6cf11c5880afa1698c2a85'
  is: contract
  says: that role holder is a contract
  for:
  - notes
- id: holder-impl
  storage: '0x74ad3f2336753b224b6cf11c5880afa1698c2a85'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000018e733cb6b397e13916345af38d439af38c2767b'
  says: the role holder is an EIP-1967 proxy of 0x18e733cb6b397e13916345af38d439af38c2767b
  for:
  - notes
- id: holder-no-sig
  bytecode: '0x18e733cb6b397e13916345af38d439af38c2767b'
  has: 012fe806
  absent: true
  says: the role holder's code holds no selector of the signed transfer
  for:
  - notes
- id: holder-no-batch
  bytecode: '0x18e733cb6b397e13916345af38d439af38c2767b'
  has: 61ac7433
  absent: true
  says: nor of its batch form
  for:
  - notes
- id: holder-direct
  bytecode: '0x18e733cb6b397e13916345af38d439af38c2767b'
  has: 236e786f
  says: the role holder's code holds the direct transfer's selector
  for:
  - notes
- id: grant-tx
  tx: '0x000760239fe4176b70ad332ef4c251b00d4b8fcf02a15c6cabb8ffd41e6ac6bb'
  to: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  ok: true
  says: the admin granted TRANSFERABLE_ROLE to 0x74ad3f2336753b224b6cf11c5880afa1698c2a85 in a successful transaction
    at block 26,044,300
  for:
  - notes
- id: role-admin
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers TRANSFERABLE_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: admin-role
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x914b776bf3c8915fd47fd31b960f5f3990aa35b3'
  is: 'true'
  says: 0x914b776bf3c8915fd47fd31b960f5f3990aa35b3 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
- id: grant-sim
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  data: '0x2f2ff15d9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c2510303980000000000000000000000001111111111111111111111111111111111111111'
  from: '0x914b776bf3c8915fd47fd31b960f5f3990aa35b3'
  is: 0x
  says: the admin can grant TRANSFERABLE_ROLE to a new account at the block
  for:
  - action
  - evidence-3
  - justification
- id: admin-code
  code: '0x914b776bf3c8915fd47fd31b960f5f3990aa35b3'
  is: delegation
  says: the admin is an account with an EIP-7702 delegation
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0x914b776bf3c8915fd47fd31b960f5f3990aa35b3'
  is: 220
  says: the admin has nonce 220
  for:
  - evidence-3
- id: pa-admin
  call: '0xeb5e772919661f455619a4cabd9b2b64715505e6'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  is: '0xeb5e772919661f455619a4cabd9b2b64715505e6'
  says: the ProxyAdmin 0xeb5e772919661f455619a4cabd9b2b64715505e6 administers this proxy
  for:
  - evidence-3
- id: pa-owner
  call: '0xeb5e772919661f455619a4cabd9b2b64715505e6'
  fn: owner()(address)
  is: '0x914B776bf3C8915FD47Fd31B960F5F3990AA35B3'
  says: the same admin owns the ProxyAdmin
  for:
  - evidence-3
- id: eth-send
  bytecode: '0x623620b3eff4e1a30e9f1154f88198ab26952eeb'
  has: 83038185875af1
  says: ETH payouts are CALLs given all remaining gas, not 2,300-gas transfers
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  is: '11063737829135294582'
  says: this proxy holds 11.063737829135294582 ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  is: '262997255096'
  says: this proxy holds 262,997.255096 USDC
  for:
  - notes
- id: deployed-before
  code: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  is: empty
  at: 19068892
  says: the proxy had no code at block 19,068,892
  for:
  - notes
- id: deployed
  code: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  is: contract
  at: 19068893
  says: the proxy has code from block 19,068,893
  for:
  - notes
- id: rg-ee
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  from: 19068893
  count: 2
  has: ee8c39e57c23f4024525d21e5ad0534040b8f901
  says: TRANSFERABLE_ROLE was granted twice since deployment, once to 0xee8c39e57c23f4024525d21e5ad0534040b8f901
  for:
  - what
- id: rg-74
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  from: 19068893
  count: 2
  has: 74ad3f2336753b224b6cf11c5880afa1698c2a85
  says: the other grant went to 0x74ad3f2336753b224b6cf11c5880afa1698c2a85
  for:
  - what
- id: rr
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  topics:
  - '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  from: 19068893
  count: 0
  says: TRANSFERABLE_ROLE was never revoked
  for:
  - what
- id: holder-ee
  call: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9b0c100e187fc3e654379cac1d31c98afa306295ab84ca1e0c5bf9c251030398'
  - '0xee8c39e57c23f4024525d21e5ad0534040b8f901'
  is: 'true'
  says: 0xee8c39e57c23f4024525d21e5ad0534040b8f901 holds TRANSFERABLE_ROLE
  for:
  - evidence-2
  - what
- id: ee-code
  code: '0xee8c39e57c23f4024525d21e5ad0534040b8f901'
  is: contract
  says: that role holder is a contract
  for:
  - evidence-2
- id: ee-impl
  storage: '0xee8c39e57c23f4024525d21e5ad0534040b8f901'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b40035f454ae83849ad8396b376b8e727f73c94b'
  says: it is an EIP-1967 proxy of 0xb40035f454ae83849ad8396b376b8e727f73c94b
  for:
  - evidence-2
- id: ee-market
  storage: '0xee8c39e57c23f4024525d21e5ad0534040b8f901'
  slot: '0x0'
  is: '0x0000000000000000000000001ecdb32e59e948c010a189a0798c674a2d0c6603'
  says: its slot 0 holds this proxy's address
  for:
  - evidence-2
- id: ee-signed
  bytecode: '0xb40035f454ae83849ad8396b376b8e727f73c94b'
  has: 5b6000548551602087015160a08801516040516297f40360e11b81526001600160a01b039094169363012fe80693611be393909230928b919060040161367e56
  says: its code calls 0x012fe806 on the address in slot 0, naming its own address (ADDRESS) as the new holder
  for:
  - evidence-2
- id: ee-direct
  bytecode: '0xb40035f454ae83849ad8396b376b8e727f73c94b'
  has: 63236e786f
  says: its code also builds calls to the direct transfer 0x236e786f
  for:
  - notes
- id: up-count
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 19068893
  count: 15
  says: the proxy has been upgraded 15 times
  for:
  - notes
- id: up-last
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 26044286
  count: 1
  has: 623620b3eff4e1a30e9f1154f88198ab26952eeb
  says: at block 26,044,286 an upgrade installed 0x623620b3eff4e1a30e9f1154f88198ab26952eeb, the implementation
    in the slot today
  to: 26044286
  for:
  - what
- id: to-none
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0xffb0cae73c1d6a79c81bdaa7de126a1746c06fdd17fa29bf907baf7bfa8ecaf5'
  from: 26044286
  count: 0
  says: no TransferOrder event since the current implementation was installed
  for:
  - what
- id: to-before
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0xffb0cae73c1d6a79c81bdaa7de126a1746c06fdd17fa29bf907baf7bfa8ecaf5'
  from: 19068893
  to: 26044286
  count: 6346
  says: 6,346 TransferOrder events under earlier implementations
  for:
  - notes
- id: to-into-ee
  logs: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  topic: '0xffb0cae73c1d6a79c81bdaa7de126a1746c06fdd17fa29bf907baf7bfa8ecaf5'
  from: 25611068
  to: 25611068
  count: 1
  has: 000000000000000000000000ee8c39e57c23f4024525d21e5ad0534040b8f901
  says: at block 25,611,068 an order slot was moved to 0xee8c39e57c23f4024525d21e5ad0534040b8f901
  for:
  - notes
- id: tx-into-ee
  tx: '0x36ab2291c0f9acee3203dd5569cc494d79ba149cbc64e972bad2ff5d66dadb47'
  to: '0xee8c39e57c23f4024525d21e5ad0534040b8f901'
  ok: true
  says: that transfer came in a successful transaction sent to 0xee8c39e57c23f4024525d21e5ad0534040b8f901
  for:
  - notes
- id: impl-slot
  storage: '0x1ecdb32e59e948c010a189a0798c674a2d0c6603'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000623620b3eff4e1a30e9f1154f88198ab26952eeb'
  says: the proxy's implementation slot holds 0x623620b3eff4e1a30e9f1154f88198ab26952eeb
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1ecdb32e, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Dormant since the upgrade'' is false; the market ran a successful settlement
    by order 15563''s seller at block 26,182,303 (tx 0x4ddc…0d00), after the upgrade at 26,044,286, and the header
    shows 11 transactions in 90 days. It should say ''No order has been transferred since the upgrade at 26,044,286;
    breaks only if an order party''s account takes real code, and the admin can grant it the role.'' (the card was
    edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified order market proxy (impl 0x6236...2eeb, bytecode). Moved rotate-signer (PQ-17, LOW) ->
    own-signature-only-exit, INFORMATIONAL PQ-16, liveness: the signed order transfer (0x012fe806/0x61ac7433), callable
    only by a TRANSFERABLE_ROLE holder, recovers and compares with the order''s own buyer or seller, not a stored
    key; the party has no direct route; no ERC-1271. Reader''s scans: role granted to two contracts (0xee8c...f901
    at 23,261,871, the one passing user signatures; 0x74ad...2a85 at 26,044,300), never revoked; 6,346 TransferOrder
    logs 22,728,471-25,669,565, none since the current implementation''s install at 26,044,286, though the market
    is still used. Refuter objected only to ''Dormant since the upgrade'' in the justification; the reader narrowed
    it to order moves and resubmitted ACCEPTED.'
related: []
---

## What happens

A TRANSFERABLE_ROLE holder moves an order's buyer or seller slot on that party's ECDSA signature; a party without the role cannot move it itself. No order has moved under the current code; two contracts hold the role. A party with real code stops counting; an EIP-7702 delegation still does.

## Evidence

- [0x012fe806 and 0x61ac7433](https://etherscan.io/address/0x623620b3eff4e1a30e9f1154f88198ab26952eeb#code) need TRANSFERABLE_ROLE and revert 'Invalid signature' unless the order's party signed.
- [Role holder 0xee8c39e57c23f4024525d21e5ad0534040b8f901](https://etherscan.io/address/0xb40035f454ae83849ad8396b376b8e727f73c94b#code) has code that calls 0x012fe806 here, naming itself as the new holder.
- [The admin](https://etherscan.io/address/0x914b776bf3c8915fd47fd31b960f5f3990aa35b3) holds DEFAULT_ADMIN_ROLE, which administers TRANSFERABLE_ROLE, and owns the ProxyAdmin; it has nonce 220.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. 0x012fe806(orderId, to, isBuyer, deadline, signature) and its batch 0x61ac7433 are onlyRole(TRANSFERABLE_ROLE), then run routine 0x3e49: it reads the order's seller (field 2) or buyer (field 3) and its transferNonces entry, hashes (this, orderId, to, isBuyer, deadline, chainid, msg.sender, nonce) with the signed-message prefix, recovers it (address 1, all gas) and reverts 'Invalid signature' unless it equals the party, then writes the new address into the slot. The direct transfer 0x236e786f is also onlyRole(TRANSFERABLE_ROLE) and requires msg.sender to be the party. DEFAULT_ADMIN_ROLE administers the role; its holder 0x914b776b...35b3 owns the ProxyAdmin and can grant the role (simulated). Settlement and cancel check msg.sender, not a signature. Logs: TRANSFERABLE_ROLE granted to 0xee8c39e5...f901 (block 23,261,871) and 0x74ad3f23...2a85 (26,044,300), never revoked; 15 upgrades, the last at 26,044,286; 6,346 TransferOrder events before it, none after. 0xee8c's implementation 0xb40035f4...c94b calls 0x012fe806 on this proxy (its slot 0) with itself as the new holder; the signature it passes is checked here against the order's party. Whether its real transactions (0x3f442a42) took the signed route is not established. 0x74ad's code holds only the direct transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the implementation holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A direct twin: 0x236e786f also needs TRANSFERABLE_ROLE, which order 15563's buyer lacks.
- Ruled out: The filed card (PQ-17, LOW) took the role for a signer key; the role holder is the caller and the signer is the order's own party, so this is an INFORMATIONAL own-signature notice.
- Ruled out: A 2,300-gas exit: ETH payouts are CALLs with all remaining gas.
- Ruled out: Use under the current code: no TransferOrder since block 26,044,286; the last order moved into 0xee8c39e5...f901 at 25,611,068 in a transaction sent to it, under an earlier implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
