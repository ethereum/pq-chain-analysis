---
id: safe-8b884f80-morpho-vault-owner-keys
format: 2
title: "Five forged keys can lend away the deposits of eight Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Five forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 35873825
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
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  fn: "getOwners()(address[])"
  is: ["0xb45e9b1cd8cdfa602d494af2b3d92d46aaa15dd6", "0x76d6705cd03c5c12b87f7a40be1e916f5e8beba8", "0x4cf1072ff925e0f7aeeb495c6db92c4c97394209", "0xdaf763adba152ee5e42f05488ea1cdc4e58af987", "0xd3c14771993de5984225f2cc6b91b21266526625", "0x97c0567cda7d4e34e49bad8fd5469d9e91a89c61", "0x3eb10e2d37a3c95fec4d4d0f19025409b46e8e2f", "0xc4105307f2f09cf5d08e0a565783ffdf365b7343"]
  says: "the eight owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xb45e9b1cd8cdfa602d494af2b3d92d46aaa15dd6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x76d6705cd03c5c12b87f7a40be1e916f5e8beba8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x4cf1072ff925e0f7aeeb495c6db92c4c97394209"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xdaf763adba152ee5e42f05488ea1cdc4e58af987"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xd3c14771993de5984225f2cc6b91b21266526625"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x97c0567cda7d4e34e49bad8fd5469d9e91a89c61"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x3eb10e2d37a3c95fec4d4d0f19025409b46e8e2f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0xc4105307f2f09cf5d08e0a565783ffdf365b7343"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0xb45e9b1cd8cdfa602d494af2b3d92d46aaa15dd6"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0x76d6705cd03c5c12b87f7a40be1e916f5e8beba8"
  min: 3
  says: "this key has sent 3 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x4cf1072ff925e0f7aeeb495c6db92c4c97394209"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0xdaf763adba152ee5e42f05488ea1cdc4e58af987"
  min: 12
  says: "this key has sent 12 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xd3c14771993de5984225f2cc6b91b21266526625"
  min: 5
  says: "this key has sent 5 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0x97c0567cda7d4e34e49bad8fd5469d9e91a89c61"
  min: 19
  says: "this key has sent 19 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0x3eb10e2d37a3c95fec4d4d0f19025409b46e8e2f"
  min: 10
  says: "this key has sent 10 transactions, so it is live"
  for: [action, notes]
- id: owner-8-live
  nonce: "0xc4105307f2f09cf5d08e0a565783ffdf365b7343"
  min: 42
  says: "this key has sent 42 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  fn: "nonce()(uint256)"
  is: 42
  says: "the Safe has run 42 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK USDC Yield'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  fn: "totalAssets()(uint256)"
  is: 24278629176387
  says: "0xd5cce260 counts deposits of 24,278,629 USDC"
  for: [what, notes]
- id: vault-1-wait
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259201
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-2
  call: "0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'YO Ecosystem Vault'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7"
  fn: "totalAssets()(uint256)"
  is: 15436519840850
  says: "0x355a1c6a counts deposits of 15,436,519 USDC"
  for: [what, notes]
- id: vault-2-wait
  call: "0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-3
  call: "0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK USDC Prime'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6"
  fn: "totalAssets()(uint256)"
  is: 15204834000493
  says: "0x4ef53d2c counts deposits of 15,204,834 USDC"
  for: [what, notes]
- id: vault-3-wait
  call: "0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259201
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-4
  call: "0x5dbf760b4fd0cddde0366b33aeb338b2a6d77725"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK ETH Yield'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0x5dbf760b4fd0cddde0366b33aeb338b2a6d77725"
  fn: "totalAssets()(uint256)"
  is: 9607676732673773837364
  says: "0x5dbf760b counts deposits of 9,607 WETH"
  for: [what, notes]
- id: vault-4-wait
  call: "0x5dbf760b4fd0cddde0366b33aeb338b2a6d77725"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259201
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-5
  call: "0x870f0bf29a25a40e7cc087cd5c53e70c11f2c8a8"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK USDT Prime'"
  for: [what, evidence-2, justification]
- id: vault-5-holds
  call: "0x870f0bf29a25a40e7cc087cd5c53e70c11f2c8a8"
  fn: "totalAssets()(uint256)"
  is: 2605190839398
  says: "0x870f0bf2 counts deposits of 2,605,190 USDT"
  for: [what, notes]
- id: vault-5-wait
  call: "0x870f0bf29a25a40e7cc087cd5c53e70c11f2c8a8"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259201
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-6
  call: "0x7a72bcd2c3f7f7e4d6679170a0625bab15d7dda1"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK USDC Yield RWA'"
  for: [what, evidence-2, justification]
- id: vault-6-holds
  call: "0x7a72bcd2c3f7f7e4d6679170a0625bab15d7dda1"
  fn: "totalAssets()(uint256)"
  is: 1524144224779
  says: "0x7a72bcd2 counts deposits of 1,524,144 USDC"
  for: [what, notes]
