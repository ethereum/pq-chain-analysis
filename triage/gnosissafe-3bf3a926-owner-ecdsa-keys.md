---
id: gnosissafe-3bf3a926-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2581301
  whose: operator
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
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  fn: "getOwners()(address[])"
  is: ["0x702105e66c468b5191553702cd6bf3d6bbfa4c6b", "0x64379dee676ab442b48925ed603771f386510ee7", "0x79d3bb67ea7ab77e015af3da885e8ed9c48a9fce", "0x290aa3e7533c873b3326dabfe7579e86ed951428", "0x9b0de5e12eb0abb4b4187962f033ac10a133ce57", "0x1ea5cca0916fe1e1742bf305bc7ae88a7ea55498"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x702105e66c468b5191553702cd6bf3d6bbfa4c6b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x64379dee676ab442b48925ed603771f386510ee7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x79d3bb67ea7ab77e015af3da885e8ed9c48a9fce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x290aa3e7533c873b3326dabfe7579e86ed951428"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x9b0de5e12eb0abb4b4187962f033ac10a133ce57"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1ea5cca0916fe1e1742bf305bc7ae88a7ea55498"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  fn: "nonce()(uint256)"
  is: 285
  says: "the Safe has run 285 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"]
  is: 1684759519900433717123
  says: "the Safe holds 1,685 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005b54bc311c67011783000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a863e7a05482c30ae09517c8a9c782eb0b95a5e436a084cb613ce75fefaf6a8f04c33e890ff9a5d71d088c14facec27a58492bcb13f9c76494c769773ab75e051b5bc73110baf9e86873af49e3be75835513cd875582abd80548a4134ee5676f0d3408402a8a88008efd52a49840e2ee7511b28bec8eabc7edaf462a7ae3b01fdb1cd17862edf6685ff9c1bfc2503ebd9eb37e4a1d7c90125165e03470e3e553505c6e701af9c8bbecda73aaef487de5e4b6d3881af7386b9994a183fc2571a4d9af1b85ab23664544ef587d7777db70be63cd08af6cd5a6449274e7dd937ec9a39a47191c7bf393422bf13ad17ab951755a42af3881571bbe4493263ef52490a2e4db1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005b54bc311c67011783000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a863e7a05482c30ae09517c8a9c782eb0b95a5e436a084cb613ce75fefaf6a8f04c33e890ff9a5d71d088c14facec27a58492bcb13f9c76494c769773ab75e051b5bc73110baf9e86873af49e3be75835513cd875582abd80548a4134ee5676f0d3408402a8a88008efd52a49840e2ee7511b28bec8eabc7edaf462a7ae3b01fdb1cd17862edf6685ff9c1bfc2503ebd9eb37e4a1d7c90125165e03470e3e553505c6e701af9c8bbecda73aaef487de5e4b6d3881af7386b9994a183fc2571a4d9af1b85ab23664544ef587d7777db70be63cd08af6cd5a6449274e7dd937ec9a39a47191c7bf393422bf13ad17ab951755a42af3881571bbe4493263ef52490a2e4db1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005b54bc311c67011783000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a863e7a05482c30ae09517c8a9c782eb0b95a5e436a084cb613ce75fefaf6a8f04c33e890ff9a5d71d088c14facec27a58492bcb13f9c76494c769773ab75e051b5bc73110baf9e86873af49e3be75835513cd875582abd80548a4134ee5676f0d3408402a8a88008efd52a49840e2ee7511b28bec8eabc7edaf462a7ae3b01fdb1cd17862edf6685ff9c1bfc2503ebd9eb37e4a1d7c90125165e03470e3e553505c6e701af9c8bbecda73aaef487de5e4b6d3881af7386b9994a183fc2571a4d9af1b85ab23664544ef587d7777db70be63cd08af6cd5a6449274e7dd937ec9a39a47191c7bf393422bf13ad17ab951755a42af3881571bbe4493263ef52490a2e4db1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000702105e66c468b5191553702cd6bf3d6bbfa4c6b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000702105e66c468b5191553702cd6bf3d6bbfa4c6b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x4c696190de52286feef6bf43c5399753db329d9b"
  fn: "getOwners()(address[])"
  is: ["0x702105e66c468b5191553702cd6bf3d6bbfa4c6b", "0xfe2bf40f2a9183774bf8e871d634a4e50255158b", "0x64379dee676ab442b48925ed603771f386510ee7", "0x290aa3e7533c873b3326dabfe7579e86ed951428", "0x4d9a23bd4dbbdc04a88b99d8d2ac450eb6b8f49c", "0x79d3bb67ea7ab77e015af3da885e8ed9c48a9fce"]
  says: "Safe 0x4c696190 has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x4c696190de52286feef6bf43c5399753db329d9b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs 4 of them"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4b40e0f502b8174f1b9a24133de9202b5505b8c7/money-owners/project-pages/README.md"
  says: "Lido's vote of June 2022 names this exact address the reward address of its node operator 'Prysmatic Labs'; and who paid in"
  for: [whose, notes]
- id: reward
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000055032650b14df07b85bf18a3a3ec8e0af2e028d5", "0x0000000000000000000000003bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc"]
  from: 21765969
  to: 21765969
  min: 1
  has: "0000000000000000000000000000000000000000000000003faa61955b85bea4"
  says: "Lido's registry of node operators paid in 4.59 stETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-4c696190-staked-eth-owner-keys]
---

## What happens

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,685 stETH. Four of the same keys also open one more Safe; the two hold about $4 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,581,301
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $2.6M; $2.6M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x4c696190 $1.2M. With this one's $2.6M, $3.7M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Prysmatic Labs' own. Lido's vote of June 2022 names this address as the one that gets Prysmatic Labs' rewards as a node operator (named). Lido's registry paid it 1,483 stETH in 1,324 payments (reward is the largest), its pay for running validators. It holds nothing else of value.

### Questions

- Team: no page of Prysmatic Labs' own names this address. Lido's vote of June 2022 (lidofinance/scripts) names it the reward address of node operator "Prysmatic Labs", and Lido's node-operator registry 0x55032650 at block 26,740,000 names operator 27 "Prysm Team at Offchain Labs" with this reward address. Which team has to act, and under what slug?

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
