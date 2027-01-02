---
id: gnosissafe-8b4334d4-owner-ecdsa-keys
format: 2
title: "Six forged owner keys can empty this 6-of-11 Safe"
status: confirmed
severity: MEDIUM
justification: "Six forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  name: "GnosisSafe"
  project: tokemak
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b4334d4812c530574bd4f2763fcd22de94a969b#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5709539
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for: [what, justification]
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for: [evidence-1, notes]
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for: [what, evidence-1, justification]
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for: [action, notes]
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for: [action, notes]
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for: [action, notes]
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for: [notes]
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for: [action, justification, notes]
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for: [action, justification]
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for: [action, justification]
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for: [action, justification]
- id: threshold
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  fn: "getOwners()(address[])"
  is: ["0x4dbbdbd5a047200ea98546ce3531c0f7e4e4dcb2", "0x460eab9041d85be2ab8512896c5df9a8932d5b50", "0xaec19b0bd5ea526b01862a3d766337e32a0c829e", "0xa9fae4d613adb44f23839a4c52c9ca6af25bbb4a", "0x8969ff7a0140dc935fd75d7ba27acd42793143f2", "0x4ab8ec9dc7ffae83551cddc3778da21a94497332", "0x106b86d14f7febef29436d14f9ef7ccc5a2c4699", "0x575f7a57fce3567709f9e0a4b066a1d2835e5f4e", "0x2d975be27dc534dca48d423c2e8a0d61f9b72b61", "0x668193b5c71d22207e32e8b54d699c97c39dc9a8", "0x0979f633ac8b35f17e2dd4a50ccbfab30ab25993"]
  says: "the eleven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4dbbdbd5a047200ea98546ce3531c0f7e4e4dcb2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x460eab9041d85be2ab8512896c5df9a8932d5b50"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xaec19b0bd5ea526b01862a3d766337e32a0c829e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa9fae4d613adb44f23839a4c52c9ca6af25bbb4a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8969ff7a0140dc935fd75d7ba27acd42793143f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x4ab8ec9dc7ffae83551cddc3778da21a94497332"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x106b86d14f7febef29436d14f9ef7ccc5a2c4699"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x575f7a57fce3567709f9e0a4b066a1d2835e5f4e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x2d975be27dc534dca48d423c2e8a0d61f9b72b61"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x668193b5c71d22207e32e8b54d699c97c39dc9a8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x0979f633ac8b35f17e2dd4a50ccbfab30ab25993"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  fn: "nonce()(uint256)"
  is: 1818
  says: "the Safe has run 1,818 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getDelegates(address,uint48,uint8)(address[],uint48)"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b", 0, 50]
  is: [["0x8969ff7a0140dc935fd75d7ba27acd42793143f2", "0x5a3099296fa561b298b39efd87e69dcd99fde410", "0x6859e4d86efa211eced3ee11b56709125208a643", "0x123cc4afa59160c6328c0152cf333343f510e5a3", "0xa9fae4d613adb44f23839a4c52c9ca6af25bbb4a", "0xbd445883d29a1631c8a69d1f26537f4f551d7763"], 0]
  says: "six accounts are listed as delegates"
  for: [what, action, notes]
- id: delegate-1
  code: "0x123cc4afa59160c6328c0152cf333343f510e5a3"
  is: empty
  says: "this delegate has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b", "0x123cc4afa59160c6328c0152cf333343f510e5a3", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [200000000000, 0, 1440, 29976087, 17]
  says: "0x123cc4af may send 200,000 USDC each day (1,440 minutes)"
  for: [what, action, notes]
- id: allowance-1-usdc-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000008b4334d4812c530574bd4f2763fcd22de94a969b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000002e90edd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000123cc4afa59160c6328c0152cf333343f510e5a300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x123cc4afa59160c6328c0152cf333343f510e5a3"
  is: "0x"
  says: "that key alone sends 200,000 USDC of the Safe to a stranger"
  for: [what, notes]
- id: allowance-1-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b", "0x123cc4afa59160c6328c0152cf333343f510e5a3", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [12000000000000000000, 0, 10080, 29976059, 67]
  says: "0x123cc4af may send 12 stETH each week (10,080 minutes)"
  for: [what, action, notes]
- id: allowance-1-steth-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000008b4334d4812c530574bd4f2763fcd22de94a969b000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe84000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000a688906bd8b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000123cc4afa59160c6328c0152cf333343f510e5a300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x123cc4afa59160c6328c0152cf333343f510e5a3"
  is: "0x"
  says: "that key alone sends 12.00 stETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000008b4334d4812c530574bd4f2763fcd22de94a969b000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe84000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000a688906bd8b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000123cc4afa59160c6328c0152cf333343f510e5a300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: allowance-2-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b", "0x8969ff7a0140dc935fd75d7ba27acd42793143f2", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 0, 29712601, 1]
  says: "0x8969ff7a may send 10.0 stETH more, with no reset"
  for: [notes]
