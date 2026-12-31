---
id: gnosissafe-b35096b0-admin-owner-keys
format: 2
title: "Five forged keys can empty SSV Network's contract at once"
status: confirmed
severity: MEDIUM
justification: "Five forged keys take all its SSV and ETH at once; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 663208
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
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  fn: "getOwners()(address[])"
  is: ["0xf052e0df010819602f0b22a7cb600e33ffc91358", "0x97f676596efea4fb5a7b8b8fe546a7b66b5161aa", "0x872da650d6d727b87e56d8e46f62228a27f94b3d", "0x9e5ed9dd1eecd9bba42559bf07329d6425bd629d", "0xf2b2b7a86c70701ae331fe09e194379441f57a70", "0xf71e9c766cdf169edfbe2749490943c1dc6b8a55", "0xb9d75558ce9a88f3bf8dde4c564af3dcc2991d77", "0x09b5e6d886966c020388be105f0c4d302712d33f", "0x9743f6adce6abd0cedf450c4a5d47c49b83c44f4"]
  says: "the nine owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xf052e0df010819602f0b22a7cb600e33ffc91358"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x97f676596efea4fb5a7b8b8fe546a7b66b5161aa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x872da650d6d727b87e56d8e46f62228a27f94b3d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x9e5ed9dd1eecd9bba42559bf07329d6425bd629d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xf2b2b7a86c70701ae331fe09e194379441f57a70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xf71e9c766cdf169edfbe2749490943c1dc6b8a55"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xb9d75558ce9a88f3bf8dde4c564af3dcc2991d77"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x09b5e6d886966c020388be105f0c4d302712d33f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9
  code: "0x9743f6adce6abd0cedf450c4a5d47c49b83c44f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0xf052e0df010819602f0b22a7cb600e33ffc91358"
  min: 696
  says: "this key has sent 696 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0x97f676596efea4fb5a7b8b8fe546a7b66b5161aa"
  min: 17
  says: "this key has sent 17 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x872da650d6d727b87e56d8e46f62228a27f94b3d"
  min: 499
  says: "this key has sent 499 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x9e5ed9dd1eecd9bba42559bf07329d6425bd629d"
  min: 43
  says: "this key has sent 43 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xf2b2b7a86c70701ae331fe09e194379441f57a70"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0xf71e9c766cdf169edfbe2749490943c1dc6b8a55"
  min: 602
  says: "this key has sent 602 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0xb9d75558ce9a88f3bf8dde4c564af3dcc2991d77"
  min: 25
  says: "this key has sent 25 transactions, so it is live"
  for: [action, notes]
- id: owner-8-live
  nonce: "0x09b5e6d886966c020388be105f0c4d302712d33f"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: owner-9-live
  nonce: "0x9743f6adce6abd0cedf450c4a5d47c49b83c44f4"
  min: 50
  says: "this key has sent 50 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  fn: "nonce()(uint256)"
  is: 675
  says: "the Safe has run 675 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  fn: "owner()(address)"
  is: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  says: "this Safe owns SSV Network"
  for: [what, evidence-2, justification]
- id: upgrade
  source: "0xa72a8f31163d74d708664493d09167dfa13008e9"
  file: "contracts/SSVNetwork.sol"
  line: 98
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "the owner alone may replace its code"
  for: [what, evidence-2, notes]
- id: code
  storage: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e9"
  says: "the code it runs, whose source is cited"
  for: [evidence-2, notes]
- id: holds
  call: "0x9d65ff81a3c488d585bbfb0bfe3c7707c7917f54"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"]
  is: 5372264923662973855868054
  says: "it holds 5,372,264.92 SSV"
  for: [what, evidence-3, whose, notes]
- id: holds-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"]
  is: 432588484292832162000
  says: "and 432.59 ETH"
  for: [what, evidence-3, whose, notes]
