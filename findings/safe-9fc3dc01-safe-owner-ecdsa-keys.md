---
id: safe-9fc3dc01-safe-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  name: "Safe"
  project: ethereum-foundation
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9fc3dc011b461664c835f2527fffb1169b3c213e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 105185809
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  fn: "getOwners()(address[])"
  is: ["0x5ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f", "0x379be87394421b6a18b19ba47cd98cc8d26b1f7a", "0x24bbc568dc89e4e57baf23b759989f3d6113bbaa", "0x26c3f6fd4f53a03ec8e54aca0c356112ca3ddec8", "0xd779332c5a52566dada11a075a735b18daa6c1f4"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x379be87394421b6a18b19ba47cd98cc8d26b1f7a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x24bbc568dc89e4e57baf23b759989f3d6113bbaa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x26c3f6fd4f53a03ec8e54aca0c356112ca3ddec8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd779332c5a52566dada11a075a735b18daa6c1f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  fn: "nonce()(uint256)"
  is: 62
  says: "the Safe has run 62 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9fc3dc011b461664c835f2527fffb1169b3c213e"]
  is: 20176053169328413738427
  says: "the Safe holds 20,176 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000445befc14316e4c05bb00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c320e5221eacc892da41f5e4cd96bb341173e9bdbe37707055de9f110a385e6f11373ca4c9d46a9a888d32e1ecc14e6b9f3f38d7f878099791f34fd44fbf52f0e81b2f2d38784693ce0f348b66288a8b523b164ea600a6e97f85266d75ab8e81a7bf5238e125846e146d433ba7fd13ffbdf5457d8573ef78020e70b84c4565ee5e671b2f0cc3e5d00341447a5e297e3af8d133cd8e5be19757a066b444bc38c60abf46588f9b3af5249496c19a1d15c956a49238cf7af45f4b539075d7e07fefb5e4541b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9fc3dc011b461664c835f2527fffb1169b3c213e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000445befc14316e4c05bb00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c320e5221eacc892da41f5e4cd96bb341173e9bdbe37707055de9f110a385e6f11373ca4c9d46a9a888d32e1ecc14e6b9f3f38d7f878099791f34fd44fbf52f0e81b2f2d38784693ce0f348b66288a8b523b164ea600a6e97f85266d75ab8e81a7bf5238e125846e146d433ba7fd13ffbdf5457d8573ef78020e70b84c4565ee5e671b2f0cc3e5d00341447a5e297e3af8d133cd8e5be19757a066b444bc38c60abf46588f9b3af5249496c19a1d15c956a49238cf7af45f4b539075d7e07fefb5e4541b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000445befc14316e4c05bb00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c320e5221eacc892da41f5e4cd96bb341173e9bdbe37707055de9f110a385e6f11373ca4c9d46a9a888d32e1ecc14e6b9f3f38d7f878099791f34fd44fbf52f0e81b2f2d38784693ce0f348b66288a8b523b164ea600a6e97f85266d75ab8e81a7bf5238e125846e146d433ba7fd13ffbdf5457d8573ef78020e70b84c4565ee5e671b2f0cc3e5d00341447a5e297e3af8d133cd8e5be19757a066b444bc38c60abf46588f9b3af5249496c19a1d15c956a49238cf7af45f4b539075d7e07fefb5e4541b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9fc3dc011b461664c835f2527fffb1169b3c213e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9fc3dc011b461664c835f2527fffb1169b3c213e"]
  is: 20176053169328413738427
  says: "the Safe holds 20,176 ETH"
  for: [what, notes]
