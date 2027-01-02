---
id: gnosissafe-c912b568-owner-ecdsa-keys
format: 2
title: "Nine forged owner keys can empty the Safe that holds ETH0's reserve"
status: confirmed
severity: MEDIUM
justification: "Nine forged owner keys move the reserve behind ETH0; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  name: "GnosisSafe"
  project: usual
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc912b5684a1df198294d8b931b3926a14d700f64#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1488767
  whose: users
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
- id: swap-sel
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: swapOwner(address,address,address)
  says: "the singleton's code holds swapOwner's selector 0xe318b52b"
  for: [action, notes]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  fn: "getThreshold()(uint256)"
  is: 9
  says: "nine owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  fn: "getOwners()(address[])"
  is: ["0xeeeee6e51aa8d40ec70210f76fb278977103fbda", "0xdf758f044e3761ad52e1b96e1a468f03f565334b", "0x8d08338c592cf18c586c43d6b567cb938614f6b8", "0x6bc737ad5213ea26a3a1bb73431598af2167cdbd", "0xd09c7955c38b9acdc293e006bd5d0c059a57699a", "0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0x533c0b7959eb6f042e19ca40700a7af22f69e2d8", "0x0bb03bdf016c9f99aae32fb2da303e79a9e6fec7", "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3", "0x3b9eaf01facee23846cea722a92e853bee064d69", "0x189339ff517172d91e14dca03ac843c6d7a4eb5e", "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52", "0x1f7f8786d8699cc4d722aeaed5797a6d8a6815d5", "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7", "0xeb6927e3599d1ee873b348efc99e81b36179cdaf"]
  says: "the fifteen owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xeeeee6e51aa8d40ec70210f76fb278977103fbda"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdf758f044e3761ad52e1b96e1a468f03f565334b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8d08338c592cf18c586c43d6b567cb938614f6b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6bc737ad5213ea26a3a1bb73431598af2167cdbd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd09c7955c38b9acdc293e006bd5d0c059a57699a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xfe45baf0f18c207152a807c1b05926583cfe2e4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x533c0b7959eb6f042e19ca40700a7af22f69e2d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x0bb03bdf016c9f99aae32fb2da303e79a9e6fec7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x3b9eaf01facee23846cea722a92e853bee064d69"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x189339ff517172d91e14dca03ac843c6d7a4eb5e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-13
  code: "0x1f7f8786d8699cc4d722aeaed5797a6d8a6815d5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-14
  code: "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-15
  code: "0xeb6927e3599d1ee873b348efc99e81b36179cdaf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  fn: "nonce()(uint256)"
  is: 10
  says: "the Safe has run 10 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc912b5684a1df198294d8b931b3926a14d700f64"]
  is: 775305386295816037960
  says: "the Safe holds 775 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002a07860d17911f264800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024941ae69d89d45226761b8619973cfe28783d83353086ae08056efb5fd51f38530577c9217a74b98eed5059acef6334b76b50e7a1aba87cdb62a7b70a69c05e3591b76d3a1d65d66a1163f362e0cb396f11a964d703a3187d8c771e013238dd86ce307d6f454826a62be0f651a954dfa8b0b8d1f9287f7c7df1a6024a45ea91981621ca0f64cfc0c3696875b0bb9a842ae97730e858508e90fd420a1f577da99d3ca9b349bce3c3f6927192191afda5b9b8ae1c0dddb44eb60da3f8ecfd1cf0ce5d1da1b56cfe2f7070ca0032e4d74da37b80214fe765813e3eb5982a1b262057d41f5c53581b3fca961b50056321bf9882be17ebd4d71789b74a1ee74fbc5e609d09e141bd68d931ba6360a222d413aa1b30ebdeaf9bd1fcdf1cab6db469241c503617fd677b417df1cdc15328d3e68016e7b279d6e52563cdb9f427d79b5f16c2ed880331cde30452b131b4e43cbb577d5d89126a3d7c2c19e5cb80c188f8e886bded610921bcda4ca612482a7cea09429fdaa4199f32a9fe6d7de0c37f95a892445b1c8df1b106e49f365b652f83152bd600c5776b06f3e9d8c0be058cb48617a50dec9590227ce14abb8065a862829dfd27d238c894e7d47d22f43e48d8f3e7c450c0232801bf495eb471b3091d1eeb614cb0d3a45a1c1be57a1554ec40fc22ee1d552e6b17c2b3d0231faf278f4be86003a9eec153401c9190a159446842ed1c33f3e8977371b62faf0d4ac5c8f2fddec9ef223d9ef737b3956078dbdf4358a6161d740bb6a0a7d695adaa556fbcb06b941019eb6cf00c558152afc209a8470bf16d3e6ab44671c0000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc912b5684a1df198294d8b931b3926a14d700f64":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4be1ee6c32079353ec02354daa14849e74b78df90821f8811866b25d8590cb46": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6f42c169476e56af46b41f5534925ca0e6b78b043f44e06dcfc5f3bd89762dc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6546bf51451f30be8a5f1ba06adb9316734725963f16bbbccdb25b67ef861fe5": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with nine test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002a07860d17911f264800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024941ae69d89d45226761b8619973cfe28783d83353086ae08056efb5fd51f38530577c9217a74b98eed5059acef6334b76b50e7a1aba87cdb62a7b70a69c05e3591b76d3a1d65d66a1163f362e0cb396f11a964d703a3187d8c771e013238dd86ce307d6f454826a62be0f651a954dfa8b0b8d1f9287f7c7df1a6024a45ea91981621ca0f64cfc0c3696875b0bb9a842ae97730e858508e90fd420a1f577da99d3ca9b349bce3c3f6927192191afda5b9b8ae1c0dddb44eb60da3f8ecfd1cf0ce5d1da1b56cfe2f7070ca0032e4d74da37b80214fe765813e3eb5982a1b262057d41f5c53581b3fca961b50056321bf9882be17ebd4d71789b74a1ee74fbc5e609d09e141bd68d931ba6360a222d413aa1b30ebdeaf9bd1fcdf1cab6db469241c503617fd677b417df1cdc15328d3e68016e7b279d6e52563cdb9f427d79b5f16c2ed880331cde30452b131b4e43cbb577d5d89126a3d7c2c19e5cb80c188f8e886bded610921bcda4ca612482a7cea09429fdaa4199f32a9fe6d7de0c37f95a892445b1c8df1b106e49f365b652f83152bd600c5776b06f3e9d8c0be058cb48617a50dec9590227ce14abb8065a862829dfd27d238c894e7d47d22f43e48d8f3e7c450c0232801bf495eb471b3091d1eeb614cb0d3a45a1c1be57a1554ec40fc22ee1d552e6b17c2b3d0231faf278f4be86003a9eec153401c9190a159446842ed1c33f3e8977371b62faf0d4ac5c8f2fddec9ef223d9ef737b3956078dbdf4358a6161d740bb6a0a7d695adaa556fbcb06b941019eb6cf00c558152afc209a8470bf16d3e6ab44671c0000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002a07860d17911f264800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024941ae69d89d45226761b8619973cfe28783d83353086ae08056efb5fd51f38530577c9217a74b98eed5059acef6334b76b50e7a1aba87cdb62a7b70a69c05e3591b76d3a1d65d66a1163f362e0cb396f11a964d703a3187d8c771e013238dd86ce307d6f454826a62be0f651a954dfa8b0b8d1f9287f7c7df1a6024a45ea91981621ca0f64cfc0c3696875b0bb9a842ae97730e858508e90fd420a1f577da99d3ca9b349bce3c3f6927192191afda5b9b8ae1c0dddb44eb60da3f8ecfd1cf0ce5d1da1b56cfe2f7070ca0032e4d74da37b80214fe765813e3eb5982a1b262057d41f5c53581b3fca961b50056321bf9882be17ebd4d71789b74a1ee74fbc5e609d09e141bd68d931ba6360a222d413aa1b30ebdeaf9bd1fcdf1cab6db469241c503617fd677b417df1cdc15328d3e68016e7b279d6e52563cdb9f427d79b5f16c2ed880331cde30452b131b4e43cbb577d5d89126a3d7c2c19e5cb80c188f8e886bded610921bcda4ca612482a7cea09429fdaa4199f32a9fe6d7de0c37f95a892445b1c8df1b106e49f365b652f83152bd600c5776b06f3e9d8c0be058cb48617a50dec9590227ce14abb8065a862829dfd27d238c894e7d47d22f43e48d8f3e7c450c0232801bf495eb471b3091d1eeb614cb0d3a45a1c1be57a1554ec40fc22ee1d552e6b17c2b3d0231faf278f4be86003a9eec153401c9190a159446842ed1c33f3e8977371b62faf0d4ac5c8f2fddec9ef223d9ef737b3956078dbdf4358a6161d740bb6a0a7d695adaa556fbcb06b941019eb6cf00c558152afc209a8470bf16d3e6ab44671c0000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc912b5684a1df198294d8b931b3926a14d700f64":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x4be1ee6c32079353ec02354daa14849e74b78df90821f8811866b25d8590cb46": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6f42c169476e56af46b41f5534925ca0e6b78b043f44e06dcfc5f3bd89762dc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eeeee6e51aa8d40ec70210f76fb278977103fbda000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc912b5684a1df198294d8b931b3926a14d700f64"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eeeee6e51aa8d40ec70210f76fb278977103fbda000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: reserve
  source: "0x2927f2ca4620f5559e2ebe9bd59663e090c0bb7b"
  file: src/constants.sol
  line: 65
  has: address constant TREASURY_MAINNET = 0xc912B5684a1dF198294D8b931B3926a14d700F64;
  says: "the source of ETH0's minting contract names this Safe as its treasury"
  for: [what, whose, justification, notes]