- id: order
  call: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  data: "0x3659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e9"
  from: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  is: "0x"
  says: "the Safe can set its code; here the code it has now, so nothing changes"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1"
  data: "0x3659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e9"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: taken-over
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  data: "0x6a761202000000000000000000000000dd9bc35ae942ef0cfa76930954a156b3ff30a4e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145de21498e0490d61f66435fe82905b60a0f79125631ab0bbea06ca520b87eb81054f91a91efd7ddaae9944bf16551ee8967ec48deebb8549109af0fc9b2d46c131c14865b67a11f12ea616c604ab13a26891b78003dd362c1f6661d9e545f73e19e2d5e1dad05b3f932350ae900d6b0fc0418c4e1787308bf00f78532d2893528d41bd6c898fa1b5913d07b15fc7c9d4d2baa5094d38f1d7fb005cdb8abb263fa9920148491acc8835d2d1c121ed32bd1b4d9e6e1112c51e3a1227055a61b6fef66ef1c4e1a94ead284aeecff14adc9c9268acd33aa8d1671454c1ec7798cc17c30bd9707c88061aa28a73bba0a0372cd342af04412694e8b31d58392bdf78d4ecdf6421c03831cebf061439354f753295fff88d9fb6f57cd5198239e843f0c8e5356827e633a7da4dc7c4609b1031ab0b569e7d9c16bf17219ead85a749a6e339e6429701b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  data: "0x6a761202000000000000000000000000dd9bc35ae942ef0cfa76930954a156b3ff30a4e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145de21498e0490d61f66435fe82905b60a0f79125631ab0bbea06ca520b87eb81054f91a91efd7ddaae9944bf16551ee8967ec48deebb8549109af0fc9b2d46c131c14865b67a11f12ea616c604ab13a26891b78003dd362c1f6661d9e545f73e19e2d5e1dad05b3f932350ae900d6b0fc0418c4e1787308bf00f78532d2893528d41bd6c898fa1b5913d07b15fc7c9d4d2baa5094d38f1d7fb005cdb8abb263fa9920148491acc8835d2d1c121ed32bd1b4d9e6e1112c51e3a1227055a61b6fef66ef1c4e1a94ead284aeecff14adc9c9268acd33aa8d1671454c1ec7798cc17c30bd9707c88061aa28a73bba0a0372cd342af04412694e8b31d58392bdf78d4ecdf6421c03831cebf061439354f753295fff88d9fb6f57cd5198239e843f0c8e5356827e633a7da4dc7c4609b1031ab0b569e7d9c16bf17219ead85a749a6e339e6429701b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  data: "0x6a761202000000000000000000000000dd9bc35ae942ef0cfa76930954a156b3ff30a4e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000a72a8f31163d74d708664493d09167dfa13008e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145de21498e0490d61f66435fe82905b60a0f79125631ab0bbea06ca520b87eb81054f91a91efd7ddaae9944bf16551ee8967ec48deebb8549109af0fc9b2d46c131c14865b67a11f12ea616c604ab13a26891b78003dd362c1f6661d9e545f73e19e2d5e1dad05b3f932350ae900d6b0fc0418c4e1787308bf00f78532d2893528d41bd6c898fa1b5913d07b15fc7c9d4d2baa5094d38f1d7fb005cdb8abb263fa9920148491acc8835d2d1c121ed32bd1b4d9e6e1112c51e3a1227055a61b6fef66ef1c4e1a94ead284aeecff14adc9c9268acd33aa8d1671454c1ec7798cc17c30bd9707c88061aa28a73bba0a0372cd342af04412694e8b31d58392bdf78d4ecdf6421c03831cebf061439354f753295fff88d9fb6f57cd5198239e843f0c8e5356827e633a7da4dc7c4609b1031ab0b569e7d9c16bf17219ead85a749a6e339e6429701b000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: five test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f052e0df010819602f0b22a7cb600e33ffc91358000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f052e0df010819602f0b22a7cb600e33ffc91358000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: own-1
  call: "0x9d65ff81a3c488d585bbfb0bfe3c7707c7917f54"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"]
  is: 468107363339820798709010
  says: "the Safe itself holds 468,107 SSV"
  for: [what, notes]
