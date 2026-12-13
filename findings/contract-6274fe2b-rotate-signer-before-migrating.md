---
id: contract-6274fe2b-rotate-signer-before-migrating
format: 2
title: Hub-signed account stops if its signer key moves to code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to code, and the hub's owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a#code
  proxy_of: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the hub's owner install a new signer before the current signer's key holder moves that account to code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000002270a342162a2c1a186eb6e5e67d6a67d1500c35"
  says: the proxy's EIP-1967 slot names the account code 0x2270a342
  for: [what, notes]
- id: hub-slot
  storage: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  slot: "0x0f316d144a00e04e6022aee201937b9e65bf3af3bbc2cf91d90411ac28105600"
  is: "0x000000000000000000000000ca79c2600079f555d7b02808b14a341f14714454"
  says: "the account is initialized: its first namespaced slot names the hub 0xca79c260"
  for: [what, evidence-1]
- id: signer-read
  bytecode: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  has: 63e9e974b86040518163ffffffff1660e01b8152600401602060405180830381865afa15
  says: the code builds a no-argument staticcall with selector 0xe9e974b8
  for: [what, evidence-1]
- id: recover
  bytecode: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0841115611ef057505f91506003905082611f75565b604080515f808252602082018084528a905260ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa15
  says: the code applies the ECDSA s bound and calls ecrecover (precompile 1), the way OpenZeppelin's tryRecover does
  for: [what, evidence-1, justification]
- id: compare
  bytecode: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  has: 5b6001600160a01b031614610c69576040516308b2419560e11b815260040160405180910390fd
  says: an address is compared for equality and a mismatch reverts with error 0x1164832a (the code shifts 0x08b24195 left by one bit)
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector appears in the code
  for: [what, justification]
- id: no-1271-shift
  bytecode: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: hub-signer
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  data: "0xe9e974b8"
  is: "0x0000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf"
  says: the hub answers selector 0xe9e974b8 with 0x1d77d146
  for: [what, evidence-2, justification]
- id: signer-code
  code: "0x1d77d1461c642829ddb058747848e840f275d2bf"
  is: empty
  says: that signer has no code
  for: [evidence-2, justification]
- id: signer-nonce
  nonce: "0x1d77d1461c642829ddb058747848e840f275d2bf"
  is: 0
  says: that signer has sent no transaction
  for: [justification]
- id: hub-owner
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  fn: owner()(address)
  is: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  says: the hub's owner is 0x6a9cadaf, not the signer
  for: [evidence-2, justification, action]
- id: owner-code
  code: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  is: contract
  says: the owner is a contract, 123 bytes
  for: [notes]
- id: owner-threshold
  call: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  fn: getThreshold()(uint256)
  is: 1
  says: the owner Safe needs one signature
  for: [notes]
- id: hub-registered
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  data: "0xbff4e8ee0000000000000000000000006274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the hub answers true for this account on selector 0xbff4e8ee, which the account asks before it checks a signature
  for: [what, notes]
- id: hub-impl
  storage: "0xca79c2600079f555d7b02808b14a341f14714454"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000005e461f1045e9023871abda40c8243631a1ef6f6b"
  says: the hub's EIP-1967 slot names its code 0x5e461f10
  for: [notes]
- id: hub-getter-code
  bytecode: "0x5e461f1045e9023871abda40c8243631a1ef6f6b"
  has: 5b5f5f80516020611bfe8339815191525b546001600160a01b031691905056
  says: the hub's getter for selector 0xe9e974b8 reads one stored address
  for: [notes]
- id: hub-setter-code
  bytecode: "0x5e461f1045e9023871abda40c8243631a1ef6f6b"
  has: 5b5f80516020611bfe83398151915280546001600160a01b0319166001600160a01b038b161781557fb5c594
  says: a hub function overwrites that same stored address with an argument
  for: [notes, action]
- id: hub-setter-gate
  call: "0xca79c2600079f555d7b02808b14a341f14714454"
  data: "0x1b4e39d20000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: that function, selector 0x1b4e39d2, refuses a caller that is not the owner
  for: [justification, action]
- id: set-tx
  tx: "0x6a70d78d8d02c448c1fa62b96a3a2aa4a08a27b48012169ec79928f9c6c5ce9f"
  to: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  ok: true
  says: the owner Safe ran a batch that called the hub's signer function in block 26,556,789
  for: [evidence-3, action]
- id: set-log
  logs: "0xca79c2600079f555d7b02808b14a341f14714454"
  topic: "0xc038cee1773c393028578837ebb8ab1a0447a2e8c716ff30794dd3dcc7864298"
  topics: ["0x0000000000000000000000001d77d1461c642829ddb058747848e840f275d2bf"]
  from: 26556789
  to: 26556789
  count: 1
  says: the hub logged the current signer in that block
  for: [evidence-3, notes]
