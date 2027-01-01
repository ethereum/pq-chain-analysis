---
id: gnosissafe-98d8899c-admin-owner-keys
format: 2
title: "Four forged keys can empty Mezo's bridge at once, its portal a day later"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take both contracts' tokens; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x98d8899c3030741925be630c710a98b57f397c7a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x98d8899c3030741925be630c710a98b57f397c7a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 4405170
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
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  fn: "getOwners()(address[])"
  is: ["0x930b76784c1fb86335ab174dfe321b44ea0adfda", "0xabb0c40dbc7ff3455087888c87217064ad10a944", "0x9be76d5ab050aa8c77f6ad25f25f633b2cb8ed85", "0x696ba87e3ef864335a9e30ae4653b516fb93a1ab", "0x91149ef9449bd1068346b6098ebb9624c2d3e849", "0xf63bc5326c4d5ab123a20ec5d5805b365a3355e4", "0x6f016c33e55e40f24239fb9ab96a6e3d75059686"]
  says: "the seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x930b76784c1fb86335ab174dfe321b44ea0adfda"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xabb0c40dbc7ff3455087888c87217064ad10a944"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x9be76d5ab050aa8c77f6ad25f25f633b2cb8ed85"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x696ba87e3ef864335a9e30ae4653b516fb93a1ab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x91149ef9449bd1068346b6098ebb9624c2d3e849"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xf63bc5326c4d5ab123a20ec5d5805b365a3355e4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x6f016c33e55e40f24239fb9ab96a6e3d75059686"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x930b76784c1fb86335ab174dfe321b44ea0adfda"
  min: 8
  says: "this key has sent 8 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0xabb0c40dbc7ff3455087888c87217064ad10a944"
  min: 49
  says: "this key has sent 49 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x9be76d5ab050aa8c77f6ad25f25f633b2cb8ed85"
  min: 283
  says: "this key has sent 283 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x696ba87e3ef864335a9e30ae4653b516fb93a1ab"
  min: 48
  says: "this key has sent 48 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0x91149ef9449bd1068346b6098ebb9624c2d3e849"
  min: 13
  says: "this key has sent 13 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0xf63bc5326c4d5ab123a20ec5d5805b365a3355e4"
  min: 38
  says: "this key has sent 38 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0x6f016c33e55e40f24239fb9ab96a6e3d75059686"
  min: 13
  says: "this key has sent 13 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  fn: "nonce()(uint256)"
  is: 77
  says: "the Safe has run 77 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x98d8899c3030741925be630c710a98b57f397c7a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x98d8899c3030741925be630c710a98b57f397c7a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0xef619b73f424506b8ada0e05c2935ab36ec096a2"
  fn: "owner()(address)"
  is: "0x98d8899c3030741925be630c710a98b57f397c7a"
  says: "this Safe owns the bridge's proxy admin"
  for: [what, evidence-2, justification]
- id: proxy-admin
  storage: "0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000ef619b73f424506b8ada0e05c2935ab36ec096a2"
  says: "that contract is the admin of Mezo's bridge"
  for: [what, evidence-2, notes]
- id: holds
  call: "0x18084fba666a33d37592fa2633fd49a74dd93a88"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c"]
  is: 83597636861299484465
  says: "it holds 83.60 tBTC"
  for: [what, evidence-3, whose, notes]
