---
id: safe-bbacdcfb-morpho-vault-owner-keys
format: 2
title: "Four forged keys can lend away the deposits of seven Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 12153472
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  fn: "getOwners()(address[])"
  is: ["0x76ba6426e9bbd46165de1b9c11dab271183ddc2d", "0xfccdb6a3310604e2fa61b89892b5e16961667ecc", "0xdd25ee88880e055c3a673408d4ebe90206bc01a8", "0x62158d6d53ecb92460aee5bd9e5bbc0986e65048", "0xd680500657b9c844900f092191c6737d1bc4ebfa", "0x24275dceffb57e6bbade9b0110e704d36a0881fc", "0x734cc4964b434fb75e2142b927eb1842a0afddf3", "0xb4389ed07968f740bc3672385cbd299816f17071"]
  says: "the eight owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x76ba6426e9bbd46165de1b9c11dab271183ddc2d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xfccdb6a3310604e2fa61b89892b5e16961667ecc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xdd25ee88880e055c3a673408d4ebe90206bc01a8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x62158d6d53ecb92460aee5bd9e5bbc0986e65048"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xd680500657b9c844900f092191c6737d1bc4ebfa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x24275dceffb57e6bbade9b0110e704d36a0881fc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x734cc4964b434fb75e2142b927eb1842a0afddf3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0xb4389ed07968f740bc3672385cbd299816f17071"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x76ba6426e9bbd46165de1b9c11dab271183ddc2d"
  min: 12
  says: "this key has sent 12 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0xfccdb6a3310604e2fa61b89892b5e16961667ecc"
  min: 10
  says: "this key has sent 10 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0xdd25ee88880e055c3a673408d4ebe90206bc01a8"
  min: 11
  says: "this key has sent 11 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xd680500657b9c844900f092191c6737d1bc4ebfa"
  min: 37
  says: "this key has sent 37 transactions, so it is live"
  for: [action, notes]
- id: owner-8-live
  nonce: "0xb4389ed07968f740bc3672385cbd299816f17071"
  min: 32
  says: "this key has sent 32 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  fn: "nonce()(uint256)"
  is: 111
  says: "the Safe has run 111 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'RockawayX USDC Yield'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  fn: "totalAssets()(uint256)"
  is: 24031876705385
  says: "0xe0181090 counts deposits of 24,031,876 USDC"
  for: [what, notes]
- id: vault-1-wait
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-2
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'Huma USDC Main'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  fn: "totalAssets()(uint256)"
  is: 12322797304934
  says: "0x8ac91877 counts deposits of 12,322,797 USDC"
  for: [what, notes]
- id: vault-2-wait
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-3
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'RockawayX Confidential RWA USDC'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  fn: "totalAssets()(uint256)"
  is: 8400177440205
  says: "0xc207d3f6 counts deposits of 8,400,177 USDC"
  for: [what, notes]
- id: vault-3-wait
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-4
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'RockawayX Tori Ecosystem'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  fn: "totalAssets()(uint256)"
  is: 7580464441428
  says: "0x3bd9adae counts deposits of 7,580,464 USDC"
  for: [what, notes]
- id: vault-4-wait
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-5
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'RockawayX f(x) Protocol Ecosystem USDC'"
  for: [what, evidence-2, justification]
- id: vault-5-holds
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  fn: "totalAssets()(uint256)"
  is: 6850639189618
  says: "0x2ca22cb2 counts deposits of 6,850,639 USDC"
  for: [what, notes]
- id: vault-5-wait
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-6
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'RockawayX USPC ecosystem vault'"
  for: [what, evidence-2, justification]
- id: vault-6-holds
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  fn: "totalAssets()(uint256)"
  is: 5775184668698
  says: "0x195b3a57 counts deposits of 5,775,184 USDC"
  for: [what, notes]
- id: vault-6-wait
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-7
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  fn: "owner()(address)"
  is: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  says: "this Safe owns the vault 'RockawayX USDC Prime'"
  for: [what, evidence-2, justification]
- id: vault-7-holds
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  fn: "totalAssets()(uint256)"
  is: 9668457
  says: "0x5f829b1b counts deposits of 9 USDC"
  for: [what, notes]
- id: vault-7-wait
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 604800
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: set-owner
  source: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [314, 315]
  has: "require(msg.sender == owner, ErrorsLib.Unauthorized());"
  says: "the owner alone changes the vault's owner, at once"
  for: [what, evidence-2, notes]
