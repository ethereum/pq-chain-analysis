---
id: safe-e8c9c99e-morpho-vault-owner-keys
format: 2
title: "One forged key can lend away the deposits of four Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "One forged key takes over the vaults and, days later, the cash in them; the owner can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe8c9c99ecad0686a14a00d8521c572281e938008#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 248648009
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap the one owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  fn: "getOwners()(address[])"
  is: ["0x295df6b70f4ed2be704bd802a4d805fe700bd7e9"]
  says: "the one owner"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x295df6b70f4ed2be704bd802a4d805fe700bd7e9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x295df6b70f4ed2be704bd802a4d805fe700bd7e9"
  min: 328
  says: "this key has sent 328 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  fn: "nonce()(uint256)"
  is: 229
  says: "the Safe has run 229 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "owner()(address)"
  is: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  says: "this Safe owns the vault 'Paypal USD Main'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "totalAssets()(uint256)"
  is: 346038241493194
  says: "0xb576765f counts deposits of 346,038,241 PYUSD"
  for: [what, notes]
- id: vault-1-wait
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-2
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "owner()(address)"
  is: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  says: "this Safe owns the vault 'Sentora RLUSD Main'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "totalAssets()(uint256)"
  is: 279831358845278277446276747
  says: "0x6dc58a0f counts deposits of 279,831,358 RLUSD"
  for: [what, notes]
- id: vault-2-wait
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-3
  call: "0x8381a156958711e230f325428b5eb4b6555c75d9"
  fn: "owner()(address)"
  is: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  says: "this Safe owns the vault 'Sentora Huma PST Main'"
  for: [what, evidence-2, justification]
- id: vault-3-holds
  call: "0x8381a156958711e230f325428b5eb4b6555c75d9"
  fn: "totalAssets()(uint256)"
  is: 71231308049286
  says: "0x8381a156 counts deposits of 71,231,308 PYUSD"
  for: [what, notes]
- id: vault-3-wait
  call: "0x8381a156958711e230f325428b5eb4b6555c75d9"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: vault-4
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "owner()(address)"
  is: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  says: "this Safe owns the vault 'Sentora PRIME Main'"
  for: [what, evidence-2, justification]
- id: vault-4-holds
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "totalAssets()(uint256)"
  is: 71089328574062
  says: "0xc21b08c1 counts deposits of 71,089,328 PYUSD"
  for: [what, notes]
- id: vault-4-wait
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 259200
  says: "the seconds a higher cap for a market waits there"
  for: [what, notes]
- id: set-owner
  source: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  file: lib/vault-v2/src/VaultV2.sol
  lines: [306, 307]
  has: "require(msg.sender == owner, ErrorsLib.Unauthorized());"
  says: "the owner alone changes the vault's owner, at once"
  for: [what, evidence-2, notes]
- id: set-curator
  source: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  file: lib/vault-v2/src/VaultV2.sol
  lines: [312, 314]
  has: "curator = newCurator;"
  says: "the owner names the curator, at once"
  for: [what, evidence-2, notes]
- id: sentinel-rule
  source: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  file: lib/vault-v2/src/VaultV2.sol
  lines: [360, 361]
  has: "require(msg.sender == curator || isSentinel[msg.sender], ErrorsLib.Unauthorized());"
  says: "the curator and the sentinels alone can cancel an ordered change"
  for: [notes]
- id: sentinel-1
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "isSentinel(address)(bool)"
  args: ["0x9e396de3312d373b87f9bd8763fb48184b42aac0"]
  is: true
  says: "0x9e396de3 is a sentinel of 0xb576765f"
  for: [notes]
- id: sentinel-1-off
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  data: "0x920ed7060000000000000000000000009e396de3312d373b87f9bd8763fb48184b42aac00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-2
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "isSentinel(address)(bool)"
  args: ["0x74d1672d0b90f6e7c322dec9d5396ff6ace61618"]
  is: true
  says: "0x74d1672d is a sentinel of 0xb576765f"
  for: [notes]
- id: sentinel-2-off
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  data: "0x920ed70600000000000000000000000074d1672d0b90f6e7c322dec9d5396ff6ace616180000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-3
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "isSentinel(address)(bool)"
  args: ["0x9e396de3312d373b87f9bd8763fb48184b42aac0"]
  is: true
  says: "0x9e396de3 is a sentinel of 0x6dc58a0f"
  for: [notes]
- id: sentinel-3-off
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  data: "0x920ed7060000000000000000000000009e396de3312d373b87f9bd8763fb48184b42aac00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-4
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "isSentinel(address)(bool)"
  args: ["0x74d1672d0b90f6e7c322dec9d5396ff6ace61618"]
  is: true
  says: "0x74d1672d is a sentinel of 0x6dc58a0f"
  for: [notes]
- id: sentinel-4-off
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  data: "0x920ed70600000000000000000000000074d1672d0b90f6e7c322dec9d5396ff6ace616180000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-5
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "isSentinel(address)(bool)"
  args: ["0x13de0cee0b83562cbfd46682e10ffa4e3c5090e1"]
  is: true
  says: "0x13de0cee is a sentinel of 0x6dc58a0f"
  for: [notes]
