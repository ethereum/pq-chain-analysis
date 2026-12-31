---
id: gnosissafe-cea80390-vault-owner-keys
format: 2
title: "Four forged keys can empty ether.fi's Liquid vaults"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take what the vaults can move, most of it after a day; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcea8039076e35a825854c5c2f85659430b06ec96#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 104128087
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
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: "getOwners()(address[])"
  is: ["0x95a2115018b84cfe0630c16cca277e1569a84bef", "0x4a4e996dd8f36dcf46b30a7f97877da922323eeb", "0x3de2da610996ea5a72b9af7cb8740cac48a9329f", "0x83954fbd07f8a868f4a72103e7bbcc8ec59cea1c", "0xe63794cf405678382764a4dec1e56c43b45605c9", "0x9eac7114d1a1eabc4732a886795cfd9e6e35843f"]
  says: "the six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x95a2115018b84cfe0630c16cca277e1569a84bef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x4a4e996dd8f36dcf46b30a7f97877da922323eeb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x3de2da610996ea5a72b9af7cb8740cac48a9329f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x83954fbd07f8a868f4a72103e7bbcc8ec59cea1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xe63794cf405678382764a4dec1e56c43b45605c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x9eac7114d1a1eabc4732a886795cfd9e6e35843f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x95a2115018b84cfe0630c16cca277e1569a84bef"
  min: 67
  says: "this key has sent 67 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0x4a4e996dd8f36dcf46b30a7f97877da922323eeb"
  min: 435
  says: "this key has sent 435 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x3de2da610996ea5a72b9af7cb8740cac48a9329f"
  min: 111
  says: "this key has sent 111 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0x83954fbd07f8a868f4a72103e7bbcc8ec59cea1c"
  min: 188
  says: "this key has sent 188 transactions, so it is live"
  for: [action, notes]
- id: owner-5-live
  nonce: "0xe63794cf405678382764a4dec1e56c43b45605c9"
  min: 90
  says: "this key has sent 90 transactions, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0x9eac7114d1a1eabc4732a886795cfd9e6e35843f"
  min: 2589
  says: "this key has sent 2,589 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: "nonce()(uint256)"
  is: 409
  says: "the Safe has run 409 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: sub-eth-name
  call: "0x144adb2e7db81349a20a9a3241aa07161da6bd0a"
  fn: "name()(string)"
  is: "subVaultLiquidETH"
  says: "the vault 0x144adb2e is subVaultLiquidETH"
  for: [what]
- id: sub-eth-roles
  call: "0x144adb2e7db81349a20a9a3241aa07161da6bd0a"
  fn: "authority()(address)"
  is: "0x5a43192989d946488e74b2c24b019efa4e761d13"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: sub-eth-roles-owner
  call: "0x5a43192989d946488e74b2c24b019efa4e761d13"
  fn: "owner()(address)"
  is: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  says: "this Safe owns that role list"
  for: [what, evidence-2, notes]
- id: sub-usd-name
  call: "0xe23f406ba4fed4f1aa6f264081b11eeac90ad80f"
  fn: "name()(string)"
  is: "subVaultLiquidUSD"
  says: "the vault 0xe23f406b is subVaultLiquidUSD"
  for: [what]
- id: sub-usd-roles
  call: "0xe23f406ba4fed4f1aa6f264081b11eeac90ad80f"
  fn: "authority()(address)"
  is: "0xb5acffc1873174fcf9cc0c3fdefa34bc98078b14"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: sub-usd-roles-owner
  call: "0xb5acffc1873174fcf9cc0c3fdefa34bc98078b14"
  fn: "owner()(address)"
  is: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  says: "this Safe owns that role list"
  for: [what, evidence-2, notes]
- id: eth-name
  call: "0xf0bb20865277abd641a307ece5ee04e79073416c"
  fn: "name()(string)"
  is: "Ether.Fi Liquid ETH"
  says: "the vault 0xf0bb2086 is Ether.Fi Liquid ETH"
  for: [what]