- id: team
  source: "0x2927f2ca4620f5559e2ebe9bd59663e090c0bb7b"
  file: src/daoCollateral/DaoCollateral.sol
  line: 60
  has: "/// @author  Usual Tech team"
  says: "the verified source of ETH0's minting contract names Usual's team"
  for: [project]
- id: reserve-code
  storage: "0xaad0a80fb8f0da4799e457b5ae8ea70fa61a45fc"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000002927f2ca4620f5559e2ebe9bd59663e090c0bb7b"
  says: "the code that the contract which mints and redeems ETH0 runs"
  for: [whose, notes]
- id: treasury-slot
  storage: "0xaad0a80fb8f0da4799e457b5ae8ea70fa61a45fc"
  slot: "0xb6b5806749b83e5a37ff64f3aa7a7ce3ac6e8a80a998e853c1d3efe545237c08"
  is: "0x000000000000000000000000c912b5684a1df198294d8b931b3926a14d700f64"
  says: "the minting contract's own storage names this Safe as its treasury"
  for: [what, whose, notes]
- id: eth0-slot
  storage: "0xaad0a80fb8f0da4799e457b5ae8ea70fa61a45fc"
  slot: "0xb6b5806749b83e5a37ff64f3aa7a7ce3ac6e8a80a998e853c1d3efe545237c06"
  is: "0x000000000000000000000000734eec7930bc84ec5732022b9eb949a81fb89abe"
  says: "the minting contract's own storage names the token it mints and burns"
  for: [what, whose, notes]