- id: sentinel-5-off
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  data: "0x920ed70600000000000000000000000013de0cee0b83562cbfd46682e10ffa4e3c5090e10000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-6
  call: "0x8381a156958711e230f325428b5eb4b6555c75d9"
  fn: "isSentinel(address)(bool)"
  args: ["0x9e396de3312d373b87f9bd8763fb48184b42aac0"]
  is: true
  says: "0x9e396de3 is a sentinel of 0x8381a156"
  for: [notes]
- id: sentinel-6-off
  call: "0x8381a156958711e230f325428b5eb4b6555c75d9"
  data: "0x920ed7060000000000000000000000009e396de3312d373b87f9bd8763fb48184b42aac00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-7
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "isSentinel(address)(bool)"
  args: ["0x9e396de3312d373b87f9bd8763fb48184b42aac0"]
  is: true
  says: "0x9e396de3 is a sentinel of 0xc21b08c1"
  for: [notes]
- id: sentinel-7-off
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  data: "0x920ed7060000000000000000000000009e396de3312d373b87f9bd8763fb48184b42aac00000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: sentinel-8
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "isSentinel(address)(bool)"
  args: ["0x74d1672d0b90f6e7c322dec9d5396ff6ace61618"]
  is: true
  says: "0x74d1672d is a sentinel of 0xc21b08c1"
  for: [notes]
- id: sentinel-8-off
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  data: "0x920ed70600000000000000000000000074d1672d0b90f6e7c322dec9d5396ff6ace616180000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the owner removes that sentinel at once"
  for: [notes]
- id: deposits
  source: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  file: lib/vault-v2/src/VaultV2.sol
  line: 748
  has: "function deposit(uint256 assets, address onBehalf) external returns (uint256) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: submit
  source: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  file: lib/vault-v2/src/VaultV2.sol
  lines: [340, 347]
  has: "executableAt[data] = block.timestamp + _timelock;"
  says: "the curator orders changes, which run after the vault's wait"
  for: [what, notes]
- id: caps
  source: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  file: lib/vault-v2/src/VaultV2.sol
  lines: [515, 520]
  has: "caps[id].absoluteCap = newAbsoluteCap.toUint128();"
  says: "after the wait the curator raises how much a market may get"
  for: [what, notes]
- id: taken-over
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004124528d2a4970d083e57db9b35a9852fc9b680b0d1accca3fcadb296329a4e22052d9741a555e8d596bb4d5ed3c3bd9fcc8a7ee855176b606c564f2c1385af2fa1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe8c9c99ecad0686a14a00d8521c572281e938008":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key as owner, its signature hands the vault 0xb576765f to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004124528d2a4970d083e57db9b35a9852fc9b680b0d1accca3fcadb296329a4e22052d9741a555e8d596bb4d5ed3c3bd9fcc8a7ee855176b606c564f2c1385af2fa1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5a2756e2917524b38ca8bca4732c3750be3871cc/morpho-vault-owners/run-e8c9c99e.txt"
  says: "the run on a fork: one test key, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5a2756e2917524b38ca8bca4732c3750be3871cc/morpho-vault-owners/Owners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000295df6b70f4ed2be704bd802a4d805fe700bd7e9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xe8c9c99ecad0686a14a00d8521c572281e938008"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000295df6b70f4ed2be704bd802a4d805fe700bd7e9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe, live plain-key owner (nonce 328), owns four vaults; hand-over works and is refused with the real owner; 3-day wait, sentinels removable at once; swap-run shows the fix: MEDIUM fits."
  claims: "2a83f137536ab483882c927a801349067f3b3b08c0bfe32d2ceaaa0fd0ce8f2f"
related: []
---

## What happens

This Safe owns four Morpho vaults such as 'Sentora RLUSD Main', with $768.2 million of deposits. It obeys one ECDSA key. A quantum attacker who derives it takes over the vaults, waits three days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0xe8c9c99ecad0686a14a00d8521c572281e938008#readProxyContract) needs its one owner, a plain key.
- [The vault's code](https://etherscan.io/address/0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf#code) lets the owner change the owner and the curator at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5a2756e2917524b38ca8bca4732c3750be3871cc/morpho-vault-owners/run-e8c9c99e.txt), one test key takes $248.6 million from the four vaults after three days.

## Reviewer notes

### Mechanism

The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders higher caps for it. After the wait it lends the vault's cash there, with what the real markets can pay back, and borrows it all. Morpho's registry of adapters doesn't stop this: the vault's own adapter does the lending.

Rating: the owner can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xe8c9c99ecad0686a14a00d8521c572281e938008: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1. The vaults' deposits were $768.2 million.
- Two amounts: $768.2 million is deposited, $248.6 million is what the run took. The difference is out on loan in real markets; only the vaults' idle cash and what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: each vault has one to three sentinels, 0x9e396de3 (also its curator), 0x74d1672d and 0x13de0cee, who can cancel an ordered change. The new owner removes them in the same transaction. In the run their attempts to cancel then fail, so only depositors can still react, by leaving.
- Nothing stands between the owner and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Its key has sent transactions of its own.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).