- id: upgrade-gate
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0x4f1ef2860000000000000000000000002270a342162a2c1a186eb6e5e67d6a67d1500c3500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xb00278a9"
  says: the account's upgradeToAndCall refuses a caller that is not the hub's owner
  for: [notes]
- id: upgrade-owner
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0x4f1ef2860000000000000000000000002270a342162a2c1a186eb6e5e67d6a67d1500c3500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28"
  is: "0x"
  says: the hub's owner can upgrade the account
  for: [notes, action]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"]
  is: 0
  says: the account holds no USDC
  for: [what]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"]
  is: 0
  says: the account holds no USDT
  for: [what]
- id: bad-signer
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0xf53b9e990000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x1164832a"
  says: a call with a 65-byte signature by an unrelated key passes the hub and deadline tests and is refused with the signer-mismatch error
  for: [what, evidence-1, justification]
- id: deadline-control
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0xf53b9e990000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xe45d0899"
  says: the same call with the deadline word set to zero is refused earlier, with the expired-deadline error
  for: [notes]
- id: no-route
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26588001
  count: 0
  says: the account logged no completed route in the 2,000 blocks up to the pinned block
  for: [what]
- id: created
  tx: "0xde1025464dfd5f9f73b4120bb14855a0744867c724283b91235b6d62a9c43a65"
  ok: true
  says: the account was created and initialized in block 26,551,009
  for: [notes]
- id: module-call
  bytecode: "0x2270a342162a2c1a186eb6e5e67d6a67d1500c35"
  has: 876001600160a01b031663468721a78484845f6040518563ffffffff1660e0
  says: a route step calls execTransactionFromModule (0x468721a7) on its target, a Safe that runs the call with its own funds
  for: [what, whose]
- id: singleton-allowed
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0x242a44bf000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the account's allow-list holds 0xd9db270c
  for: [notes, whose]
- id: singleton-version
  call: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  fn: VERSION()(string)
  is: "1.3.0"
  says: 0xd9db270c is a Safe singleton, version 1.3.0
  for: [notes, whose]
- id: other-not-allowed
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0x242a44bf000000000000000000000000000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: another address is not on that list
  for: [notes]
- id: fee-usdc
  call: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  data: "0xb0303a8a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  is: "0x00000000000000000000000000000000000000000000000000000000000083e7"
  says: USDC is a fee token, with a gas allowance of 33,767
  for: [notes]
- id: no-route-1
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26551009
  to: 26553008
  count: 0
  says: no completed route in blocks 26,551,009 to 26,553,008
  for: [what, notes]
- id: no-route-2
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26553009
  to: 26555008
  count: 0
  says: no completed route in blocks 26,553,009 to 26,555,008
  for: [what, notes]
- id: no-route-3
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26555009
  to: 26557008
  count: 0
  says: no completed route in blocks 26,555,009 to 26,557,008
  for: [what, notes]
- id: no-route-4
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26557009
  to: 26559008
  count: 0
  says: no completed route in blocks 26,557,009 to 26,559,008
  for: [what, notes]
- id: no-route-5
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26559009
  to: 26561008
  count: 0
  says: no completed route in blocks 26,559,009 to 26,561,008
  for: [what, notes]
- id: no-route-6
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26561009
  to: 26563008
  count: 0
  says: no completed route in blocks 26,561,009 to 26,563,008
  for: [what, notes]
- id: no-route-7
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26563009
  to: 26565008
  count: 0
  says: no completed route in blocks 26,563,009 to 26,565,008
  for: [what, notes]
- id: no-route-8
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26565009
  to: 26567008
  count: 0
  says: no completed route in blocks 26,565,009 to 26,567,008
  for: [what, notes]
- id: no-route-9
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26567009
  to: 26569008
  count: 0
  says: no completed route in blocks 26,567,009 to 26,569,008
  for: [what, notes]
- id: no-route-10
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26569009
  to: 26571008
  count: 0
  says: no completed route in blocks 26,569,009 to 26,571,008
  for: [what, notes]
- id: no-route-11
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26571009
  to: 26573008
  count: 0
  says: no completed route in blocks 26,571,009 to 26,573,008
  for: [what, notes]
- id: no-route-12
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26573009
  to: 26575008
  count: 0
  says: no completed route in blocks 26,573,009 to 26,575,008
  for: [what, notes]
- id: no-route-13
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26575009
  to: 26577008
  count: 0
  says: no completed route in blocks 26,575,009 to 26,577,008
  for: [what, notes]
- id: no-route-14
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26577009
  to: 26579008
  count: 0
  says: no completed route in blocks 26,577,009 to 26,579,008
  for: [what, notes]
- id: no-route-15
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26579009
  to: 26581008
  count: 0
  says: no completed route in blocks 26,579,009 to 26,581,008
  for: [what, notes]
- id: no-route-16
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26581009
  to: 26583008
  count: 0
  says: no completed route in blocks 26,581,009 to 26,583,008
  for: [what, notes]