- id: eth0-supply
  call: "0x734eec7930bc84ec5732022b9eb949a81fb89abe"
  fn: "totalSupply()(uint256)"
  is: 756626021651752675720
  says: "756.63 ETH0 exist"
  for: [what, whose, notes]
- id: reserve-in
  source: "0x2927f2ca4620f5559e2ebe9bd59663e090c0bb7b"
  file: src/daoCollateral/DaoCollateral.sol
  line: 374
  has: safeTransferFrom(msg.sender, $.treasury, amount);
  says: "whoever mints ETH0 pays the collateral into the treasury"
  for: [what, whose, justification, notes]
- id: reserve-out
  source: "0x2927f2ca4620f5559e2ebe9bd59663e090c0bb7b"
  file: src/daoCollateral/DaoCollateral.sol
  line: 491
  has: safeTransferFrom($.treasury, msg.sender, returnedCollateral);
  says: "whoever redeems ETH0 is paid out of the treasury"
  for: [what, whose, justification, notes]
- id: shared-1
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "getOwners()(address[])"
  is: ["0xebc9b8f11da82cc17ffec763de7eb1daa735bb3c", "0xda1a7e2d400f09292f22d02343e9bf8445eaa71c", "0x8d08338c592cf18c586c43d6b567cb938614f6b8", "0x6bc737ad5213ea26a3a1bb73431598af2167cdbd", "0xd09c7955c38b9acdc293e006bd5d0c059a57699a", "0xfe45baf0f18c207152a807c1b05926583cfe2e4b", "0x0bb03bdf016c9f99aae32fb2da303e79a9e6fec7", "0x533c0b7959eb6f042e19ca40700a7af22f69e2d8", "0x72e581d9ac8e98e7732d6e656636db0c61702fc0", "0x118d6dcf55a0dfbc3d1052fbd41a483f8a6a68b3", "0x3b9eaf01facee23846cea722a92e853bee064d69", "0x91c5da0cefc781545b6b9ad0438d1a944b6ddc52", "0x1f7f8786d8699cc4d722aeaed5797a6d8a6815d5", "0xd0f657d3cebb51ceea20dfb3af6213fa1cecd5a7", "0x2881eddf8635e6dde17d971ff05f934b67aa9ad1"]
  says: "Safe 0xdd82875f has 11 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  fn: "getThreshold()(uint256)"
  is: 8
  says: "and needs 8 of them"
  for: [what, notes]