- id: eth-roles
  call: "0xf0bb20865277abd641a307ece5ee04e79073416c"
  fn: "authority()(address)"
  is: "0x485bde66bb668a51f2372e34e45b1c6226798122"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: eth-roles-owner
  call: "0x485bde66bb668a51f2372e34e45b1c6226798122"
  fn: "owner()(address)"
  is: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  says: "the timelock owns that role list"
  for: [what, evidence-2, notes]
- id: usd-name
  call: "0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"
  fn: "name()(string)"
  is: "Ether.Fi Liquid USD"
  says: "the vault 0x08c6f91e is Ether.Fi Liquid USD"
  for: [what]
- id: usd-roles
  call: "0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"
  fn: "authority()(address)"
  is: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: usd-roles-owner
  call: "0xaba6ba1e95e0926a6a6b917fe4e2f19ceae4ff2e"
  fn: "owner()(address)"
  is: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  says: "the timelock owns that role list"
  for: [what, evidence-2, notes]
- id: btc-name
  call: "0x5f46d540b6ed704c3c8789105f30e075aa900726"
  fn: "name()(string)"
  is: "Ether.Fi Liquid BTC"
  says: "the vault 0x5f46d540 is Ether.Fi Liquid BTC"
  for: [what]
- id: btc-roles
  call: "0x5f46d540b6ed704c3c8789105f30e075aa900726"
  fn: "authority()(address)"
  is: "0x49f954c67ff235034b69b8a59fbe309a40256c8d"
  says: "the vault asks this role list who may do what"
  for: [what, notes]
- id: btc-roles-owner
  call: "0x49f954c67ff235034b69b8a59fbe309a40256c8d"
  fn: "owner()(address)"
  is: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  says: "the timelock owns that role list"
  for: [what, evidence-2, notes]
- id: timelock-wait
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "an order waits 24 hours in the timelock"
  for: [what, notes]
- id: timelock-order
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xcea8039076e35a825854c5c2f85659430b06ec96"]
  is: true
  says: "this Safe may order changes in the timelock"
  for: [what, notes]
- id: timelock-run
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xcea8039076e35a825854c5c2f85659430b06ec96"]
  is: true
  says: "this Safe may run changes in the timelock"
  for: [what, notes]
- id: timelock-cancel
  call: "0xd829f278016b90fec735f9a12bf8b75e06102c89"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xcea8039076e35a825854c5c2f85659430b06ec96"]
  is: true
  says: "this Safe may cancel changes in the timelock"
  for: [what, notes]
- id: open-runs
  call: "0x5a43192989d946488e74b2c24b019efa4e761d13"
  data: "0xc6b0263e000000000000000000000000144adb2e7db81349a20a9a3241aa07161da6bd0af6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  from: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  is: "0x"
  says: "the Safe can let anyone send the vault's tokens out, at once"
  for: [what, evidence-2, notes]
- id: open-stranger
  call: "0x5a43192989d946488e74b2c24b019efa4e761d13"
  data: "0xc6b0263e000000000000000000000000144adb2e7db81349a20a9a3241aa07161da6bd0af6e715d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: held-1
  call: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  fn: "balanceOf(address)(uint256)"
  args: ["0x144adb2e7db81349a20a9a3241aa07161da6bd0a"]
  is: 12000000000000000000000
  says: "0x144adb2e holds 12,000 weETH"
  for: [what, notes]
- id: held-2
  call: "0xbdfa7b7893081b35fb54027489e2bc7a38275129"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf0bb20865277abd641a307ece5ee04e79073416c"]
  is: 424796345111774091516997
  says: "0xf0bb2086 holds 424,796 aEthweETH, part of it pledged for a debt"
  for: [notes]
