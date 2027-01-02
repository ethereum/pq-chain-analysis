---
id: gnosissafe-7951c7ef-owner-ecdsa-keys
format: 2
title: "Seven forged owner keys can empty this 7-of-12 Safe"
status: candidate
severity: MEDIUM
justification: "Seven forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7951c7ef839e26f63da87a42c9a87986507f1c07#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4115145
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
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  fn: "getThreshold()(uint256)"
  is: 7
  says: "seven owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  fn: "getOwners()(address[])"
  is: ["0x5301baef230f27c5447fad1eed0282624decd0d5", "0x3b5df4ce0e3b168b6b8f62d177af5d296ad2d87a", "0x77a1f16281d1b6e48b75769c361843a45ceea3ed", "0xbe111f252051ef15989b3360629ebfbc3820ef46", "0x037ce913090490655eb126e67510b9607793d60e", "0xebdf89dda0777418a1f115ddab22e4869d435817", "0xb1a308e7f02798377b7acf685e997e3d774c5863", "0xa98849bf7e8893e1c60e4b3d28eae6d86ce87557", "0x951a4ad43ab5945efd04bda2cae1baf8fc4441d3", "0xd9eae58bd41496736cbe72976e46a3658521f208", "0x5d8f770bdf7f822903dcb484f1d72fba5ae13eab", "0xe94b042ba458b7adfe976f85a8d38e0c88203f62"]
  says: "the twelve owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5301baef230f27c5447fad1eed0282624decd0d5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3b5df4ce0e3b168b6b8f62d177af5d296ad2d87a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x77a1f16281d1b6e48b75769c361843a45ceea3ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xbe111f252051ef15989b3360629ebfbc3820ef46"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x037ce913090490655eb126e67510b9607793d60e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xebdf89dda0777418a1f115ddab22e4869d435817"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xb1a308e7f02798377b7acf685e997e3d774c5863"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xa98849bf7e8893e1c60e4b3d28eae6d86ce87557"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x951a4ad43ab5945efd04bda2cae1baf8fc4441d3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0xd9eae58bd41496736cbe72976e46a3658521f208"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x5d8f770bdf7f822903dcb484f1d72fba5ae13eab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0xe94b042ba458b7adfe976f85a8d38e0c88203f62"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6-need
  call: "0xebdf89dda0777418a1f115ddab22e4869d435817"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  fn: "nonce()(uint256)"
  is: 21
  says: "the Safe has run 21 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xa62d2a75eb39c12e908e9f6bf50f189641692f2e"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Reality module"
  for: [what, action, notes]
- id: reality-bond
  call: "0xa62d2a75eb39c12e908e9f6bf50f189641692f2e"
  fn: "minimumBond()(uint256)"
  is: 100000000000000000
  says: "an answer needs a bond of 0.1 ETH or more"
  for: [notes]
- id: reality-wait
  call: "0xa62d2a75eb39c12e908e9f6bf50f189641692f2e"
  fn: "questionCooldown()(uint32)"
  is: 259200
  says: "an approved proposal waits 3 days"
  for: [notes]
- id: reality-answer
  source: "0xa62d2a75eb39c12e908e9f6bf50f189641692f2e"
  file: RealityModule.sol
  line: 281
  has: "oracle.resultFor(questionId) == bytes32(uint256(1)),"
  says: "the module runs only what a question answered with yes approves"
  for: [what, notes]