- id: allowance-3-steth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b", "0x6859e4d86efa211eced3ee11b56709125208a643", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 1100000000000000000, 0, 29182606, 3]
  says: "0x6859e4d8 may send 8.9 stETH more, with no reset"
  for: [notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b"]
  is: 2299945761084952468992
  says: "the Safe holds 2,300 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007cae28c4126606de00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186ab9e8638a7a9b00b566b8ab01305d13de373b7b2106d236cc367ed561b3b34f72fb6eb947e3e2a2a3ef48d760212d0915248261b5063d21cf6de8966d2053adc1cc7953e44830e9f6cb79e5d1b8a4a3cff97341b5b4aa3d49e12faf749303753f678248fa2a7372949a3b94af024e3f3cf84ae474f5c2415fda8b6aeacfa5562d41b2c6d4c784b78abe792b104707e5516f8fe051d7301a0a226d969f5393c41b0901de875bd236f4062ef0f5cc4de323eb4eb0e699429b9cf364c5dd1fb3b0f09f31c3aef2856ccf096ce937274375c64d8aae66500a29e4004fb6165c8cc10ba78777a949688022e47aaada922eb8ab9181c1a61d2f6b2e47974ba64e2a097f604b91cde03cb9c6d71ba75d34d31cb4cfb6de8d76cd182a0fdd7edf3b69257d5d21af31f848b89b7fa1b87dda53ff2f8206f356a6c003d83c309f9cd39b76ec5336e0f1c9888f1a52417c0dc883e443741fc88953e61ee840b1730810cf31ced1b30a33d43c608976d2bf5e22c7f28c9babdc9fe77f3acb57cc4ab909f445818feb1fb1f1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b4334d4812c530574bd4f2763fcd22de94a969b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xa965ead33b6bacab1f70cebe7f17267afe197c23798e76380a8fc0f5537ce6a1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with six test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007cae28c4126606de00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186ab9e8638a7a9b00b566b8ab01305d13de373b7b2106d236cc367ed561b3b34f72fb6eb947e3e2a2a3ef48d760212d0915248261b5063d21cf6de8966d2053adc1cc7953e44830e9f6cb79e5d1b8a4a3cff97341b5b4aa3d49e12faf749303753f678248fa2a7372949a3b94af024e3f3cf84ae474f5c2415fda8b6aeacfa5562d41b2c6d4c784b78abe792b104707e5516f8fe051d7301a0a226d969f5393c41b0901de875bd236f4062ef0f5cc4de323eb4eb0e699429b9cf364c5dd1fb3b0f09f31c3aef2856ccf096ce937274375c64d8aae66500a29e4004fb6165c8cc10ba78777a949688022e47aaada922eb8ab9181c1a61d2f6b2e47974ba64e2a097f604b91cde03cb9c6d71ba75d34d31cb4cfb6de8d76cd182a0fdd7edf3b69257d5d21af31f848b89b7fa1b87dda53ff2f8206f356a6c003d83c309f9cd39b76ec5336e0f1c9888f1a52417c0dc883e443741fc88953e61ee840b1730810cf31ced1b30a33d43c608976d2bf5e22c7f28c9babdc9fe77f3acb57cc4ab909f445818feb1fb1f1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000007cae28c4126606de00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186ab9e8638a7a9b00b566b8ab01305d13de373b7b2106d236cc367ed561b3b34f72fb6eb947e3e2a2a3ef48d760212d0915248261b5063d21cf6de8966d2053adc1cc7953e44830e9f6cb79e5d1b8a4a3cff97341b5b4aa3d49e12faf749303753f678248fa2a7372949a3b94af024e3f3cf84ae474f5c2415fda8b6aeacfa5562d41b2c6d4c784b78abe792b104707e5516f8fe051d7301a0a226d969f5393c41b0901de875bd236f4062ef0f5cc4de323eb4eb0e699429b9cf364c5dd1fb3b0f09f31c3aef2856ccf096ce937274375c64d8aae66500a29e4004fb6165c8cc10ba78777a949688022e47aaada922eb8ab9181c1a61d2f6b2e47974ba64e2a097f604b91cde03cb9c6d71ba75d34d31cb4cfb6de8d76cd182a0fdd7edf3b69257d5d21af31f848b89b7fa1b87dda53ff2f8206f356a6c003d83c309f9cd39b76ec5336e0f1c9888f1a52417c0dc883e443741fc88953e61ee840b1730810cf31ced1b30a33d43c608976d2bf5e22c7f28c9babdc9fe77f3acb57cc4ab909f445818feb1fb1f1b0000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8b4334d4812c530574bd4f2763fcd22de94a969b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004dbbdbd5a047200ea98546ce3531c0f7e4e4dcb2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8b4334d4812c530574bd4f2763fcd22de94a969b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004dbbdbd5a047200ea98546ce3531c0f7e4e4dcb2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8b4334d4812c530574bd4f2763fcd22de94a969b"]
  is: 2154782547900
  says: "and 2,154,783 USDC"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/68d7a2729d7a0783dd823ec2b7921e0083f7038f/money-owners/project-pages/README.md"
  says: "Tokemak's README names this exact address as its treasury; and who paid in"
  for: [project, whose, notes]