- id: order
  call: "0xef619b73f424506b8ada0e05c2935ab36ec096a2"
  data: "0x9623609d000000000000000000000000f6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c00000000000000000000000058d28da13cb18d1560d3eb0f992d58a1d773a62500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x98d8899c3030741925be630c710a98b57f397c7a"
  is: "0x"
  says: "the Safe can set the bridge's code; here the code it has now, so nothing changes"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0xef619b73f424506b8ada0e05c2935ab36ec096a2"
  data: "0x9623609d000000000000000000000000f6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c00000000000000000000000058d28da13cb18d1560d3eb0f992d58a1d773a62500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: taken-over
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  data: "0x6a761202000000000000000000000000ef619b73f424506b8ada0e05c2935ab36ec096a200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000849623609d000000000000000000000000f6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c00000000000000000000000058d28da13cb18d1560d3eb0f992d58a1d773a625000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045ab01ea67085aa053c1dc5f0743d0c7f0df362190f9b064bb6229e7c657dd2747329d8aa09693cd57d21fa73cd9f4a2af90cda7be36a522505895ae786e6f7191cc58c603ae321f7e6193bb7365fc3962147649260b7ce934d89cc3acc1503fab6270337a2e9ded93021552f7ebf390f7006fa4bec300bd8f0c5bd09b5d3abbcd51c3683180bc5394c0cbfed3dd103a8a258f3edc5215fdcd3d6adf2db20974daa1375e0dd6b9dfd00ae9515d3e91313b2f8377a1d7eb9d8847084d17909b53163c71b718e61f256df403a404882f7072643037f1945156e431394b628ebfb08d921884f1c75717e9a74c86b7256989c26240435e233e3e6988579f10e3813d31fd7931b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x98d8899c3030741925be630c710a98b57f397c7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  data: "0x6a761202000000000000000000000000ef619b73f424506b8ada0e05c2935ab36ec096a200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000849623609d000000000000000000000000f6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c00000000000000000000000058d28da13cb18d1560d3eb0f992d58a1d773a625000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045ab01ea67085aa053c1dc5f0743d0c7f0df362190f9b064bb6229e7c657dd2747329d8aa09693cd57d21fa73cd9f4a2af90cda7be36a522505895ae786e6f7191cc58c603ae321f7e6193bb7365fc3962147649260b7ce934d89cc3acc1503fab6270337a2e9ded93021552f7ebf390f7006fa4bec300bd8f0c5bd09b5d3abbcd51c3683180bc5394c0cbfed3dd103a8a258f3edc5215fdcd3d6adf2db20974daa1375e0dd6b9dfd00ae9515d3e91313b2f8377a1d7eb9d8847084d17909b53163c71b718e61f256df403a404882f7072643037f1945156e431394b628ebfb08d921884f1c75717e9a74c86b7256989c26240435e233e3e6988579f10e3813d31fd7931b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  data: "0x6a761202000000000000000000000000ef619b73f424506b8ada0e05c2935ab36ec096a200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000849623609d000000000000000000000000f6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c00000000000000000000000058d28da13cb18d1560d3eb0f992d58a1d773a625000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001045ab01ea67085aa053c1dc5f0743d0c7f0df362190f9b064bb6229e7c657dd2747329d8aa09693cd57d21fa73cd9f4a2af90cda7be36a522505895ae786e6f7191cc58c603ae321f7e6193bb7365fc3962147649260b7ce934d89cc3acc1503fab6270337a2e9ded93021552f7ebf390f7006fa4bec300bd8f0c5bd09b5d3abbcd51c3683180bc5394c0cbfed3dd103a8a258f3edc5215fdcd3d6adf2db20974daa1375e0dd6b9dfd00ae9515d3e91313b2f8377a1d7eb9d8847084d17909b53163c71b718e61f256df403a404882f7072643037f1945156e431394b628ebfb08d921884f1c75717e9a74c86b7256989c26240435e233e3e6988579f10e3813d31fd7931b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x98d8899c3030741925be630c710a98b57f397c7a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: portal-admin
  call: "0x260ca2abef5d38181e2562f00fa92ad1dc681734"
  fn: "owner()(address)"
  is: "0x82f08041f1bc1aa399320743f33f75cca482b25a"
  says: "a timelock owns the proxy admin of Mezo's portal"
  for: [what, evidence-2, notes]
- id: portal-order
  call: "0x82f08041f1bc1aa399320743f33f75cca482b25a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x98d8899c3030741925be630c710a98b57f397c7a"]
  is: true
  says: "this Safe orders changes in that timelock"
  for: [what, evidence-2, notes]
- id: portal-wait
  call: "0x82f08041f1bc1aa399320743f33f75cca482b25a"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "an order waits one day"
  for: [what, notes]
- id: portal-depositors
  source: "0xb3696cdddeaa764fef98dc109ece3defabab64d8"
  file: "contracts/Portal.sol"
  line: 1721
  has: "IERC20(token).safeTransferFrom(depositFunder, address(this), amount);"
  says: "users pay the tokens into the portal"
  for: [whose, notes]