- id: module-off
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a62d2a75eb39c12e908e9f6bf50f189641692f2e"
  from: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7951c7ef839e26f63da87a42c9a87986507f1c07"]
  is: 2742905469705
  says: "the Safe holds 2,742,905 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000027ea1e7fb090000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c725c2e5bacf236781acc7698749fbd0862fd7dc8c278420a4b95f961c1ecae69e31d778d19362dad202a4d04a6d651da633a04cda5706ebc618460ab0077883bd1cc26fb8e811cfc1d9f3bcf7f3be42d65ab8c65c8af8bd0fe870f0080c4275e3f3221b827bf10e642892a1dadf36fa053aabe76cc17a9059516837e9c4728542391b4c3e4d9bb3d5ecb5515cdf4125904f64cd8e97396c5eded324f88cff5d6601b2735866c5eb02886094810decec79136a260901435da1d832ba659fc24838102c1c72700b4ca3dfb01eec002636571d17e5d82b900becef3c1ef80d083ac8d1ad784a4f805af5f38891e60821be534b445c11386b829d4d2dc3c05fba857bcf9b191b2cda45f11246ae11599323b3575fe9ac20f633d1104ee4ceb67e264c6f8a9d3f5286ce77de77761cc1d2b623a6b912e5e5045f86f72d6148bf8ced4558b05bb41c6107759b033d1e77e5a6fd858d556ea419e63376fc99ee11233753755064dcdd7c81305247c9c7ef55d39dd596d6022755a1cadf5064d31fbdf2906437bc80651bb831f9a76bfd9fc4600738bbc426ca3a2e35dde4e64df7ed63b4eeedaa3d1b720cddc71d451e010da923a7653ffefca9de64b77b94d10757469a8a5d53e36b611b00000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7951c7ef839e26f63da87a42c9a87986507f1c07":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4be1ee6c32079353ec02354daa14849e74b78df90821f8811866b25d8590cb46": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with seven test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000027ea1e7fb090000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c725c2e5bacf236781acc7698749fbd0862fd7dc8c278420a4b95f961c1ecae69e31d778d19362dad202a4d04a6d651da633a04cda5706ebc618460ab0077883bd1cc26fb8e811cfc1d9f3bcf7f3be42d65ab8c65c8af8bd0fe870f0080c4275e3f3221b827bf10e642892a1dadf36fa053aabe76cc17a9059516837e9c4728542391b4c3e4d9bb3d5ecb5515cdf4125904f64cd8e97396c5eded324f88cff5d6601b2735866c5eb02886094810decec79136a260901435da1d832ba659fc24838102c1c72700b4ca3dfb01eec002636571d17e5d82b900becef3c1ef80d083ac8d1ad784a4f805af5f38891e60821be534b445c11386b829d4d2dc3c05fba857bcf9b191b2cda45f11246ae11599323b3575fe9ac20f633d1104ee4ceb67e264c6f8a9d3f5286ce77de77761cc1d2b623a6b912e5e5045f86f72d6148bf8ced4558b05bb41c6107759b033d1e77e5a6fd858d556ea419e63376fc99ee11233753755064dcdd7c81305247c9c7ef55d39dd596d6022755a1cadf5064d31fbdf2906437bc80651bb831f9a76bfd9fc4600738bbc426ca3a2e35dde4e64df7ed63b4eeedaa3d1b720cddc71d451e010da923a7653ffefca9de64b77b94d10757469a8a5d53e36b611b00000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000027ea1e7fb090000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c725c2e5bacf236781acc7698749fbd0862fd7dc8c278420a4b95f961c1ecae69e31d778d19362dad202a4d04a6d651da633a04cda5706ebc618460ab0077883bd1cc26fb8e811cfc1d9f3bcf7f3be42d65ab8c65c8af8bd0fe870f0080c4275e3f3221b827bf10e642892a1dadf36fa053aabe76cc17a9059516837e9c4728542391b4c3e4d9bb3d5ecb5515cdf4125904f64cd8e97396c5eded324f88cff5d6601b2735866c5eb02886094810decec79136a260901435da1d832ba659fc24838102c1c72700b4ca3dfb01eec002636571d17e5d82b900becef3c1ef80d083ac8d1ad784a4f805af5f38891e60821be534b445c11386b829d4d2dc3c05fba857bcf9b191b2cda45f11246ae11599323b3575fe9ac20f633d1104ee4ceb67e264c6f8a9d3f5286ce77de77761cc1d2b623a6b912e5e5045f86f72d6148bf8ced4558b05bb41c6107759b033d1e77e5a6fd858d556ea419e63376fc99ee11233753755064dcdd7c81305247c9c7ef55d39dd596d6022755a1cadf5064d31fbdf2906437bc80651bb831f9a76bfd9fc4600738bbc426ca3a2e35dde4e64df7ed63b4eeedaa3d1b720cddc71d451e010da923a7653ffefca9de64b77b94d10757469a8a5d53e36b611b00000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7951c7ef839e26f63da87a42c9a87986507f1c07":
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
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005301baef230f27c5447fad1eed0282624decd0d5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7951c7ef839e26f63da87a42c9a87986507f1c07"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005301baef230f27c5447fad1eed0282624decd0d5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys seven of its twelve owners; eleven are ECDSA keys. A quantum attacker who derives seven of them can take all it holds, above all 2,742,905 aEthUSDC. Its Reality module also runs what an answered question approves; no key of its own is involved.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7951c7ef839e26f63da87a42c9a87986507f1c07#readProxyContract) needs seven of its twelve owners; eleven are keys and one is itself a Safe.
- In a simulation, seven test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x7951c7ef839e26f63da87a42c9a87986507f1c07) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 7 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7951c7ef839e26f63da87a42c9a87986507f1c07: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 257.53 ETH + 9 priced tokens = $4,115,145, of it $2,742,195 on deposit, net of debt
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- The Reality module 0xa62d2a75 runs proposals that a question on Reality.eth answered with yes. It asks for no signature, so it adds no key. How safe those answers are is not judged here.
- No guard is set.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