- id: vault-6-wait
  call: "0x7a72bcd2c3f7f7e4d6679170a0625bab15d7dda1"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-7
  call: "0x1a1985f50352b58090eb36425afdfacbac7806f4"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK USDC Prime Core'"
  for: [what, evidence-2, justification]
- id: vault-7-holds
  call: "0x1a1985f50352b58090eb36425afdfacbac7806f4"
  fn: "totalAssets()(uint256)"
  is: 1377442352128
  says: "0x1a1985f5 counts deposits of 1,377,442 USDC"
  for: [what, notes]
- id: vault-7-wait
  call: "0x1a1985f50352b58090eb36425afdfacbac7806f4"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-8
  call: "0x9812763d1a606bb8c1d5aff439b2bf2bf6c7f00a"
  fn: "owner()(address)"
  is: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  says: "this Safe owns the vault 'KPK USDT Yield'"
  for: [what, evidence-2, justification]
- id: vault-8-holds
  call: "0x9812763d1a606bb8c1d5aff439b2bf2bf6c7f00a"
  fn: "totalAssets()(uint256)"
  is: 242407581363
  says: "0x9812763d counts deposits of 242,407 USDT"
  for: [what, notes]
- id: vault-8-wait
  call: "0x9812763d1a606bb8c1d5aff439b2bf2bf6c7f00a"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: set-owner
  source: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [314, 315]
  has: "require(msg.sender == owner, ErrorsLib.Unauthorized());"
  says: "the owner alone changes the vault's owner, at once"
  for: [what, evidence-2, notes]
- id: set-curator
  source: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [320, 322]
  has: "curator = newCurator;"
  says: "the owner names the curator, at once"
  for: [what, evidence-2, notes]
- id: sentinel-rule
  source: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [370, 371]
  has: "require(msg.sender == curator || isSentinel[msg.sender], ErrorsLib.Unauthorized());"
  says: "the curator and the sentinels alone can cancel an ordered change"
  for: [notes]
- id: sentinel-1
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0xd5cce260, and it is this same Safe"
  for: [notes]
- id: sentinel-1-off
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-2
  call: "0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x355a1c6a, and it is this same Safe"
  for: [notes]
- id: sentinel-2-off
  call: "0x355a1c6a3f1946d4dbd7ce932492925ab9f261a7"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-3
  call: "0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x4ef53d2c, and it is this same Safe"
  for: [notes]
- id: sentinel-3-off
  call: "0x4ef53d2caa51c447fdfeeedee8f07fd1962c9ee6"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-4
  call: "0x5dbf760b4fd0cddde0366b33aeb338b2a6d77725"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x5dbf760b, and it is this same Safe"
  for: [notes]
- id: sentinel-4-off
  call: "0x5dbf760b4fd0cddde0366b33aeb338b2a6d77725"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-5
  call: "0x870f0bf29a25a40e7cc087cd5c53e70c11f2c8a8"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x870f0bf2, and it is this same Safe"
  for: [notes]
- id: sentinel-5-off
  call: "0x870f0bf29a25a40e7cc087cd5c53e70c11f2c8a8"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-6
  call: "0x7a72bcd2c3f7f7e4d6679170a0625bab15d7dda1"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x7a72bcd2, and it is this same Safe"
  for: [notes]
- id: sentinel-6-off
  call: "0x7a72bcd2c3f7f7e4d6679170a0625bab15d7dda1"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-7
  call: "0x1a1985f50352b58090eb36425afdfacbac7806f4"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x1a1985f5, and it is this same Safe"
  for: [notes]
- id: sentinel-7-off
  call: "0x1a1985f50352b58090eb36425afdfacbac7806f4"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-8
  call: "0x9812763d1a606bb8c1d5aff439b2bf2bf6c7f00a"
  fn: "isSentinel(address)(bool)"
  args: ["0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"]
  is: true
  says: "0x8b884f80 is a sentinel of 0x9812763d, and it is this same Safe"
  for: [notes]
- id: sentinel-8-off
  call: "0x9812763d1a606bb8c1d5aff439b2bf2bf6c7f00a"
  data: "0x920ed7060000000000000000000000008b884f80b3b839f52b6ce168f133e7a5d1f0a5370000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: deposits
  source: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  file: ../lib/vault-v2/src/VaultV2.sol
  line: 760
  has: "function deposit(uint256 assets, address onBehalf) external returns (uint256) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: submit
  source: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [348, 357]
  has: "executableAt[data] = block.timestamp + _timelock;"
  says: "the curator orders changes, which run after the vault's wait"
  for: [what, notes]
- id: caps
  source: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  file: ../lib/vault-v2/src/VaultV2.sol
  lines: [526, 531]
  has: "caps[id].absoluteCap = newAbsoluteCap.toUint128();"
  says: "after the wait the curator raises how much a market may get"
  for: [what, notes]