- id: bridge-depositors
  source: "0x58d28da13cb18d1560d3eb0f992d58a1d773a625"
  file: "contracts/BitcoinBridge.sol"
  line: 280
  has: "IERC20(_tbtcToken).safeTransferFrom(msg.sender, address(this), amount);"
  says: "and the tBTC into the bridge"
  for: [whose, notes]
- id: run-2
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1152437da3ae9d010ce307e4b4e9dec20040ebd3/multisig-power/fork/second-escrows-mezo.txt"
  says: "a second run on a fork: the same four keys empty the portal after one day; before the day is over it is refused"
  for: [what, evidence-3, justification, notes]
- id: run-2-script
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1152437da3ae9d010ce307e4b4e9dec20040ebd3/multisig-power/fork/second-escrows.py"
  says: "the script that made it"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: four test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000930b76784c1fb86335ab174dfe321b44ea0adfda000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x98d8899c3030741925be630c710a98b57f397c7a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x98d8899c3030741925be630c710a98b57f397c7a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000930b76784c1fb86335ab174dfe321b44ea0adfda000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four of seven ECDSA owners sign; the Safe owns the proxy admin of Mezo's bridge, so upgradeAndCall replaces its code and takes 83.60 tBTC ($4.0M) and six other priced tokens."
  claims: "85c64d3e02362869c01d5a02c5e44d6d1a0e5fb8e7410d8055a5e0e53ae68bf5"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Portal's priced tokens reprice to $399,285 exactly at block 26,738,500; its proxy admin is owned by a 1-day timelock where this Safe alone proposes and cancels; the run empties it after the wait."
  claims: "5c4a3edb340936a4d527d7e5900f946cb4d6206b065abde034945308e864a193"
related: [mezobridge-f6680ea3-validator-signatures]
---

## What happens

This Safe can replace the code of Mezo's bridge, which holds users' tokens, and of its deposit portal. It obeys four of its seven ECDSA keys. A quantum attacker who derives them takes the bridge's tokens at once, among them 83.60 tBTC worth $4.0 million, and the portal's $0.4 million after a day.

## Evidence

- [This Safe](https://etherscan.io/address/0x98d8899c3030741925be630c710a98b57f397c7a#readProxyContract) needs four of its seven owners, all ECDSA keys.
- It owns [the proxy admin](https://etherscan.io/address/0xef619b73f424506b8ada0e05c2935ab36ec096a2#readContract) of [the bridge](https://etherscan.io/address/0xf6680ea3b480ca2b72d96ea13ccaf2cfd8e6908c#readProxyContract), which can give it any code, and it orders changes of [the portal](https://etherscan.io/address/0xab13b8eecf5aa2460841d75da5d5d861fd5b8a39) in a timelock.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), four test keys take all 83.60 tBTC; with three the Safe refuses. [Another](https://github.com/ethereum/pq-chain-analysis/blob/1152437da3ae9d010ce307e4b4e9dec20040ebd3/multisig-power/fork/second-escrows-mezo.txt) empties the portal.

## Reviewer notes

### Mechanism

The bridge is a transparent proxy. The owner of its proxy admin can set new code and call it in the same transaction, which then sends the tokens away.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x98d8899c3030741925be630c710a98b57f397c7a: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is the tBTC the run took, at the BTC price of Chainlink's feed at the block. The bridge holds six other tokens with a price; the same code can send them too, but the run didn't. The bridge's own card counts the same money.
- Two contracts are counted: the bridge's tBTC, $4,005,885, and the priced tokens of Mezo's portal, $399,285 (no card). Whose money: users', who pay it in (checks bridge-depositors and portal-depositors).
- No wait for the bridge: it's one transaction. The portal's order waits a day. This Safe can cancel it, but the attacker puts his own keys in all its owners' places first.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).

- 2026-12-31: read and confirmed for #6922.
- 2027-01-01: the portal added, from a run: value 4,005,885 to 4,405,170 (#209). MEDIUM stands: the same swap of owners fixes both.