- id: taken-2
  call: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  data: "0x6a761202000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000445befc14316e4c05bb00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3c845efe0f5e9ccef5bf4371a63a341186d8625049327667278699364b17a1e325fad2ea0e54d6fc3f6e97c2936271c51114e764e633cea38dd388ce3aa81ad6e1c1c67acf1591825232a1a9f32865e1efe68eb71d6aa232bf8fb80caf361d6606b2c3771ac8a00621037f4fadd49351c8588c343ede831016baf3606b18087b1991b3d955fe4b3c24e7919b4dd362bb3e2e3aca21c19602348486dced172ee066f303ccba52bb42487f02b1c92e9c3faf6b3383d682ad227843f93460e2cfd144a351c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9fc3dc011b461664c835f2527fffb1169b3c213e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 20,176 ETH to a stranger"
  for: [what, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9fc3dc011b461664c835f2527fffb1169b3c213e"]
  is: 22930047989985
  says: "the Safe holds 22,930,048 USDC"
  for: [what, notes]
- id: holds-3
  call: "0xfa1fdbbd71b0aa16162d76914d69cd8cb3ef92da"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9fc3dc011b461664c835f2527fffb1169b3c213e"]
  is: 10360451736845614889772
  says: "the Safe holds 10,360 aEthLidoWETH"
  for: [what, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/790a5d7d48468bd74617632283f9286aa4512b34/money-owners/ethereum-foundation.md"
  says: "the Ethereum Foundation announced this exact address as its own Safe; and who paid in"
  for: [project, whose, notes]
- id: paid-1
  logs: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000de0b295669a9fd93d5f28d9ec85e40f4cb697bae"]
  from: 21804482
  to: 21804482
  count: 1
  has: "0a968163f0a57b400000"
  says: "the announced payment: 50,000 ETH from 0xde0b2956"
  for: [whose, notes]
- id: paid-2
  logs: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000c06145782f31030db1c40b203be6b0fd53410b6d"]
  from: 24374617
  to: 24374617
  count: 1
  has: "021e19e0c9bab2400000"
  says: "10,000 ETH from the Safe 0xc0614578"
  for: [whose, notes]
- id: paid-3
  logs: "0x9fc3dc011b461664c835f2527fffb1169b3c213e"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000c06145782f31030db1c40b203be6b0fd53410b6d"]
  from: 24851873
  to: 24851873
  count: 1
  has: "032d26d12e980b600000"
  says: "15,000 ETH from the same Safe"
  for: [whose, notes]
- id: payer-paid
  logs: "0xc06145782f31030db1c40b203be6b0fd53410b6d"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000de0b295669a9fd93d5f28d9ec85e40f4cb697bae"]
  from: 23627224
  to: 23627224
  count: 1
  has: "21e19e0c9bab24000000"
  says: "that Safe had got 160,000 ETH from 0xde0b2956"
  for: [whose, notes]
- id: paid-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000cd531ae9efcce479654c4926dec5f6209531ca7b", "0x0000000000000000000000009fc3dc011b461664c835f2527fffb1169b3c213e"]
  from: 24993955
  to: 24994672
  count: 2
  has: "14d8cde79e00"
  says: "two USDC payments from 0xcd531ae9, 100 and 22,921,400: the price of 10,000 ETH at $2,292.15"
  for: [whose, notes]
- id: before-sale
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9fc3dc011b461664c835f2527fffb1169b3c213e"]
  is: 13843790874613600106226
  at: 25001466
  says: "the Safe's ether the day after, before it delivered"
  for: [whose, notes]
- id: after-sale
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x9fc3dc011b461664c835f2527fffb1169b3c213e"]
  is: 3843790874613600106226
  at: 25001467
  says: "one block later it holds 10,000 ETH less"
  for: [whose, notes]
- id: shared-owner
  call: "0xde0b295669a9fd93d5f28d9ec85e40f4cb697bae"
  fn: "isOwner(address)(bool)"
  args: ["0x5ed8cee6b63b1c6afce3ad7c92f4fd7e1b8fad9f"]
  is: true
  at: 21804482
  says: "an owner of this Safe also owns 0xde0b2956"
  for: [whose, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: r-9fc3dc01, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): a 3-of-5 Safe 1.4.1 ($80.6M: 20,176 ETH and 22.93M USDC)
    whose five owners are plain ECDSA keys, all exposed; no module or guard; fix: swapOwner to post-quantum signer
    contracts answering the legacy isValidSignature(bytes,bytes). Two refuters agree; Claude read the sheet.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: three owner approvals are needed, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "160fb42eb3aa1cda2d38e51028248de5a7b21b31be80d6c0c363811dedb3fe44"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,738,500: the Safe is a Safe 1.3.0 proxy needing three of its five plain ECDSA owners, with no module and no guard; it holds 20,176 ETH, 22,930,048 USDC and 10,360 aEthLidoWETH; three test keys in the owners' places send all its ETH to a stranger while the real owners and one key fewer are refused; swapOwner puts a contract in an owner's place only through a Safe self-call. whose operator: the Ethereum Foundation named this Safe as its own; 50,000 ETH came from 0xde0b2956 (paid-1) and 25,000 ETH plus 10,000 WETH from Safe 0xc0614578, whose ether all came from 0xde0b2956 (paid-2, paid-3, payer-paid; shared owner 0x5ed8cee6 owns 0xde0b2956); and the 22,921,500 USDC from 0xcd531ae9 is the price of 10,000 ETH the Foundation sold: two USDC payments of 100 and 22,921,400 (paid-usdc) equal 10,000 at $2,292.15 to the dollar, and the Safe delivered 10,000 ETH the next day at block 25,001,467 (before-sale, after-sale). Sale proceeds of the Foundation's own ether are the operator's (#6922; #6921)."
  claims: "513fd6c63b34a4a0640e6748409a7715ec42f90988732dc7d93e6586f380a076"
- who: "skylenet:T-01a2d47c-40ff-7619-aa03-ffc3249fc7a6, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $105,185,809 matches the tool and an independent read at block 26,738,500: $43,754,750 of aToken, spToken and vault deposits plus the unchanged $61,431,058; every check re-ran ok."
  claims: "3bb275c3ee87336a258b428141e63ca236641f625322fd375d86dbd53353a8b9"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 20,176 ETH, 22,930,048 USDC and 10,360 aEthLidoWETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9fc3dc011b461664c835f2527fffb1169b3c213e#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x9fc3dc011b461664c835f2527fffb1169b3c213e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 20,176.05 ETH + 7 priced tokens = $105,185,809, of it $43,754,750 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 20,176 ETH ($30.9M), 22,930,048 USDC ($22.9M), 10,360 aEthLidoWETH ($15.9M), 10,324 spWETH ($15.8M), 5,105,852 DAI ($5.1M), 2,601 steakETH ($4.2M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: the Ethereum Foundation's own. [Its announcement](https://x.com/icebearhww/status/1881413731780821405) gives this address and the 50,000 ETH that came from 0xde0b2956 (named, paid-1). The next largest payer, the Safe 0xc0614578, sent 25,000 ETH and 10,000 WETH, and all its own ether came from 0xde0b2956 (paid-2, paid-3, payer-paid). The 22,921,500 USDC from 0xcd531ae9 is the price of ether it sold: the Foundation [announced](https://x.com/ethereumfndn/status/2050260388046836177) 10,000 ETH at $2,292.15, which is that sum to the dollar, and the Safe delivered the ether the next day (paid-usdc, before-sale, after-sale). Read from Etherscan's full lists up to block 26,738,500.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the old value rested on a count of signatures, not on who paid in (#6921).
- 2027-01-01: `project` and `whose` set: the Ethereum Foundation named the Safe as its own (#209).
- 2027-01-01: the USDC tied to the Foundation's sale of 10,000 ETH, after skylenet's reading on #7164.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
