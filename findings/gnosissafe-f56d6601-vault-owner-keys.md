---
id: gnosissafe-f56d6601-vault-owner-keys
format: 2
title: "Three forged keys can take the money in two Mix vaults at once"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take most deposits at once; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf56d660138815fc5d7a06cd0e1630225e788293d#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 17005743
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  fn: "getOwners()(address[])"
  is: ["0xc0cdb2ff3699de3c90beb7ec9f312a4b0dd9dbc1", "0xf0daaa720286868c8c7b235f450429c197cd579b", "0x5788f90196954a272347aee78c3b3f86f548d0a9", "0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213", "0xf2a980f072b14cf1b9b464f37fd5a95390f1064d", "0xffaa3cda4f169d33291dd9ddbea8578d1398430e", "0xf872703f1c8f93fa186869bac83bac5a0c87c3c8"]
  says: "the seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xc0cdb2ff3699de3c90beb7ec9f312a4b0dd9dbc1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xf0daaa720286868c8c7b235f450429c197cd579b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x5788f90196954a272347aee78c3b3f86f548d0a9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xf2a980f072b14cf1b9b464f37fd5a95390f1064d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xffaa3cda4f169d33291dd9ddbea8578d1398430e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xf872703f1c8f93fa186869bac83bac5a0c87c3c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0xc0cdb2ff3699de3c90beb7ec9f312a4b0dd9dbc1"
  min: 115
  says: "this key has sent 115 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0xf0daaa720286868c8c7b235f450429c197cd579b"
  min: 125
  says: "this key has sent 125 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x5788f90196954a272347aee78c3b3f86f548d0a9"
  min: 939
  says: "this key has sent 939 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213"
  min: 97
  says: "this key has sent 97 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xf2a980f072b14cf1b9b464f37fd5a95390f1064d"
  min: 67
  says: "this key has sent 67 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0xffaa3cda4f169d33291dd9ddbea8578d1398430e"
  min: 2170
  says: "this key has sent 2,170 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0xf872703f1c8f93fa186869bac83bac5a0c87c3c8"
  min: 4083
  says: "this key has sent 4,083 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  fn: "nonce()(uint256)"
  is: 491
  says: "the Safe has run 491 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: owner-of-1
  call: "0x29bcfed246ce37319d94eba107db90c453d4c43d"
  fn: "owner()(address)"
  is: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  says: "this Safe owns the vault"
  for: [what, evidence-2, justification]
- id: name-1
  call: "0x29bcfed246ce37319d94eba107db90c453d4c43d"
  fn: "name()(string)"
  is: "WETH Mix Yield Token"
  says: "the vault's own name"
  for: [what]
- id: deposits-1
  call: "0x29bcfed246ce37319d94eba107db90c453d4c43d"
  fn: "totalAssets()(uint256)"
  is: 10743791802884014946560
  says: "the vault counts 10,744 WETH of deposits"
  for: [what, whose, notes]
- id: no-wait-adapter-1
  call: "0x29bcfed246ce37319d94eba107db90c453d4c43d"
  fn: "timelock(bytes4)(uint256)"
  args: ["0x60d54d41"]
  is: 0
  says: "a new adapter needs no wait"
  for: [what, evidence-2, notes]
- id: no-wait-cap-1
  call: "0x29bcfed246ce37319d94eba107db90c453d4c43d"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 0
  says: "a higher limit needs no wait"
  for: [what, evidence-2, notes]
- id: no-wait-allocator-1
  call: "0x29bcfed246ce37319d94eba107db90c453d4c43d"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xb192a84a"]
  is: 0
  says: "naming who moves the money needs no wait"
  for: [what, evidence-2, notes]
- id: owner-of-2
  call: "0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5"
  fn: "owner()(address)"
  is: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  says: "this Safe owns the vault"
  for: [what, evidence-2, justification]
- id: name-2
  call: "0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5"
  fn: "name()(string)"
  is: "USDC Mix Yield Token"
  says: "the vault's own name"
  for: [what]
- id: deposits-2
  call: "0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5"
  fn: "totalAssets()(uint256)"
  is: 8287931094038
  says: "the vault counts 8,287,931 USDC of deposits"
  for: [what, whose, notes]
- id: no-wait-adapter-2
  call: "0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5"
  fn: "timelock(bytes4)(uint256)"
  args: ["0x60d54d41"]
  is: 0
  says: "a new adapter needs no wait"
  for: [what, evidence-2, notes]
- id: no-wait-cap-2
  call: "0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xf6f98fd5"]
  is: 0
  says: "a higher limit needs no wait"
  for: [what, evidence-2, notes]
- id: no-wait-allocator-2
  call: "0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5"
  fn: "timelock(bytes4)(uint256)"
  args: ["0xb192a84a"]
  is: 0
  says: "naming who moves the money needs no wait"
  for: [what, evidence-2, notes]
