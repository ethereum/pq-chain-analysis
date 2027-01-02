---
id: gnosissafe-5f4cfc9d-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10500722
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
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  fn: "getOwners()(address[])"
  is: ["0x01c6d1f320b88d55dbeb9642746f6ea60ad09c61", "0x237a398ce090e8f64df9351821f7a1b24cb734b2", "0x9a388dfdc54e5d693aeae4bdd795dce952722d3d", "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8", "0x33e6ae41c3c67465ec4dca8a500a74f644911457"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x01c6d1f320b88d55dbeb9642746f6ea60ad09c61"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9a388dfdc54e5d693aeae4bdd795dce952722d3d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x33e6ae41c3c67465ec4dca8a500a74f644911457"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  fn: "nonce()(uint256)"
  is: 583
  says: "the Safe has run 583 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb3973d459df38ae57797811f2a1fd061da1bc123"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"]
  is: 18488810633
  says: "the Safe holds 185 spcbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000044e04dc8900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008229dbd86b992d0c1c643717ae306afa7dbe44068c2420b7fac8a09796eb8e9ba15ba26d21e8f6dddce1b515f7cc695182f3cfad659af2bbd919c1033453e76f4a1cce107dacae55d7469b3bf2f6ed79f01b2d88fb1cef8258089dde0fd80d7e08b20e35d25e6ddb8efdec811581617b0e27b25b60e44e3f259b325f643a3d631bb41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the spcbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000044e04dc8900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008229dbd86b992d0c1c643717ae306afa7dbe44068c2420b7fac8a09796eb8e9ba15ba26d21e8f6dddce1b515f7cc695182f3cfad659af2bbd919c1033453e76f4a1cce107dacae55d7469b3bf2f6ed79f01b2d88fb1cef8258089dde0fd80d7e08b20e35d25e6ddb8efdec811581617b0e27b25b60e44e3f259b325f643a3d631bb41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  data: "0x6a761202000000000000000000000000b3973d459df38ae57797811f2a1fd061da1bc1230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000044e04dc8900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008229dbd86b992d0c1c643717ae306afa7dbe44068c2420b7fac8a09796eb8e9ba15ba26d21e8f6dddce1b515f7cc695182f3cfad659af2bbd919c1033453e76f4a1cce107dacae55d7469b3bf2f6ed79f01b2d88fb1cef8258089dde0fd80d7e08b20e35d25e6ddb8efdec811581617b0e27b25b60e44e3f259b325f643a3d631bb41b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000001c6d1f320b88d55dbeb9642746f6ea60ad09c61000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000001c6d1f320b88d55dbeb9642746f6ea60ad09c61000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"]
  is: [1300914397420357, 341895380778082, 720041041836155, 8263, 8163, 3144077478151623188]
  says: "Spark counts $13.0M of this Safe's deposits and $3.4M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"]
  is: 2160660000000018767923
  says: "the Safe holds 2,161 spwstETH"
  for: [what, notes]
- id: taken-2
  call: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000075212e56552ca060330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822cef4ce9234cc13e95998bc26178c463687cc26e97aab995357a432d03c500e03b2d1edf9f567443f3e76fbd2ef5ed9c1b3319b779e43981cfad0f1faaf6bdf61b0868328eef50a22e11bc88f4b3031b40a0f3412a3500683631e661c1fa1fbe660d2076970cb7ba9c77b9b820a031e82c485f390ac12b9ac98dd7461f893d9c1f1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,161 spwstETH to a stranger"
  for: [what, notes]
- id: inner-owners
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "getOwners()(address[])"
  is: ["0xddbdc4a3af9daa4005c039be8329c1f03f01edb9", "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8", "0x01c6d1f320b88d55dbeb9642746f6ea60ad09c61", "0x6e89a4fd8597589ad5ccb6bf2f55740dff3ac9af", "0xe3dd76b6464ea46b8942c0b4fab7a4920dac25b8", "0xf4dfcd61c36fc3ac374e52206c43253e14c2ffe2"]
  at: 26561990
  says: "0xf4dfcd61 is one of the six keys of the owner Safe 0x237a398c"
  for: [notes, whose]