- id: held-3
  call: "0xc21b08c16458202593d4d9b26b9984ee67b38bbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x08c6f91e2b681faf5e17227f2a44c307b3c1364c"]
  is: 14387285390527920564538430
  says: "0x08c6f91e holds 14,387,285 shares of a PYUSD vault"
  for: [notes]
- id: held-4
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5f46d540b6ed704c3c8789105f30e075aa900726"]
  is: 26496489016
  says: "0x5f46d540 holds 265 aEthWBTC"
  for: [notes]
- id: taken-over
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  data: "0x6a7612020000000000000000000000005a43192989d946488e74b2c24b019efa4e761d130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064c6b0263e000000000000000000000000144adb2e7db81349a20a9a3241aa07161da6bd0af6e715d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049f7cebe42d48df2eff2ee084806d075e1d616976ba801ce8fc8fc09cc390ef0d12e0578aff9f238d2e7106d738ee979bb58ea64a905c7bd1401ae77bbdb5d1ae1cfe06107d02ddf5af1d4a4feef8725cdcfa84a5260862a67400cb6d240acdc5283fc2e803ed9993145963d73e06740e83be4b6333e0cc058891e09c2bf4cac13c1b467de0e44e2579b21fa8d52b3294542f33dfbdf0bacc938aa274ef9ea0c253c22f3b2479c4e8e88ec06774341d3c33a3703518b066d7dd867d3671d91d7aa1d01c5671d743e1f34f24b5d043d8c10447c664cf228cb6d06cb90d6ba2085ffa49f4231ebbd3b57b011d14a931103ea3d3314c4637d46756d6244735eb266bbbf49e1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcea8039076e35a825854c5c2f85659430b06ec96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, it lets anyone move a vault's tokens"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  data: "0x6a7612020000000000000000000000005a43192989d946488e74b2c24b019efa4e761d130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064c6b0263e000000000000000000000000144adb2e7db81349a20a9a3241aa07161da6bd0af6e715d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049f7cebe42d48df2eff2ee084806d075e1d616976ba801ce8fc8fc09cc390ef0d12e0578aff9f238d2e7106d738ee979bb58ea64a905c7bd1401ae77bbdb5d1ae1cfe06107d02ddf5af1d4a4feef8725cdcfa84a5260862a67400cb6d240acdc5283fc2e803ed9993145963d73e06740e83be4b6333e0cc058891e09c2bf4cac13c1b467de0e44e2579b21fa8d52b3294542f33dfbdf0bacc938aa274ef9ea0c253c22f3b2479c4e8e88ec06774341d3c33a3703518b066d7dd867d3671d91d7aa1d01c5671d743e1f34f24b5d043d8c10447c664cf228cb6d06cb90d6ba2085ffa49f4231ebbd3b57b011d14a931103ea3d3314c4637d46756d6244735eb266bbbf49e1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  data: "0x6a7612020000000000000000000000005a43192989d946488e74b2c24b019efa4e761d130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000064c6b0263e000000000000000000000000144adb2e7db81349a20a9a3241aa07161da6bd0af6e715d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001049f7cebe42d48df2eff2ee084806d075e1d616976ba801ce8fc8fc09cc390ef0d12e0578aff9f238d2e7106d738ee979bb58ea64a905c7bd1401ae77bbdb5d1ae1cfe06107d02ddf5af1d4a4feef8725cdcfa84a5260862a67400cb6d240acdc5283fc2e803ed9993145963d73e06740e83be4b6333e0cc058891e09c2bf4cac13c1b467de0e44e2579b21fa8d52b3294542f33dfbdf0bacc938aa274ef9ea0c253c22f3b2479c4e8e88ec06774341d3c33a3703518b066d7dd867d3671d91d7aa1d01c5671d743e1f34f24b5d043d8c10447c664cf228cb6d06cb90d6ba2085ffa49f4231ebbd3b57b011d14a931103ea3d3314c4637d46756d6244735eb266bbbf49e1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcea8039076e35a825854c5c2f85659430b06ec96":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-boring-etherfi-timelock.txt"
  says: "the run on a fork: four test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/BoringOwners.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095a2115018b84cfe0630c16cca277e1569a84bef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xcea8039076e35a825854c5c2f85659430b06ec96"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095a2115018b84cfe0630c16cca277e1569a84bef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: users-in
  logs: "0xf0bb20865277abd641a307ece5ee04e79073416c"
  topic: "0xea00f88768a86184a6e515238a549c171769fe7460a011d6fd0bcd48ca078ea4"
  from: 26718501
  to: 26738500
  count: 9
  says: "in the three days before the block there were 9 deposits into the vault 0xf0bb2086"
  for: [whose, notes]
