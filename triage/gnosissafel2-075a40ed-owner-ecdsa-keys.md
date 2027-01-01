---
id: gnosissafel2-075a40ed-owner-ecdsa-keys
format: 2
title: "Seven forged owner keys can empty this 7-of-14 Safe"
status: candidate
severity: MEDIUM
justification: "Seven forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x075a40ed069763a1f7cfaac646b96b2c14f8037a#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2145331
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getThreshold()(uint256)"
  is: 7
  says: "seven owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getOwners()(address[])"
  is: ["0xd929ff540680f067b6724a9f93ef686cfac5b502", "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200", "0x8e7c469746c638e3d622202c35f7d982c46ce12a", "0x3558e39c0f5b570d37dc323080cfa219148baf18", "0xa860079df3d99fefae9be96e479973cca54ec5ed", "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211", "0x10b070b01284a1405faa3a633697547d3db2b38d", "0x22b6eb86dc704e34b4c729cfeab6caa4f57efee7", "0xd7dd9b2af7eacb2db2b62d12da17bea9ff07770b", "0xcf27de5faf930b9630962748bce10c343200e507", "0x43d74e7abcb65d69a1308e60fe7a1df909b6a762", "0x540a75bb12460a9d0db19e22df3f18a44d35c379", "0x04a2684a46934504a62bdf9947af166f01bf14f8", "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"]
  says: "the fourteen owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd929ff540680f067b6724a9f93ef686cfac5b502"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8e7c469746c638e3d622202c35f7d982c46ce12a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x3558e39c0f5b570d37dc323080cfa219148baf18"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa860079df3d99fefae9be96e479973cca54ec5ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x10b070b01284a1405faa3a633697547d3db2b38d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x22b6eb86dc704e34b4c729cfeab6caa4f57efee7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xd7dd9b2af7eacb2db2b62d12da17bea9ff07770b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xcf27de5faf930b9630962748bce10c343200e507"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x43d74e7abcb65d69a1308e60fe7a1df909b6a762"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0x540a75bb12460a9d0db19e22df3f18a44d35c379"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-13
  code: "0x04a2684a46934504a62bdf9947af166f01bf14f8"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-14
  code: "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x075a40ed069763a1f7cfaac646b96b2c14f8037a"]
  is: 1820848469593783146249448
  says: "the Safe holds 1,820,848 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001819464b0f2e3fde9fce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c7eab4f612359cb9102ed1c898533fa9f7cba736250473627145360168f452a5915197fb34ee9b8f4922e58195a348c9066b7774ceb58eca46d74ae0c1b77ec8d91ce251959ad8621e33b25d7b7a2f95bd59f231ffd851630dfa4c4a595adc4bcaac15e17a246f685480180675705a6f64aecdd2a3e94d48ded074b4157867a49ff01cf1113cfff663f32f249fa177aa84f6dd07a41a962d484ca2be811144e0e12b750f591ef7ffe1560d3a98029a720211ff1dd5165030f0d58b3fb889e187141a8d1b1def3044ecfd93d5d15686137af6cf613237688e68cb76b1fa6e2add0f54a2aa602b6d23a3b09f2387c7f11998af49151ad4c49ba34ee5be25c21ef5045b4a541b2d0ee350aa04d1f53b19a3e637923f9a6cb69779495cd0de3e2549a76a65ca1e34b6bff1478a92afa287edc6f6f27b29bfbe28cca67454b43f4f1c1b897a5b881b5205d8da38d65f44d2fcee1122571b5eb8c8d6f4246479572f68ad40a9d46925785337adf7f819b3d2fa6fce56e63e0166f47b92524866739b76abd0f0a8f7c51ba7e351d1063940ee52f842346b52ce8aab705c6756438a81918848b809958d151d5d590546ef719dbe23e3e3f5f3b6c8940742aa259075d379c55b796a284dd71c00000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x075a40ed069763a1f7cfaac646b96b2c14f8037a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4be1ee6c32079353ec02354daa14849e74b78df90821f8811866b25d8590cb46": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with seven test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001819464b0f2e3fde9fce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c7eab4f612359cb9102ed1c898533fa9f7cba736250473627145360168f452a5915197fb34ee9b8f4922e58195a348c9066b7774ceb58eca46d74ae0c1b77ec8d91ce251959ad8621e33b25d7b7a2f95bd59f231ffd851630dfa4c4a595adc4bcaac15e17a246f685480180675705a6f64aecdd2a3e94d48ded074b4157867a49ff01cf1113cfff663f32f249fa177aa84f6dd07a41a962d484ca2be811144e0e12b750f591ef7ffe1560d3a98029a720211ff1dd5165030f0d58b3fb889e187141a8d1b1def3044ecfd93d5d15686137af6cf613237688e68cb76b1fa6e2add0f54a2aa602b6d23a3b09f2387c7f11998af49151ad4c49ba34ee5be25c21ef5045b4a541b2d0ee350aa04d1f53b19a3e637923f9a6cb69779495cd0de3e2549a76a65ca1e34b6bff1478a92afa287edc6f6f27b29bfbe28cca67454b43f4f1c1b897a5b881b5205d8da38d65f44d2fcee1122571b5eb8c8d6f4246479572f68ad40a9d46925785337adf7f819b3d2fa6fce56e63e0166f47b92524866739b76abd0f0a8f7c51ba7e351d1063940ee52f842346b52ce8aab705c6756438a81918848b809958d151d5d590546ef719dbe23e3e3f5f3b6c8940742aa259075d379c55b796a284dd71c00000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001819464b0f2e3fde9fce80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c7eab4f612359cb9102ed1c898533fa9f7cba736250473627145360168f452a5915197fb34ee9b8f4922e58195a348c9066b7774ceb58eca46d74ae0c1b77ec8d91ce251959ad8621e33b25d7b7a2f95bd59f231ffd851630dfa4c4a595adc4bcaac15e17a246f685480180675705a6f64aecdd2a3e94d48ded074b4157867a49ff01cf1113cfff663f32f249fa177aa84f6dd07a41a962d484ca2be811144e0e12b750f591ef7ffe1560d3a98029a720211ff1dd5165030f0d58b3fb889e187141a8d1b1def3044ecfd93d5d15686137af6cf613237688e68cb76b1fa6e2add0f54a2aa602b6d23a3b09f2387c7f11998af49151ad4c49ba34ee5be25c21ef5045b4a541b2d0ee350aa04d1f53b19a3e637923f9a6cb69779495cd0de3e2549a76a65ca1e34b6bff1478a92afa287edc6f6f27b29bfbe28cca67454b43f4f1c1b897a5b881b5205d8da38d65f44d2fcee1122571b5eb8c8d6f4246479572f68ad40a9d46925785337adf7f819b3d2fa6fce56e63e0166f47b92524866739b76abd0f0a8f7c51ba7e351d1063940ee52f842346b52ce8aab705c6756438a81918848b809958d151d5d590546ef719dbe23e3e3f5f3b6c8940742aa259075d379c55b796a284dd71c00000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x075a40ed069763a1f7cfaac646b96b2c14f8037a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d929ff540680f067b6724a9f93ef686cfac5b502000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x075a40ed069763a1f7cfaac646b96b2c14f8037a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d929ff540680f067b6724a9f93ef686cfac5b502000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "getOwners()(address[])"
  is: ["0x04a2684a46934504a62bdf9947af166f01bf14f8", "0x8e7c469746c638e3d622202c35f7d982c46ce12a", "0x624182a4c9e85ebd9292ecfd73ebc7afe0f33200", "0xd929ff540680f067b6724a9f93ef686cfac5b502", "0x91e2304f860914348d7b1b1a91cf1cc3d3cf3211", "0x78e490e94b9cbb4c36bbe5b23b1351986ae323e9", "0x79908116a1b1d5590bff1f8f66d1c4da70428870", "0xe5c807e6d1483ebd8ccd9bdf66c07a9ae9c1d501", "0xcf27de5faf930b9630962748bce10c343200e507"]
  says: "Safe 0x3e4cf109 has 7 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x3e4cf109bc992dfab580efe3779709fcb73da55c"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3e4cf109bc992dfab580efe3779709fcb73da55c"]
  is: 1951479991383
  says: "what 0x3e4cf109 holds in USDC, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safeproxy-3e4cf109-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that seven of its fourteen owners sign. All fourteen owners are ECDSA keys. A quantum attacker who derives seven of them can take all it holds, above all 1,820,848 sUSDS. Seven of the same keys also open one more Safe; the two hold about $4 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x075a40ed069763a1f7cfaac646b96b2c14f8037a#readProxyContract) needs seven of its fourteen owners; one of them carries an EIP-7702 delegation.