- id: set-curator
  source: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [320, 322]
  has: "curator = newCurator;"
  says: "the owner names the curator, at once"
  for: [what, evidence-2, notes]
- id: sentinel-rule
  source: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [370, 371]
  has: "require(msg.sender == curator || isSentinel[msg.sender], ErrorsLib.Unauthorized());"
  says: "the curator and the sentinels alone can cancel an ordered change"
  for: [notes]
- id: sentinel-1
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0xe0181090"
  for: [notes]
- id: sentinel-1-off
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-2
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0xe0181090"
  for: [notes]
- id: sentinel-2-off
  call: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-3
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0x8ac91877"
  for: [notes]
- id: sentinel-3-off
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-4
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0x8ac91877"
  for: [notes]
- id: sentinel-4-off
  call: "0x8ac91877b93330f52b2979a31a4879506021475c"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-5
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0xc207d3f6"
  for: [notes]
- id: sentinel-5-off
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-6
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0xc207d3f6"
  for: [notes]
- id: sentinel-6-off
  call: "0xc207d3f66537d7f66456808379a0e560cf20da36"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-7
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0x3bd9adae"
  for: [notes]
- id: sentinel-7-off
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-8
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0x3bd9adae"
  for: [notes]
- id: sentinel-8-off
  call: "0x3bd9adae6643ddcddd02746b8b60075e56df9478"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-9
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0x2ca22cb2"
  for: [notes]
- id: sentinel-9-off
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-10
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0x2ca22cb2"
  for: [notes]
- id: sentinel-10-off
  call: "0x2ca22cb25558fa2018ecb1ce4ed8af92ee7ea423"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-11
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0x195b3a57"
  for: [notes]
- id: sentinel-11-off
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-12
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0x195b3a57"
  for: [notes]
- id: sentinel-12-off
  call: "0x195b3a57dd0480534c84a5607a52a92304fa81f2"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-13
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  fn: "isSentinel(address)(bool)"
  args: ["0x040eaacb689d4635a2b2c2e2383a059ff4733a47"]
  is: true
  says: "0x040eaacb is a sentinel of 0x5f829b1b"
  for: [notes]
- id: sentinel-13-off
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  data: "0x920ed706000000000000000000000000040eaacb689d4635a2b2c2e2383a059ff4733a470000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-14
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  fn: "isSentinel(address)(bool)"
  args: ["0xe6e0f62bc1c0a38a37770475acbe7605c6cfb21e"]
  is: true
  says: "0xe6e0f62b is a sentinel of 0x5f829b1b"
  for: [notes]
- id: sentinel-14-off
  call: "0x5f829b1b473cba86838e1b7bb7e144dbde228e21"
  data: "0x920ed706000000000000000000000000e6e0f62bc1c0a38a37770475acbe7605c6cfb21e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: deposits
  source: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  file: ../lib/vault-v2/src/VaultV2.sol
  line: 760
  has: "function deposit(uint256 assets, address onBehalf) external returns (uint256) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: submit
  source: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [348, 357]
  has: "executableAt[data] = block.timestamp + _timelock;"
  says: "the curator orders changes, which run after the vault's wait"
  for: [what, notes]
- id: caps
  source: "0xe0181090c22579b6a217f1522cbf8c9f1f0c1965"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [526, 531]
  has: "caps[id].absoluteCap = newAbsoluteCap.toUint128();"
  says: "after the wait the curator raises how much a market may get"
  for: [what, notes]
