---
id: gnosissafe-e84a0618-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can take the money of this 4-of-9 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe84a061897afc2e7ff5fb7e3686717c528617487#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 49496003
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  fn: "getOwners()(address[])"
  is: ["0x43739f914ec7ea77e93c98e95ebbf6ae38491a9f", "0x77dc4fe1099731f6cafc73eb5445c110392a3f5b", "0x12d430e5496da14a84336e4e0567fdd3f72763ec", "0xa797ddd92c5cb20d8a869e023a59384d280cea2b", "0x5add41117904443b0244fec3bcf806bb57b6e942", "0x20b3e8ef1b243d71be01a4e2a300c63ff5162ead", "0xc4cc2d4a1170d0d676ca993a46d336acba0a5962", "0xcfc403ae995d11ac2a2112cded1241802582e12c", "0xe17a8f9994354dc4a10557df75b45159dbf39bfd"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x43739f914ec7ea77e93c98e95ebbf6ae38491a9f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x77dc4fe1099731f6cafc73eb5445c110392a3f5b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x12d430e5496da14a84336e4e0567fdd3f72763ec"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa797ddd92c5cb20d8a869e023a59384d280cea2b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5add41117904443b0244fec3bcf806bb57b6e942"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x20b3e8ef1b243d71be01a4e2a300c63ff5162ead"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xc4cc2d4a1170d0d676ca993a46d336acba0a5962"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xcfc403ae995d11ac2a2112cded1241802582e12c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xe17a8f9994354dc4a10557df75b45159dbf39bfd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  fn: "nonce()(uint256)"
  is: 1101
  says: "the Safe has run 1,101 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe84a061897afc2e7ff5fb7e3686717c528617487"]
  is: 42719159879037048993619
  says: "the Safe holds 42,719 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000242f3dbe98b309c8dd40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001042612caaa3ec62e850e2240a98613dce07be182f0f70d17cee050b786c4fd397e13da680c557c520cdd941b7a6ab47fc1565d0c39f01f1fb7e286c7d0459824b11befee97d3c0affed35ce6878c29e15037e38aec6fb8597179757704e47a6c3ff36a545d522b136fc4886434128d9d3a427701550dbe86b03c6988d82a7bc3f2391bdff697f3109fb72f8de940eaf25921a45bb7cbd7ddb33f077fddd8d8c0be47fe4e20aa8a3f96efe3da7f9104f07693f33ed4024fa0dea2e3fd01677660401c331c96dc1734236aadbc1d0f753871a10830a8f591f8917c1947303cfc8e04fda11d6fb8325e2a68be8cf38146503e930d15b1a07b2457f2e0c8b4a5ae445736097f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe84a061897afc2e7ff5fb7e3686717c528617487":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send 10,680 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000242f3dbe98b309c8dd40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001042612caaa3ec62e850e2240a98613dce07be182f0f70d17cee050b786c4fd397e13da680c557c520cdd941b7a6ab47fc1565d0c39f01f1fb7e286c7d0459824b11befee97d3c0affed35ce6878c29e15037e38aec6fb8597179757704e47a6c3ff36a545d522b136fc4886434128d9d3a427701550dbe86b03c6988d82a7bc3f2391bdff697f3109fb72f8de940eaf25921a45bb7cbd7ddb33f077fddd8d8c0be47fe4e20aa8a3f96efe3da7f9104f07693f33ed4024fa0dea2e3fd01677660401c331c96dc1734236aadbc1d0f753871a10830a8f591f8917c1947303cfc8e04fda11d6fb8325e2a68be8cf38146503e930d15b1a07b2457f2e0c8b4a5ae445736097f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000242f3dbe98b309c8dd40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001042612caaa3ec62e850e2240a98613dce07be182f0f70d17cee050b786c4fd397e13da680c557c520cdd941b7a6ab47fc1565d0c39f01f1fb7e286c7d0459824b11befee97d3c0affed35ce6878c29e15037e38aec6fb8597179757704e47a6c3ff36a545d522b136fc4886434128d9d3a427701550dbe86b03c6988d82a7bc3f2391bdff697f3109fb72f8de940eaf25921a45bb7cbd7ddb33f077fddd8d8c0be47fe4e20aa8a3f96efe3da7f9104f07693f33ed4024fa0dea2e3fd01677660401c331c96dc1734236aadbc1d0f753871a10830a8f591f8917c1947303cfc8e04fda11d6fb8325e2a68be8cf38146503e930d15b1a07b2457f2e0c8b4a5ae445736097f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe84a061897afc2e7ff5fb7e3686717c528617487":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000043739f914ec7ea77e93c98e95ebbf6ae38491a9f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000043739f914ec7ea77e93c98e95ebbf6ae38491a9f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xe84a061897afc2e7ff5fb7e3686717c528617487"]
  is: [10385522826757259, 5427121911053330, 2755631524148714, 8179, 7879, 1565173661263486975]
  says: "Aave counts $103.9M of this Safe's deposits and $54.3M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe84a061897afc2e7ff5fb7e3686717c528617487"]
  is: 12750692433021657331577
  says: "the Safe holds 12,751 aEthweETH"
  for: [what, notes]