- id: team-page
  ref: "https://github.com/Tokemak/tokemak-smart-contracts-public/blob/59315d3224825d884565b7d1b96b20c788be7129/README.md#L19"
  says: "Tokemak's own README lists this exact address as its Treasury Address (Multisig)"
  for: [project, whose, notes]
- id: whose-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/18a1cc20103e5327078e1dc4f7e9a3d5df4ccf2b/whose-7282/tokemak.txt"
  says: "what it holds today by source, and what its delegate 0x123cc4af and 0x68ef5a0a took from it and sent back"
  for: [whose, notes]
- id: treasury-toke
  logs: "0x2e9d63788249371f1dfc918a52f8d799f4a38c94"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009e0bce7ec474b481492610eb9dd5d69eb03718d5", "0x0000000000000000000000008b4334d4812c530574bd4f2763fcd22de94a969b"]
  from: 12961624
  to: 12961624
  min: 1
  has: "00000000000000000000000000000000000000000052b7d2dcc80cd2e4000000"
  says: "all 100,000,000 TOKE of the first supply were paid in"
  for: [whose, notes]
- id: treasury-sale
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c803737d3e12cc4034dde0b2457684322100ac38", "0x0000000000000000000000008b4334d4812c530574bd4f2763fcd22de94a969b"]
  from: 12975258
  to: 12975258
  min: 1
  has: "00000000000000000000000000000000000000000000000000000cf37a73c1b1"
  says: "Tokemak's sale contract paid in 14,239,871 USDC"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Six test keys in the owners' slots move all 2,300 stETH (taken, one-short, refused); Tokemak's README line 19 names this Safe its Treasury (Multisig), so operator"
  claims: "8ac7d3efd44deb234f48bea0e4a8aef0cc625be513f1140b5d39d6b33ebf7801"
related: []
---

## What happens

This Safe obeys six of its eleven owners, all ECDSA keys. A quantum attacker who derives six of them can take all it holds, above all 2,300 stETH and 2,154,783 USDC. One more key can send 200,000 USDC a day alone, through its Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8b4334d4812c530574bd4f2763fcd22de94a969b#readProxyContract) needs six of its eleven owners, none with code.
- In a simulation, six test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x8b4334d4812c530574bd4f2763fcd22de94a969b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 6 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- Sourcify for 0x8b4334d4812c530574bd4f2763fcd22de94a969b: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,740,000: 0.76 ETH + 4 priced tokens = $5,709,539
- The Allowance Module is a second way in, and the shorter one for the USDC: delegate 0x123cc4af, not an owner, can send 200,000 USDC a day and 12 stETH a week alone. Two more delegates, 0x8969ff7a and 0x6859e4d8, can send about 10 stETH each, once. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $3.5M, USDC $2.2M, morphoTenUSDC $66k, TOKE $48k, WETH $30k, ETH $1k; $5.8M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out morphoTenUSDC ($66k), TOKE ($48k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Tokemak's own. Tokemak's README names this address "Treasury Address (Multisig)" (named). All of the first TOKE supply came here, and so did the 14.2 million USDC that Tokemak's sale contract took from buyers (treasury-toke, treasury-sale). Who else paid in is listed in check who-paid. A project's own treasury or budget counts as the operator's (the census on #6753).
- What it holds today (whose-read, team-page): most came back through 0x123cc4af, the delegate its owners let spend 200,000 USDC a day, which returned 3,615,594 USDC for the 3,615,000 it took from here, and through 0x68ef5a0a, which swapped the treasury's rewards for WETH; the rest is trades of its own sums and 987 ETH that 0x6d21266d paid in 2021. Nothing in it is a deposit anyone takes back.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.
- 2027-01-01: whose money: open, now `operator`; the project's own page names this Safe as its treasury.
- 2027-01-01: confirmed, with Tokemak's README cited at its line (#7282).