- id: taken-over
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145d69beafd34c090eb93be0d5cca981aa5c716a89e417b965d06d270edb020344b499f69cb86cdd97d4b8cb9fa75335c70cad4c6fc1cdfb0a367f6703de0d2d1c31b2aeea597d595422c649a688283d0fa0646d6add5b3bd7dfe35e2cb9046c977364ec5a6ae2099f3e4cba26f7e19e2a4f09e0cc771a06267965c17d027aa460bf11c5cdb281d41395fc65ae2012617e7ed88d8e6c71dbfa67b47e92f8f08158e656a0e925e1083547c634d174228da0db27badc554a53c7943424182965b10d7473c1cbbad461becde975cdf98853acb87d34d9100be5a6454a977b3c1c5a4c1d2d3796377105af618483fdc94eea33729c7441e8eaf759ed86f34e7a806f24ca5320b1cc83c5eaceb11e33de4d4f27a2790f829cb4d00817bfca086fed452f6b502fc67793fe00e0783328ba74fb49b0275b83b59dbc267a7008ac948286896d70514a91b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, their signatures hand the vault 0xd5cce260 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145d69beafd34c090eb93be0d5cca981aa5c716a89e417b965d06d270edb020344b499f69cb86cdd97d4b8cb9fa75335c70cad4c6fc1cdfb0a367f6703de0d2d1c31b2aeea597d595422c649a688283d0fa0646d6add5b3bd7dfe35e2cb9046c977364ec5a6ae2099f3e4cba26f7e19e2a4f09e0cc771a06267965c17d027aa460bf11c5cdb281d41395fc65ae2012617e7ed88d8e6c71dbfa67b47e92f8f08158e656a0e925e1083547c634d174228da0db27badc554a53c7943424182965b10d7473c1cbbad461becde975cdf98853acb87d34d9100be5a6454a977b3c1c5a4c1d2d3796377105af618483fdc94eea33729c7441e8eaf759ed86f34e7a806f24ca5320b1cc83c5eaceb11e33de4d4f27a2790f829cb4d00817bfca086fed452f6b502fc67793fe00e0783328ba74fb49b0275b83b59dbc267a7008ac948286896d70514a91b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145d69beafd34c090eb93be0d5cca981aa5c716a89e417b965d06d270edb020344b499f69cb86cdd97d4b8cb9fa75335c70cad4c6fc1cdfb0a367f6703de0d2d1c31b2aeea597d595422c649a688283d0fa0646d6add5b3bd7dfe35e2cb9046c977364ec5a6ae2099f3e4cba26f7e19e2a4f09e0cc771a06267965c17d027aa460bf11c5cdb281d41395fc65ae2012617e7ed88d8e6c71dbfa67b47e92f8f08158e656a0e925e1083547c634d174228da0db27badc554a53c7943424182965b10d7473c1cbbad461becde975cdf98853acb87d34d9100be5a6454a977b3c1c5a4c1d2d3796377105af618483fdc94eea33729c7441e8eaf759ed86f34e7a806f24ca5320b1cc83c5eaceb11e33de4d4f27a2790f829cb4d00817bfca086fed452f6b502fc67793fe00e0783328ba74fb49b0275b83b59dbc267a7008ac948286896d70514a91b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5a2756e2917524b38ca8bca4732c3750be3871cc/morpho-vault-owners/run-8b884f80.txt"
  says: "the run on a fork: five test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5a2756e2917524b38ca8bca4732c3750be3871cc/morpho-vault-owners/Owners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b45e9b1cd8cdfa602d494af2b3d92d46aaa15dd6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b45e9b1cd8cdfa602d494af2b3d92d46aaa15dd6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-8 Safe, all eight owners plain live keys, owns eight vaults; takeover works with five test keys, refused one short; the only sentinel is the Safe itself; swap-run shows the fix: MEDIUM fits."
  claims: "dbeeaec72c89cc3216bfcb0cdf113fd40edeb63454cfd5aed67ca511262a783f"
related: []
---

## What happens

This Safe owns eight Morpho vaults such as 'KPK USDC Yield', with $75.4 million of deposits. It obeys five of its eight ECDSA keys. A quantum attacker who derives them takes over the vaults, waits three days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537#readProxyContract) needs five of its eight owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13#code) lets the owner change the owner and the curator at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5a2756e2917524b38ca8bca4732c3750be3871cc/morpho-vault-owners/run-8b884f80.txt), five test keys take $35.9 million from the eight vaults after three days.

## Reviewer notes

### Mechanism

The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders higher caps for it. After the wait it lends the vault's cash there, with what the real markets can pay back, and borrows it all. Morpho's registry of adapters doesn't stop this: the vault's own adapter does the lending.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1 and ETH at the feed's price. The vaults' deposits were $75.4 million.
- Two amounts: $75.4 million is deposited, $35.9 million is what the run took. The difference is out on loan in real markets; only the vaults' idle cash and what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: the only sentinel of each vault is this same Safe, which the forged keys control. So only depositors can still react, by leaving.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.
- Today's curators were not read; they are a separate way in.
- The same Safe orders the timelock behind the kpk USD Alpha Fund (safe-38f6a1b4-timelock-owner-keys) and owns more vaults of kpk's that hold little; they are not counted.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