- id: users-out
  logs: "0xf0bb20865277abd641a307ece5ee04e79073416c"
  topic: "0xe0c82280a1164680e0cf43be7db4c4c9f985423623ad7a544fb76c772bdc6043"
  from: 26718501
  to: 26738500
  count: 13
  says: "in the three days before the block there were 13 withdrawals from the vault 0xf0bb2086"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-6 Safe, six plain live keys, no module/guard; it owns the role lists and the 24h timelock (orders, runs, cancels); hand-over refused with real owners and one key short; swap-run works. MEDIUM."
  claims: "faefa398ed280473de9ab1f8bcaf6e57a04d077f1ac0f621e676f97a0aab2b55"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff vs main is two logs checks and one 'whose' line; 9 Enter and 13 Exit events at Liquid ETH are real; line matches; selector backed by sel checks on d9db270c; MEDIUM holds."
  claims: "a364f6d55a86e3e852e99934f0a3152411f751d59b24be1d5ff0d06a3b69cf92"
related: []
---

## What happens

This Safe decides who may move the money in ether.fi's Liquid vaults. It obeys four of its six ECDSA keys. A quantum attacker who derives them sends the vaults' tokens to itself: $21.2 million at once, the rest after a 24-hour wait. No other account can cancel.

## Evidence

- [This Safe](https://etherscan.io/address/0xcea8039076e35a825854c5c2f85659430b06ec96#readProxyContract) needs four of its six owners, all ECDSA keys.
- The Safe owns [the role list](https://etherscan.io/address/0x5a43192989d946488e74b2c24b019efa4e761d13) of the vault subVaultLiquidETH, and [the timelock](https://etherscan.io/address/0xd829f278016b90fec735f9a12bf8b75e06102c89#readContract) that owns the lists of the others.
- In [runs on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dadbb052c327e3fd33870e5dd0a1e9002201675e/vault-owners/run-boring-etherfi-timelock.txt), four test keys take tokens worth $104.1 million, besides ETHFI and mGLO without a price.

## Reviewer notes

### Mechanism

A vault sends any call its role list allows. The forged owners open the vault's manage function to everyone: directly for four vaults, through the timelock for five. Then any account orders the vaults to transfer their tokens.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- Whose money: the vaults' depositors'. They pay tokens in for shares and hand shares in for tokens.
- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xcea8039076e35a825854c5c2f85659430b06ec96: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.05 ETH + 0 priced tokens = $77
- `value.usd` is what the runs took in tokens with a price on chain: $21.2 million at once (run-boring-etherfi-subeth.txt, run-boring-etherfi-subusd.txt), $38.5 million from Liquid ETH, $29.9 million from Liquid USD, $14.5 million from Liquid BTC. ETH at $1,533 and BTC at $47,919 by Chainlink, vault shares at their own rate.
- Not counted: 101 million ETHFI, 19.7 million mGLO, and Liquid ETH's shares of its sub-vault.
- Pledged deposits move only as far as the debt against them allows; the run took what passed.
- Nobody can cancel but this Safe: an index of the timelock's role events up to the block shows no other proposer, executor or canceller.
- Nobody reacts in the runs. Depositors who leave during the day take part of the same money first.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. The owners' keys have sent transactions of their own.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