- In a simulation, seven test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x075a40ed069763a1f7cfaac646b96b2c14f8037a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 7 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- Sourcify and Etherscan (a Similar Match only) for 0x075a40ed069763a1f7cfaac646b96b2c14f8037a: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,740,000: 0.00 ETH + 4 priced tokens = $2,145,331
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: sUSDS $2.0M, USDC $104k; $2.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x3e4cf109 $2.0M. With this one's $2.1M, $4.2M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x04a2684a paid in $6.3M; the owners took out $3.6M. Three former owners count as owners. But most of what he paid in had just come to him over bridges, and a bridge payout is the money of whoever sent it on the other chain (census ruling on #7331). LayerZero Scan shows that he sent the USDT0 himself from Arbitrum, where the Safe at this same address had paid him about five minutes before. That Safe got 7,118,597.83 USDT0 from 0xaab59b61 and 1,326,682.67 from 0x4b5d841e, which nothing ties to an owner. The Arbitrum side was read by a helper of the census and is not re-run here. So nothing shows whose the money is.

### Questions

- Whose money is it? Who are 0xaab59b61 and 0x4b5d841e on Arbitrum, and where did their 8.4M USDT0 come from? Who burned the 993,668 USDC that Circle's bridge minted to the owner here? The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
- 2027-01-01: `whose` from operator back to open: the owner's money came over bridges, from accounts that nothing ties to him (#7331).
