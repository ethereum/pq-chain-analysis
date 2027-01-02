---
id: safe-7ee29373-safe-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7ee29373f075ee1d83b1b93b4fe94ae242df5178#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 35759533
  whose: mixed
  basis: held
activity:
  txs_90d: 47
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
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  fn: "getOwners()(address[])"
  is: ["0xfb528e61ba53f15bbca95cc651b72acdfd5223db", "0x1af9fbf40b4361442318cda24b00fe96b1174db5", "0xbbbb5ebdc5f75dfa3723df38fb7eae587692df23", "0xee1a28b54f3532927950cba66a2cda33c69a8107", "0xc6badce2f5e10db90d74dbe023768259ec4699c7"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfb528e61ba53f15bbca95cc651b72acdfd5223db"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1af9fbf40b4361442318cda24b00fe96b1174db5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbbbb5ebdc5f75dfa3723df38fb7eae587692df23"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xee1a28b54f3532927950cba66a2cda33c69a8107"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc6badce2f5e10db90d74dbe023768259ec4699c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  fn: "nonce()(uint256)"
  is: 142
  says: "the Safe has run 142 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xd57588c73715b65e0ead36ae06c15644169501b7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  is: 36439686406726832758709
  says: "the Safe holds 36,440 ctwstETH+"
  for: [what, evidence-3]
- id: taken
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  data: "0x6a761202000000000000000000000000d57588c73715b65e0ead36ae06c15644169501b70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000007b7663c592f5f4a1fb50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c370163284cc705358f06ed5018d53c72fb37cc2c59f7a0850e8cf6927d4f6f65c5094e8cf413c77b3003bbf26bc0cf39299ca0f2c55711da48d0a9bcce2947c231bdef2e3c147107939ceda42298b32c0b86757af7ea2ec8dfa65656456fea71bf73a857966682c38b68341b4bf5361eefa705c8809694652fbd9d481fd526f533c1bcd71ef35befe9165c83d4dd706da10f80b36fe2d309c63434c977bb0824782e912034dd193103df052faf731ae46f5971bbdcc433fd7a2702160cab0fb08b6d91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ctwstETH+ to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  data: "0x6a761202000000000000000000000000d57588c73715b65e0ead36ae06c15644169501b70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000007b7663c592f5f4a1fb50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c370163284cc705358f06ed5018d53c72fb37cc2c59f7a0850e8cf6927d4f6f65c5094e8cf413c77b3003bbf26bc0cf39299ca0f2c55711da48d0a9bcce2947c231bdef2e3c147107939ceda42298b32c0b86757af7ea2ec8dfa65656456fea71bf73a857966682c38b68341b4bf5361eefa705c8809694652fbd9d481fd526f533c1bcd71ef35befe9165c83d4dd706da10f80b36fe2d309c63434c977bb0824782e912034dd193103df052faf731ae46f5971bbdcc433fd7a2702160cab0fb08b6d91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  data: "0x6a761202000000000000000000000000d57588c73715b65e0ead36ae06c15644169501b70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000007b7663c592f5f4a1fb50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c370163284cc705358f06ed5018d53c72fb37cc2c59f7a0850e8cf6927d4f6f65c5094e8cf413c77b3003bbf26bc0cf39299ca0f2c55711da48d0a9bcce2947c231bdef2e3c147107939ceda42298b32c0b86757af7ea2ec8dfa65656456fea71bf73a857966682c38b68341b4bf5361eefa705c8809694652fbd9d481fd526f533c1bcd71ef35befe9165c83d4dd706da10f80b36fe2d309c63434c977bb0824782e912034dd193103df052faf731ae46f5971bbdcc433fd7a2702160cab0fb08b6d91b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fb528e61ba53f15bbca95cc651b72acdfd5223db000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fb528e61ba53f15bbca95cc651b72acdfd5223db000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xe7e9694b754c4d4f7e21faf7223f6fa71abaeb10296a4c43a54a7977149687d2", "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  is: [0, 44879858837138945177, 80604309149784340231334]
  says: "the Safe has 80,604 wstETH in Morpho"
  for: [what, notes]
- id: taken-2
  call: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  data: "0x6a761202000000000000000000000000bbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000001048720316d000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000095db30fab9a3754e42423000df27732cb2396992000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad60000000000000000000000000000000000000000000000000888c8bfd7e5e3f67a530000000000000000000000007ee29373f075ee1d83b1b93b4fe94ae242df5178000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32dccd28830b86a66ba7e3892c2bcedc1a649d7a132485c54f99fc2b7f9012643716ee7e008c18bdfef085cfcb1b401d6d53b1a275304ce50d8148b756fb63a411b06bf2283f4dea65efb5c444a8d098a16366bd79d2b0bb5f7c307a9d5157ac92415985771083175c52096cdcf412ae893ada3b42f28f97a3d0d921d5dda30c1c41c70a6982111a9a71a739c17d3e74838c5b63928526b589668277ad0324483c04a5fbe0075c3d459aeb7afbd2ba1bbcab30349237f283f00b743891080373223e11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also take 40,302 wstETH out of Morpho"
  for: [what, notes]
- id: morpho-most
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x8720316d000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000095db30fab9a3754e42423000df27732cb2396992000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad60000000000000000000000000000000000000000000000000a55740b8684d68000000000000000000000000000007ee29373f075ee1d83b1b93b4fe94ae242df51780000000000000000000000009999999999999999999999999999999999999999"
  from: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  is: "0x"
  says: "called by the Safe, Morpho lets 48,800 wstETH go to a stranger with the loan still open"
  for: [notes]
- id: morpho-limit
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x8720316d000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca000000000000000000000000095db30fab9a3754e42423000df27732cb2396992000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000bef55718ad60000000000000000000000000000000000000000000000000a5adfd2e4b2399000000000000000000000000000007ee29373f075ee1d83b1b93b4fe94ae242df51780000000000000000000000009999999999999999999999999999999999999999"
  from: "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"
  reverts_with: "insufficient collateral"
  says: "it refuses 48,900 while the loan is open"
  for: [notes]
- id: holds-3
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  is: 29697304248490502573354
  says: "the Safe holds 29,697 aEthweETH"
  for: [what, notes]
- id: debt-aave3
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  is: [5063511104385087, 1481507040136025, 2468031621284342, 8100, 7800, 2768426939355896152]
  says: "Aave counts $50.6M of this Safe's deposits and $14.8M of its debt"
  for: [what, justification, notes]
- id: debt-morpho-e7e9
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xe7e9694b754c4d4f7e21faf7223f6fa71abaeb10296a4c43a54a7977149687d2", "0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  is: [0, 44879858837138945177, 80604309149784340231334]
  says: "the Safe owes Morpho in this market: the middle number is its share of the loans"
  for: [what, justification, notes]
- id: paid-by-1
  logs: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c6badce2f5e10db90d74dbe023768259ec4699c7", "0x0000000000000000000000007ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  from: 23984118
  to: 23984118
  min: 1
  has: "00000000000000000000000000000000000000000000065a4da25d3016c00000"
  says: "owner 0xc6badce2 paid 30,000 aEthwstETH into the Safe"
  for: [whose, notes]
- id: bridged-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006c96de32cea08842dcc4058c14d3aaad7fa41dee", "0x0000000000000000000000007ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  from: 24026601
  to: 24026601
  min: 1
  has: "0000000000000000000000000000000000000000000000000001c6a45482f0e5"
  says: "499,884,071 USDT came in through USDT0's bridge contract"
  for: [whose, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e8e6f19c0272111647a609692a7b310909bb8fc1/safe-cards/whose/safe-7ee29373.md"
  says: "who paid in and took out, and the owners' share of what it holds today, with and without the bridged USDT"
  for: [whose, notes]
- id: holds-note-1
  call: "0xa3fe5c7596024e6811e14f029937d5bd8ae485b3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7ee29373f075ee1d83b1b93b4fe94ae242df5178"]
  is: 39987069703400
  says: "the Safe holds 39,987,070 thUSD"
  for: [notes]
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
- who: r-7ee29373, the row's refuter
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Kev''s first-study finding, MEDIUM (PQ-12): a 3-of-5 Safe 1.4.1 (about .09M, 5.01M USDT) whose five
    owners are plain ECDSA keys, at least three exposed (two by nonce, all three by recovering a real executed transaction''s
    signatures, reproduced by the second refuter); no module or guard. Fix: swapOwner to post-quantum signer contracts
    answering the legacy isValidSignature(bytes,bytes). Two refuters agree; Claude read the sheet.'
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: three owner approvals are needed, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "09263577b3fe202f533eddb6ad9927a21a05c577bc3119d44c16a4bf69bc2a1f"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 80,604 wstETH in Morpho, 36,440 ctwstETH+ and 29,697 aEthweETH, less the $52.3M it owes Morpho and $14.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7ee29373f075ee1d83b1b93b4fe94ae242df5178#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ctwstETH+](https://etherscan.io/address/0xd57588c73715b65e0ead36ae06c15644169501b7?a=0x7ee29373f075ee1d83b1b93b4fe94ae242df5178) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x7ee29373f075ee1d83b1b93b4fe94ae242df5178: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.04 ETH + 3 priced tokens = $35,759,533, of it $35,748,566 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 80,604 wstETH in Morpho ($154.5M), 36,440 ctwstETH+ ($69.8M), 29,697 aEthweETH ($50.6M), 39,987,070 thUSD ($39.9M). It owes $52.3M to Morpho and $14.8M to Aave. `value.usd` counts only the Aave deposit net of its debt, and a little else. It leaves out about $212M: $102.2M in Morpho net of the loan, the ctwstETH+ and the thUSD (holds-1, debt-morpho-e7e9). The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else. It takes half of the wstETH out of Morpho (taken-2). Up to about 48,800, $93.5M, can leave with the loan still open (morpho-most, morpho-limit).
- Whose money: owner 0xc6badce2 paid in aEthwstETH, worth $474.3M at the block's prices; paid-by-1 is one payment. 499,884,071 USDT came in over a bridge from another chain (bridged-in), and nothing shows who sent it there. Of what the Safe holds today, 48% is the owners' by three ways of counting if that USDT was someone else's, and 99% if it was theirs (who-paid). So part is the owners' own and part isn't shown to be.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: written again at block 26,738,500, with a check for each owner and a run with test keys (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` changed from users to mixed, with a reading of who paid in (#6921); 2027-01-01: read again against what it holds today.
- 2027-01-02: `value.usd` now counts the Aave deposit, net of debt (#6905).