- id: own-1-moves
  call: "0x9d65ff81a3c488d585bbfb0bfe3c7707c7917f54"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000632026a8e2764ac20d12"
  from: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the Safe send all of it to a stranger"
  for: [what, notes]
- id: own-2
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"]
  is: 407919071698
  says: "the Safe itself holds 407,919 aEthUSDC"
  for: [what, notes]
- id: own-2-moves
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000005ef9df11d2"
  from: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the Safe send all of it to a stranger"
  for: [what, notes]
- id: own-3
  call: "0xbeef088055857739c12cd3765f20b7679def0f51"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"]
  is: 198077327189727779480199
  says: "the Safe itself holds 198,077 steakUSDC"
  for: [notes]
- id: own-3-moves
  call: "0xbeef088055857739c12cd3765f20b7679def0f51"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000029f1cb1dc4667347e287"
  from: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the Safe send all of it to a stranger"
  for: [notes]
- id: own-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"]
  is: 143525425025114842977
  says: "and 143.53 ETH"
  for: [what, notes]
- id: own-position
  call: "0xc36442b4a4522e871399cd717abdd847ab11fe88"
  fn: "ownerOf(uint256)(address)"
  args: [154342]
  is: "0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6"
  says: "it owns Uniswap v3 position 154342, in SSV and WETH"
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
  note: "tools/verify_card.py, another model, from --prepare: Five of nine ECDSA owners sign; the Safe owns SSV Network, whose upgrade is owner-only, so the run takes 5,372,264.92 SSV and 432.59 ETH; the Safe holds 468,107 SSV, 407,919 aEthUSDC, 143.53 ETH."
  claims: "20517788293a37004f96232d80f9e57fb3fda12522a6c43d6105ea0e419a79b9"
related: [ssvnetworkssvstakingupgrade-dd9bc35a-rsa-encrypted-secret]
---

## What happens

This Safe owns SSV Network, whose contract holds 5.37 million SSV and 433 ETH of its users. It obeys five of its nine ECDSA keys. A quantum attacker who derives them replaces the contract's code and takes it all, and also empties the Safe, above all 468,107 SSV, 407,919 aEthUSDC and 144 ETH.

## Evidence

- [This Safe](https://etherscan.io/address/0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6#readProxyContract) needs five of its nine owners, all ECDSA keys.
- It owns [SSV Network](https://etherscan.io/address/0xdd9bc35ae942ef0cfa76930954a156b3ff30a4e1#readProxyContract), whose [code](https://etherscan.io/address/0xa72a8f31163d74d708664493d09167dfa13008e9#code) lets the owner alone replace it.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), five test keys take all 5,372,264 SSV and 432.59 ETH; with four the Safe refuses.

## Reviewer notes

### Mechanism

The contract is upgradeable, and _authorizeUpgrade asks only for the owner. The forged owners install code of their own and have it send every token and all ETH away in the same call.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xb35096b074fdb9bbac63e3adae0bbde512b2e6b6: verified, name Proxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 143.53 ETH + 3 priced tokens = $231,501
- `value.usd` is the 432.59 ETH. The tool has no price for SSV, so its 5.37 million aren't counted.
- The Safe's own money isn't in `value.usd`. At DefiLlama's or the chain's prices it is $1.9M: 468,107 SSV ($0.8M), 407,919 aEthUSDC ($0.4M), 143.53 ETH ($0.2M), 198,077 steakUSDC ($0.2M), a Uniswap v3 position in SSV and WETH ($0.2M) and small amounts.
- The validators' stake is not in this contract. ssvnetworkssvstakingupgrade-dd9bc35a covers the keys that reach it.
- No wait: it's one transaction, and nobody can cancel.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. All plain owner keys have sent transactions of their own, which shows their public keys.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).
- 2026-12-31: the front also names what the Safe holds itself, after skylenet's reading (#6922).
- 2026-12-31: read and confirmed for #6922.
