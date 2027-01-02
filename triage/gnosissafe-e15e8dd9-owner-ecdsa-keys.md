---
id: gnosissafe-e15e8dd9-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2863671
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
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  fn: "getOwners()(address[])"
  is: ["0x10395903bfbf4ef877e43f8e6a56591d9cd1a201", "0x610dc41afca9203194c03b45d887f06ff3eed9f4", "0xfac02434a24fe1341137b750804814663899b6c9", "0xed3aa2e02a555c5d07c0812ab6179dc6a43ae835", "0x179122484a1345b1cb036f4b27d98b6ddad54442", "0x17a8af6d945d04d9ba7863657737f8419677935f", "0x37914e1caf9e5a1a69b5bcd56aad46ca0c167949"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x10395903bfbf4ef877e43f8e6a56591d9cd1a201"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x610dc41afca9203194c03b45d887f06ff3eed9f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xfac02434a24fe1341137b750804814663899b6c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xed3aa2e02a555c5d07c0812ab6179dc6a43ae835"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x179122484a1345b1cb036f4b27d98b6ddad54442"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x17a8af6d945d04d9ba7863657737f8419677935f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x37914e1caf9e5a1a69b5bcd56aad46ca0c167949"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  fn: "nonce()(uint256)"
  is: 27
  says: "the Safe has run 27 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"]
  is: 1158947499551
  says: "the Safe holds 1,158,947 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010dd6a76e1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3799873abffebc369cfbc390b1dda52ae1672f7a6bbda9ae2c032e9ec09f01279196c36ad62f0fe644f4220e49460f6f13cd9629692e09db76eb599fbf538efc31c033261ef171a737ebc9a0a178dd4660cdb615a0c6aa9daf68a74d73aaeb0023038b1c148e0db9056a45b798c4cf97519bddb9d7fd99fd1276be14cbbdf7d46051b43cd429ec5f04cb43538018d31de25af2aa8dcc9c1eebb629ba8858bf1f792576b451b9a448bdd7c53fd55a4e5af5d262d87a7d001dc4e0ea3d8a00b4b5e23e51b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010dd6a76e1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3799873abffebc369cfbc390b1dda52ae1672f7a6bbda9ae2c032e9ec09f01279196c36ad62f0fe644f4220e49460f6f13cd9629692e09db76eb599fbf538efc31c033261ef171a737ebc9a0a178dd4660cdb615a0c6aa9daf68a74d73aaeb0023038b1c148e0db9056a45b798c4cf97519bddb9d7fd99fd1276be14cbbdf7d46051b43cd429ec5f04cb43538018d31de25af2aa8dcc9c1eebb629ba8858bf1f792576b451b9a448bdd7c53fd55a4e5af5d262d87a7d001dc4e0ea3d8a00b4b5e23e51b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010dd6a76e1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3799873abffebc369cfbc390b1dda52ae1672f7a6bbda9ae2c032e9ec09f01279196c36ad62f0fe644f4220e49460f6f13cd9629692e09db76eb599fbf538efc31c033261ef171a737ebc9a0a178dd4660cdb615a0c6aa9daf68a74d73aaeb0023038b1c148e0db9056a45b798c4cf97519bddb9d7fd99fd1276be14cbbdf7d46051b43cd429ec5f04cb43538018d31de25af2aa8dcc9c1eebb629ba8858bf1f792576b451b9a448bdd7c53fd55a4e5af5d262d87a7d001dc4e0ea3d8a00b4b5e23e51b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000010395903bfbf4ef877e43f8e6a56591d9cd1a201000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000010395903bfbf4ef877e43f8e6a56591d9cd1a201000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"]
  is: 800000020000000000000
  says: "the Safe holds 800 ETH"
  for: [what, notes]
- id: taken-2
  call: "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"
  data: "0x6a761202000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000002b5e3b039bb565400000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3283ae7c20bf3f1086b3f4256e1adf5dd0380c58c00bf474afe13be17f9463f3d14e807e80922a2322d5a185e1d0427d714cc5a06a5ac698d6ce0423cdff773da1b3208c6ab6af086f9987897f6832bbf810ef7a4482e0bc32c12d6805733774bd616935de662bb0996d9d08b2837c50ac56c31af8cbf995084eb96dcc834d83f2e1c08d32c8195f8dac5c445152f41cab1c26e5753ca05d9614428e8df2e1850ddb06f599ebd627abbc4ae86c63045fcd8d89fdda9389f47203ee2f90c9a1363c3271b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 800 ETH to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569"]
  is: 530308829587
  says: "the Safe holds 530,309 cUSDTv3"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-16c3-73b2-89dd-15ecfb06dc61, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-7 Safe, all seven owners plain ECDSA keys; three test keys send all 1,158,947 aEthUSDC, refused with real owners and with one key short; no modules, no guard; swapOwner is a Safe self-call, so the owners can swap in post-quantum signer contracts in place; mixed whose reading stated under Checks."
  claims: "54feb38603227ffac52a00cc8da17edac46af5c20fede5a3f58ba25939f478f7"
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the new 800 ETH and 530,309 cUSDTv3 holdings match the balance and test-run checks; whose mixed follows from the owners' payments and the other payers."
  claims: "4b09f9721088dbc7a42b1fca5a7e953decfc717dd81c9bca749acac983b31bdd"
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 800 ETH, 1,158,947 aEthUSDC and 530,309 cUSDTv3.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xe15e8dd950a217ced5d9ef7185aa3fccf87ce569: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 800.00 ETH + 3 priced tokens = $2,863,671, of it $1,158,663 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 800 ETH ($1.2M), 1,158,947 aEthUSDC ($1.2M), 530,309 cUSDTv3 ($0.5M), 9.98 WBTC ($0.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, not re-run here. It covers ETH and every token with a DefiLlama price or a vault's own rate. One owner paid in $40k, under 1% of what came in, and took out nothing. 0xfee81030 paid in $11.8M but took out $14.2M, so it left nothing. The other accounts left $9.3M, the largest 0xdfd5293d, a service, with $3.6M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: back to a candidate with whose empty (mixed before): the payer isn't tied to an owner by the census's ruling on #6753 (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
