---
id: gnosissafe-790f2795-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x790f27952f0af97fb9d8b109ee542ae84d6ae735#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6684897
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
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  fn: "getOwners()(address[])"
  is: ["0xb3de88b808b21c6b5b8c45cbe40d71427a71e1b4", "0x80c76ee7653e6d5c3bbc8a2af58a4f32931c182c", "0x37dfdee63811f12ed9df5e6ef2e7df25e753a221", "0x0c85e5cf0b0f075830b604cddb27d627f0fc1f59"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb3de88b808b21c6b5b8c45cbe40d71427a71e1b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x80c76ee7653e6d5c3bbc8a2af58a4f32931c182c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x37dfdee63811f12ed9df5e6ef2e7df25e753a221"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0c85e5cf0b0f075830b604cddb27d627f0fc1f59"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  fn: "nonce()(uint256)"
  is: 113
  says: "the Safe has run 113 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x790f27952f0af97fb9d8b109ee542ae84d6ae735"]
  is: 2693991638024
  says: "the Safe holds 2,693,992 spUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002733e6a24080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ca36a413d330d58bb41dcc0ba191e521331f7e94345957419a1f5122908ab919216da08d727aee0860a85732e07983be978b80e19b87fb6add4e0cdcb5596a9d1b1449e43d14df84c68019eed489d2de343d5b77fde43b370e68baba523ad2a3007652883017cb0e3918675a1c0696986e7edc0e939cdb7d68e9591f383e4a28cf1b3e8faec3cb0fbc8822c9c0471de581416ff42c8c5bf78962a78fb4d5bf635630515287c4f1b533819b872c74a52762ff1e18318e29ee728ef7a0abc010b633c11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x790f27952f0af97fb9d8b109ee542ae84d6ae735":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the spUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002733e6a24080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ca36a413d330d58bb41dcc0ba191e521331f7e94345957419a1f5122908ab919216da08d727aee0860a85732e07983be978b80e19b87fb6add4e0cdcb5596a9d1b1449e43d14df84c68019eed489d2de343d5b77fde43b370e68baba523ad2a3007652883017cb0e3918675a1c0696986e7edc0e939cdb7d68e9591f383e4a28cf1b3e8faec3cb0fbc8822c9c0471de581416ff42c8c5bf78962a78fb4d5bf635630515287c4f1b533819b872c74a52762ff1e18318e29ee728ef7a0abc010b633c11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002733e6a24080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ca36a413d330d58bb41dcc0ba191e521331f7e94345957419a1f5122908ab919216da08d727aee0860a85732e07983be978b80e19b87fb6add4e0cdcb5596a9d1b1449e43d14df84c68019eed489d2de343d5b77fde43b370e68baba523ad2a3007652883017cb0e3918675a1c0696986e7edc0e939cdb7d68e9591f383e4a28cf1b3e8faec3cb0fbc8822c9c0471de581416ff42c8c5bf78962a78fb4d5bf635630515287c4f1b533819b872c74a52762ff1e18318e29ee728ef7a0abc010b633c11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x790f27952f0af97fb9d8b109ee542ae84d6ae735":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b3de88b808b21c6b5b8c45cbe40d71427a71e1b4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b3de88b808b21c6b5b8c45cbe40d71427a71e1b4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x790f27952f0af97fb9d8b109ee542ae84d6ae735"]
  is: 2355128990557477356685512
  says: "the Safe holds 2,355,129 DAI"
  for: [what, notes]
- id: taken-2
  call: "0x790f27952f0af97fb9d8b109ee542ae84d6ae735"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000001f2b7cc6417d9b353c8c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ef7c3b61dbd4ba78aaa9e95eac05aba805b77e62ab8bebe14de75e785894a83d6412b56782c3b54f189164f12dc07ba231005b58e0e79700fe7d86c9a9e7ee181b029bab2abc7eed100a39357f26bb3042bdde72eb6b22a99f1bbf9a61ade656f540f0a4335fcc460725f9ac3719e0071ee5c7ac4746893c3c1b16a6dfc9b6a5b01ba17dc5f85a1cb4da4596bd94740d6ce855f50c97500fead55e7b24b3239d1a0132ef27a52942cf466285f4250425bdc03d6707662d42e34f7dbd51bf2d004e581c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x790f27952f0af97fb9d8b109ee542ae84d6ae735":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,355,129 DAI to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x790f27952f0af97fb9d8b109ee542ae84d6ae735"]
  is: 1513394125351
  says: "the Safe holds 1,513,394 aEthUSDC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 Safe, four plain-key owners; three test keys send all 2,693,992 spUSDC, refused with real owners and one key short; no module or guard; mixed whose reading stated."
  claims: "30bd887b81449db6f29ac3ee64f1108c7c1cf2e49c4d031a0736beebbd0901e2"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: 3-of-4 plain ECDSA owners, no modules or guard, 2,693,992 spUSDC, 2,355,129 DAI and 1,513,394 aEthUSDC held; test keys move them."
  claims: "04afd66c72b26042d30fbc655cf1027a5605efd2227dab6038cfb1cad818c6b7"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $6,684,897 equals the value tool's figure at the block (was $2,355,013 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "2226f2f9fb14d42a638715edd4d45c348f8b9362ed64078b9ebfa0010d62a987"
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,693,992 spUSDC, 2,355,129 DAI and 1,513,394 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x790f27952f0af97fb9d8b109ee542ae84d6ae735#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [spUSDC](https://etherscan.io/address/0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d?a=0x790f27952f0af97fb9d8b109ee542ae84d6ae735) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x790f27952f0af97fb9d8b109ee542ae84d6ae735: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.01 ETH + 2 priced tokens = $6,684,897, of it $4,329,883 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,693,992 spUSDC ($2.8M), 2,355,129 DAI ($2.4M), 1,513,394 aEthUSDC ($1.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in nothing and took out $795k. 0x554300cd left $1.4M, and it was an owner before. Other accounts left $5.5M, the largest 0x90b03a7f with $2.8M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