- id: usd0-reserve
  call: "0x0594cb5ca47efe1ff25c7b8b43e221683b4db34c"
  fn: "getContract(bytes32)(address)"
  args: ["0x3c74554757c1203534218042b8d76bc79e3c883a6630fe8cc9cc4374e80f3864"]
  is: "0xdd82875f0840aad58a455a70b88eed9f59cec7c7"
  says: "Usual's registry names that Safe as the treasury of USD0"
  for: [what, notes]
- id: counts
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2325f07cbcf3b261dc3c5d236c2919ce71be79e7/money-owners/named-by-contracts/README.md#L24"
  says: "parithosh's record lists this Safe as named by ETH0's minting contract as its treasury, holding ETH0's reserve"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 9-of-15 plain-key owners at the block; the run's nine test keys recover to the override slots keccak(addr,2) alone and move all 775.3 wstETH; DaoCollateral names the Safe as ETH0's treasury"
  claims: "9b655b8473b372d7d0fd082dce61c258177187397ba3281de3a0e3f113e57da2"
related: [gnosissafe-dd82875f-owner-ecdsa-keys]
---

## What happens

This Safe holds the reserve behind Usual's ETH0: minters pay in here and redeemers are paid from here. It obeys nine of its fifteen ECDSA owners. Whoever derives nine keys can take the reserve, above all 775.3 wstETH. Eight of the same keys open the Safe with USD0's reserve.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc912b5684a1df198294d8b931b3926a14d700f64#readProxyContract) needs nine of its fifteen owners, none with code.
- In a simulation, nine test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0xc912b5684a1df198294d8b931b3926a14d700f64) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 9 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify and Etherscan (a Similar Match only) for 0xc912b5684a1df198294d8b931b3926a14d700f64: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,488,767
- No module and no guard at the block, so no other key set moves the money. The card names no canceller, guardian or pause, so there is nothing of the kind for forged keys to remove.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: wstETH $1.5M; $1.5M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Whose money: 0xaad0a80fb8f0da4799e457b5ae8ea70fa61a45fc, the contract that mints and redeems Usual's ETH0, names this Safe as its treasury in its source and in its own storage (reserve, treasury-slot); it mints ETH0 when collateral is paid into this Safe and pays collateral out of it on redemption (reserve-in, reserve-out). The token it mints is 0x734eec7930bc84ec5732022b9eb949a81fb89abe (eth0-slot), of which 756.63 ETH0 exist (eth0-supply). Parithosh's record lists this Safe as named by that contract as ETH0's reserve (check counts). So it is the money of ETH0's holders.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xdd82875f, the reserve of Usual's USD0, which needs eight. Our price list has none of its tokens; by Usual's own oracle they are worth $536M (its card).
- The simulation writes test keys into the owner list and changes nothing else.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
- 2027-01-01: named as the treasury of Usual's ETH0 by the code that mints it, so `whose` is the users (#6610).
- 2027-01-01: checked at block 26,740,000: owners and threshold, the run, the action's selector, the team and whose; left a candidate for a reader with a working source lookup to stamp.
- 2027-01-02: confirmed for #7375; its name and code read with a working source lookup.