- id: taken-over
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  data: "0x6a761202000000000000000000000000e0181090c22579b6a217f1522cbf8c9f1f0c19650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001046eeb80fb121557773e8a3db752a635f0127c3d31cf52e7da1885a23fd3968ff475ba0e7b8f22af39cf0ee7cf117f2bfe4710b90dfa8befa1ed27ce9962ac27a71c0c7ccd85d4e0badf1412bb2921b0f4a24651efe74706ac3955e1a61f0cfddefb5a55e14a073d4b966b9051e198b293f5bb86aa6bf7ad01238562a4b7c1bbb93b1c7f25c0ca813c1b6530eb3175a6d3e3d2d200b9bb47e68ded684dacf36cf4b30027bd676d0e363d44ca63dbdad9cc8a0352a71387a840be9ad3cbfca2ebf236d61c02bea64d3649e5c697816f39aee356d9242c85fc02f9e79bc7c3b2ff191b11fb08b8d4f716187a5a792aa8f1ef030144fa49edaaa69521f5821152b53cf8b0dc1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, their signatures hand the vault 0xe0181090 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  data: "0x6a761202000000000000000000000000e0181090c22579b6a217f1522cbf8c9f1f0c19650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001046eeb80fb121557773e8a3db752a635f0127c3d31cf52e7da1885a23fd3968ff475ba0e7b8f22af39cf0ee7cf117f2bfe4710b90dfa8befa1ed27ce9962ac27a71c0c7ccd85d4e0badf1412bb2921b0f4a24651efe74706ac3955e1a61f0cfddefb5a55e14a073d4b966b9051e198b293f5bb86aa6bf7ad01238562a4b7c1bbb93b1c7f25c0ca813c1b6530eb3175a6d3e3d2d200b9bb47e68ded684dacf36cf4b30027bd676d0e363d44ca63dbdad9cc8a0352a71387a840be9ad3cbfca2ebf236d61c02bea64d3649e5c697816f39aee356d9242c85fc02f9e79bc7c3b2ff191b11fb08b8d4f716187a5a792aa8f1ef030144fa49edaaa69521f5821152b53cf8b0dc1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  data: "0x6a761202000000000000000000000000e0181090c22579b6a217f1522cbf8c9f1f0c19650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001046eeb80fb121557773e8a3db752a635f0127c3d31cf52e7da1885a23fd3968ff475ba0e7b8f22af39cf0ee7cf117f2bfe4710b90dfa8befa1ed27ce9962ac27a71c0c7ccd85d4e0badf1412bb2921b0f4a24651efe74706ac3955e1a61f0cfddefb5a55e14a073d4b966b9051e198b293f5bb86aa6bf7ad01238562a4b7c1bbb93b1c7f25c0ca813c1b6530eb3175a6d3e3d2d200b9bb47e68ded684dacf36cf4b30027bd676d0e363d44ca63dbdad9cc8a0352a71387a840be9ad3cbfca2ebf236d61c02bea64d3649e5c697816f39aee356d9242c85fc02f9e79bc7c3b2ff191b11fb08b8d4f716187a5a792aa8f1ef030144fa49edaaa69521f5821152b53cf8b0dc1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-bbacdcfb.txt"
  says: "the run on a fork: four test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/Owners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000076ba6426e9bbd46165de1b9c11dab271183ddc2d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000076ba6426e9bbd46165de1b9c11dab271183ddc2d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-8 Safe, plain ECDSA owners; four test keys hand a vault to a stranger, refused with real owners; seven vaults, waits and two sentinels each read; run totals $12.2M; users/escrow fit."
  claims: "f92fc2b1e1fe67680a6eedc03fef06041bc30c5754cbc9435aba815ebc6f1808"
related: []
---

## What happens

This Safe owns seven Morpho vaults such as 'RockawayX USDC Yield', with $65.0 million of deposits. It obeys four of its eight ECDSA keys. A quantum attacker who derives them takes over the vaults, waits seven days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918#readProxyContract) needs four of its eight owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xe0181090c22579b6a217f1522cbf8c9f1f0c1965#code) lets the owner change the owner and the curator at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/f757b5a31b374d3cc5ed3574936f82860b8c449b/morpho-vault-owners/run-bbacdcfb.txt), four test keys take $12.2 million from the seven vaults after seven days.

## Reviewer notes

### Mechanism

The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders higher caps for it. After the wait it lends the vault's cash there, with what the real markets can pay back, and borrows it all. Morpho's registry of adapters doesn't stop this: the vault's own adapter does the lending.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $6
- `value.usd` is what the run took, with stablecoins at $1. The vaults' deposits were $65.0 million.
- Two amounts: $65.0 million is deposited, $12.2 million is what the run took. The difference is out on loan in real markets; only the vaults' idle cash and what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: each vault has two sentinels, 0x040eaacb and 0xe6e0f62b, who can cancel an ordered change. The new owner removes them in its first step. In the run their attempts to cancel then fail, and so do the old curator's. So only depositors can still react, by leaving.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Five of the owners' keys have sent transactions of their own; the others are presumed live.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