- id: inner-key-pays
  tx: "0xcd177a0eacd63fa1071b069ad94f699af6087296654954f4940b8493b2ad95fa"
  to: "0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"
  ok: true
  says: "in that block 0xf4dfcd61 paid 520 ETH into this Safe"
  for: [notes, whose]
- id: other-pays
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000037305b1cd40574e4c5ce33f8e8306be057fd7341", "0x0000000000000000000000005f4cfc9da95909d976b502de496bc3bacdfcb0a0"]
  from: 24303530
  to: 24303530
  count: 1
  says: "4,417,019 USDC came in from 0x37305b1c, where Sky's exchange keeps its USDC"
  for: [notes, whose]
- id: holds-note-1
  call: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0"]
  is: 293377327
  says: "the Safe holds 2.93 cbBTC"
  for: [notes]
- id: own-usds
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000005f4cfc9da95909d976b502de496bc3bacdfcb0a0", "0x000000000000000000000000a188eec8f81263234da3622a406892f3d630f98c"]
  from: 24303530
  to: 24303530
  count: 1
  has: "00000000000000000000000000000000000000000003a757114a87b778a4f000"
  says: "in the same block the Safe paid as much USDS into that exchange"
  for: [whose, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2150c124747c797f2230eca89d520442f202c459/safe-owner-payments/psm-returns/README.md"
  says: "the twelve payments, and the owners' share of what the Safe holds without them"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 38 checks re-ran ok: 2-of-5 Safe, four plain keys, 185 spcbBTC and 2,161 spwstETH can leave; 0xf4dfcd61, a key of its owner Safe, left $4.2M, untied 0x37305b1c $9.7M."
  claims: "326521816bebb6aae61b751279e163bac5e36a19ee60c06ada63ace3263b6d49"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $10,500,722 equals the value tool's figure at the block (was $866,276 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "1c136ace8a7c04887cc8eb96eae0e16ac2053d56b021bfa0ae51ea27ae638049"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 payments from 0x37305b1c ($15,999,397) pair 1:1 with USDS the Safe paid into the exchange in the same tx; 0x37305b1c is the exchange's pocket; owners 99.8-100%, untied ~$41k: operator holds."
  claims: "25049822775d30d5d0869d61a28d958ca6dab98f503a3035d7c8af942fb90445"
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. Four owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take what it holds, above all 185 spcbBTC and 2,161 spwstETH, less the $3.4M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0#readProxyContract) needs two of its five owners; four are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [spcbBTC](https://etherscan.io/address/0xb3973d459df38ae57797811f2a1fd061da1bc123?a=0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 5 priced tokens = $10,500,722, of it $9,634,446 on deposit, net of debt
- The plain keys are enough for the attack. The owners of the Safe among them have to swap their keys too.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 185 spcbBTC ($8.9M), 2,161 spwstETH ($4.2M), 723,805 USDC ($0.7M), 2.93 cbBTC ($0.1M). It owes $3.4M to Spark. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Spark counts $13.0M of deposits against $3.4M of debt, so $9.6M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. 0xf4dfcd61, one of the six keys of the owner Safe 0x237a398c, left $4.2M more than it took out. A key inside an owner Safe counts as an owner (census ruling on #6881), and this one uses its money in lending pools and swaps itself. What came from 0x37305b1c, $16.0M in twelve payments, is the Safe's own USDS turned into USDC at Sky's exchange, one to one in the same transaction (other-pays, own-usds). Of what the Safe holds, the owners' side put in 99.8% or more by each of three counts (who-paid). So the money is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` changed from operator to open: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2026-12-31: `whose` set to mixed: a key inside an owner Safe counts as an owner (#6881).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
- 2027-01-02: `whose` from mixed to operator: what came from 0x37305b1c is the Safe's own USDS (the census on #7436).