- id: taken-2
  call: "0xe84a061897afc2e7ff5fb7e3686717c528617487"
  data: "0x6a761202000000000000000000000000bdfa7b7893081b35fb54027489e2bc7a382751290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000002b337676bc4f51ab779000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104905afb200aa2567fe947f6d00202e880328e4e75f38070eb1c4bdec766cc69db39d391e83bf07cc13617b485aad9d73ae4e2f4751f788ff95f9abdeae6edce7f1b50c0dfadaf92e11969463006184ea901ea41c640974b5069ffea3ff0c77432917009fc5ef7ec45f3f418131b853df1ae68e109022f5bcff4d679018fa0485cf61c10281f13aad0af7b13dfdb1fea9350be18ffa9c1dba51d432c5ae876822261b3457d6dd984ec6160e956784233381756341e4d705e00b1df2bc5a0caadec255a1b430d5060cfb44bcce351499e51e0495cc1427c37dcb353683afe4b9035f42b4673bb844416da9aa4e856a518520ac4bd230a90ee43e451b034568bcc640a2bf91b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe84a061897afc2e7ff5fb7e3686717c528617487":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 12,751 aEthweETH to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, the forged-owner runs and the swap runs, all re-read; whose: mixed, read under the census's ruling of 17:10 on #6709 from the Safe's whole life: the payers it names include accounts that meet no limb, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "2a0459d34c1317108db1089a35c0f1353f56b43b15d9fb651cdb757a3b6f3678"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, the forged-owner runs and the swap runs, all re-read; whose: mixed, with the figures of the recount on #6709 that main now carries: the payers it names include accounts that meet no limb, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "ed52f8ce75f418b15d80210ac504bc3186e34fa9c97fd77846fedd4625e6785e"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: 4-of-9 plain ECDSA owners, no modules or guard, 42,719 aEthwstETH and 12,751 aEthweETH held, $54.3M Aave debt; test keys move them."
  claims: "ead8ce659deed4d81049e2140f83bd82d0d11ad9f5d525d6ccf3fd935fcea55d"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $49,496,003 equals the tool's figure (deposits net of debt); aEthwstETH $82.1M and aEthweETH $21.7M less Aave's $54.3M is $49.5M; changed text matches; nothing else changed."
  claims: "d81c96d94fee315d74752674e196b7ca10a0049e0d9a50448458ba21dfd9597e"
related: []
---

## What happens

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take what it holds, above all 42,719 aEthwstETH and 12,751 aEthweETH, less the $54.3M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe84a061897afc2e7ff5fb7e3686717c528617487#readProxyContract) needs four of its nine owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send 10,680 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0xe84a061897afc2e7ff5fb7e3686717c528617487) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- value at block 26,738,500: 6.17 ETH + 6 priced tokens = $49,496,003, of it $49,312,125 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 42,719 aEthwstETH ($82.1M), 12,751 aEthweETH ($21.7M), 19,837,408 BAT ($1.2M), 262 eETH ($0.4M), 95.99 rsETH ($0.2M), 1,210 UNI-V2 ($93k). It owes $54.3M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $103.9M of deposits against $54.3M of debt, so $49.6M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in nothing and took out $3k. 0x6af5117a left $15.9M, 0xa425f914 left $1.5M and 0x428a719a left $275k, and each had sent ETH to an owner who then ran the Safe. Other accounts left $112.1M, the largest 0x6decd32f with $50.1M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: #6656: confirmed again after the recount by a second reader (not the finder): owners and threshold, no module and no guard, every fact and check re-read at the block; whose read under the census's ruling of 17:10 on #6709, with nothing on the card or on chain against it; MEDIUM stands.
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