- id: taken-over
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  data: "0x6a76120200000000000000000000000029bcfed246ce37319d94eba107db90c453d4c43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3464e6e6e7d5bba44a93f1ef8437a19485fb7ea741d809b37c47954cc94981ba93c7842b621af6760847639bf50960938b6beb49a1d5c62d94fee5d3a92f14b271c776f7b401634c71137561a5c2af6d19925de7822041444b0314c790b79faf5c7495f15b8551330bda8cd6e63367a2b0349c9ed8648afb6d279fba9ea672c64631b43e45f2f92b1a1b34a8f19461f10b8f7a15fd8d30863ce04a14204658c5a96b46ba7b43a82c9ee88cec25097f284b9fa5adf0212fef6660f29b0f679c28f92d21c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf56d660138815fc5d7a06cd0e1630225e788293d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, it hands a vault to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  data: "0x6a76120200000000000000000000000029bcfed246ce37319d94eba107db90c453d4c43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3464e6e6e7d5bba44a93f1ef8437a19485fb7ea741d809b37c47954cc94981ba93c7842b621af6760847639bf50960938b6beb49a1d5c62d94fee5d3a92f14b271c776f7b401634c71137561a5c2af6d19925de7822041444b0314c790b79faf5c7495f15b8551330bda8cd6e63367a2b0349c9ed8648afb6d279fba9ea672c64631b43e45f2f92b1a1b34a8f19461f10b8f7a15fd8d30863ce04a14204658c5a96b46ba7b43a82c9ee88cec25097f284b9fa5adf0212fef6660f29b0f679c28f92d21c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  data: "0x6a76120200000000000000000000000029bcfed246ce37319d94eba107db90c453d4c43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002413af4035000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3464e6e6e7d5bba44a93f1ef8437a19485fb7ea741d809b37c47954cc94981ba93c7842b621af6760847639bf50960938b6beb49a1d5c62d94fee5d3a92f14b271c776f7b401634c71137561a5c2af6d19925de7822041444b0314c790b79faf5c7495f15b8551330bda8cd6e63367a2b0349c9ed8648afb6d279fba9ea672c64631b43e45f2f92b1a1b34a8f19461f10b8f7a15fd8d30863ce04a14204658c5a96b46ba7b43a82c9ee88cec25097f284b9fa5adf0212fef6660f29b0f679c28f92d21c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf56d660138815fc5d7a06cd0e1630225e788293d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/58acaf498ccbc5a15ec6d56491fbbbf2ffc15b48/vault-owners/run-mix.txt"
  says: "the run on a fork: three test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/58acaf498ccbc5a15ec6d56491fbbbf2ffc15b48/vault-owners/MorphoV2Adapters.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c0cdb2ff3699de3c90beb7ec9f312a4b0dd9dbc1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c0cdb2ff3699de3c90beb7ec9f312a4b0dd9dbc1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: 3-of-7 plain-key Safe, no module, no guard (read); it owns both Mix vaults, timelocks 0 (read); taken-over passes, real owners and one short refused; swap-run on an unguarded Safe."
  claims: "2ab495fffd48e63a4e2c33a739537714e9ddcd15287371af625b40a420649672"
related: []
---

## What happens

This Safe owns the vaults WETH Mix and USDC Mix, which lend out depositors' money. It obeys three of its seven ECDSA keys. A quantum attacker who derives them takes over both vaults and sends about $17 million of their money to itself, with no wait.

## Evidence

- [This Safe](https://etherscan.io/address/0xf56d660138815fc5d7a06cd0e1630225e788293d#readProxyContract) needs three of its seven owners, all ECDSA keys.
- [WETH Mix](https://etherscan.io/address/0x29bcfed246ce37319d94eba107db90c453d4c43d#readContract) and [USDC Mix](https://etherscan.io/address/0x9b44efca3e2a707b63dc00ce79d646e5e5d24ba5#readContract) name this Safe as their owner. Neither makes the owner's changes wait.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/58acaf498ccbc5a15ec6d56491fbbbf2ffc15b48/vault-owners/run-mix.txt), three test keys take 8.29 million USDC and 5,685 WETH at once.

## Reviewer notes

### Mechanism

A new owner names itself curator and allocator. It calls the money back from the adapters through which the vault lends, adds an adapter it wrote itself and lends the money through that one, which passes it on.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf56d660138815fc5d7a06cd0e1630225e788293d: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.09 ETH + 5 priced tokens = $139
- `value.usd` is what the run took, with USDC at $1 and WETH at $1,534 by Aave's oracle. That is all of USDC Mix and 5,685 of 10,743 WETH; three of WETH Mix's adapters gave nothing back to the plain order the run uses, and one gave part.
- No wait: every step ran in the same block. The curator today is a contract; the new owner replaces it.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