- id: no-route-17
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26583009
  to: 26585008
  count: 0
  says: no completed route in blocks 26,583,009 to 26,585,008
  for: [what, notes]
- id: no-route-18
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26585009
  to: 26587008
  count: 0
  says: no completed route in blocks 26,585,009 to 26,587,008
  for: [what, notes]
- id: no-route-19
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26587009
  to: 26589008
  count: 0
  says: no completed route in blocks 26,587,009 to 26,589,008
  for: [what, notes]
- id: no-route-20
  logs: "0x6274fe2bf2cc81beb090941de558ac2e5ebc1a3a"
  topic: "0x66377d668947a3c31db96409381ea56c2a9d56b47d3a9b704f9abe2eaa5c529f"
  from: 26589009
  to: 26590000
  count: 0
  says: no completed route in blocks 26,589,009 to 26,590,000
  for: [what, notes]
sources:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, compare and bad-signer show an ecrecover-only match to the hub's signer; hub-setter-gate and set-tx show the owner Safe can replace it; module-call shows routes move Safes' funds"
  claims: "537cce0ef8ac08efebb3a5a3aab0b9b48f3afbae2cc90cfbddf4e5c6fad8430c"
related: []
---

## What happens

A signed route makes Safes that enabled this account as a module run calls with their funds. It needs a 65-byte ECDSA signature, checked by ecrecover alone, from the signer its hub returns; if that key moves to code, no route passes until the hub's owner replaces it. Live; none has run yet.

## Evidence

- [The account's code](https://etherscan.io/address/0x2270a342162a2c1a186eb6e5e67d6a67d1500c35#code) recovers the signature with ecrecover and compares it with the signer it reads from the hub, with no ERC-1271 call.
- [The hub](https://etherscan.io/address/0xca79c2600079f555d7b02808b14a341f14714454) returns the signer 0x1d77d146, an address with no code; the hub's owner is a [Safe](https://etherscan.io/address/0x6a9cadaf81fb3c98cd7c41690fb7d130b627ff28), not the signer.
- [This transaction](https://etherscan.io/tx/0x6a70d78d8d02c448c1fa62b96a3a2aa4a08a27b48012169ec79928f9c6c5ce9f) is the Safe installing that signer on the hub, so the Safe can replace it.

## Reviewer notes

### Mechanism

The proxy 0x6274fe2b delegates to the unverified code 0x2270a342 (EIP-1967 slot). Its state sits in a namespaced base slot 0x0f316d14…5600, which holds the hub 0xca79c260, set by initialize(address) 0xc4d66de8. The main entry 0xf53b9e99 first asks the hub (selector 0xbff4e8ee) whether this account is registered, requires the deadline not passed, hashes a typed route (typehash 0x31747694, public as ROUTE_TAG, with the chain id and this address), then needs a 65-byte signature: OpenZeppelin ECDSA with ecrecover at pc 7,986. The result is compared at pc 3,148 with the answer of a staticcall of selector 0xe9e974b8 on the hub (pc 3,015). There is no code-size test or ERC-1271 call. Probe calls from a stranger at the block, with a signature by an unrelated key: a zero deadline word reverts 0xe45d0899, a far-future one reverts 0x1164832a (the mismatch error, 0x08b24195 shifted left by one bit). A used nonce is then marked and the route runs against targets whose code hash and adapter the owner allowed. The hub is itself an EIP-1967 proxy; its owner-only function 0x1b4e39d2 overwrites the stored signer, and the owner also upgrades this account.

### Checks

- Block 26,590,000. The signer is a different address from the account's owner (the hub's owner, a Safe version 1.5.0 with a threshold of one).
- The explorer lists no transaction to this account after its creation and 14 setup calls in block 26,551,009 (a lead only).
- The Safe's own owner keys are ECDSA keys; not rated here.
- Routes (disassembly of 0x2270a342): a route step calls execTransactionFromModule on its target; the owner listed 8 Safe singletons (1.3.0, 1.4.1, 1.5.0), 3 bytes32 keys and fee tokens ETH, USDC and USDT. On a fork with the hub's signer pointed at a test key, a correctly signed empty route passed the signature check. No route log since creation (block 26,551,009), read in 20 windows; which Safes enabled this account was not searched.
- The signer's secp256k1 key is also what a quantum computer would forge, since the account takes no other scheme; that is a separate card under the operator-key pattern (PQ-4), not filed here, and its rating would depend on what the Safes using it hold.

### History

- 2026-12-11: filed from row 440 of task #561 (study rows with no bytecode rule). The row note, uninitialized with every getter reverting, is wrong at this block: the account is initialized and its getters answer. The scaffold's open question on upgradeability is answered: the hub's owner can upgrade it.
- 2026-12-11: read by skylenet:T-01a26390-8a69-7278-8f05-5758cc02d373 (task #1706): a route moves the funds of Safes that enabled the account (execTransactionFromModule), so whose is users; no route since creation; confirmed.
