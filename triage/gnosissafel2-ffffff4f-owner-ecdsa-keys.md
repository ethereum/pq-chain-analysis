---
id: gnosissafel2-ffffff4f-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can mint frxUSD without limit and take its reserves"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys do all the Safe may do, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  name: "GnosisSafeL2"
  project: frax
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffffff4f3bac444b2c0ecf2a1840d018be783937#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8936741
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "getOwners()(address[])"
  is: ["0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2", "0xdf41722d7b1355db08d4e7d0528fe9c82377bb37", "0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcbc616d595d38483e6adc45c7e426f44bf230928"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xdf41722d7b1355db08d4e7d0528fe9c82377bb37"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xc6ef452b0de9e95ccb153c2a5a7a90154aab3419"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xffffff4f3bac444b2c0ecf2a1840d018be783937"]
  is: 0
  says: "the Safe holds 0.00 ETH"
  for: [notes]
- id: taken
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104312c9604a84210603451b933d0023cc8919495e17da4878b5e92096ae26211826a9cd84ae885f98dde1404c6c8b6628716ecd82549ba996b7441d57a782b5c6c1b0b264fe5c9bef52b5779421ff1258ff16ba8b30009dd40c501182b4ffae561d206b8606086cd7f969b73270e0be5a314e12570781ac859036fbd1c51c2e625d81b9ebdb9c3aa1b228c94344eb2d9e4be8cbef81b8025033ffe327a8e581d26fc4f66b8057a5eb464a24fb678a8b843eac3a929bea3df169a0a5bdb573cf2a0c9ac1b95b4375aadbb337bcce4c8eea59ef48b595b7820ea16798ea2537df5d21de1585779d9c8e7f6a7efb8b0eb630615b96a957309f673c3c043058fcc2d40216e461b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xffffff4f3bac444b2c0ecf2a1840d018be783937":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [notes]
- id: refused
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104312c9604a84210603451b933d0023cc8919495e17da4878b5e92096ae26211826a9cd84ae885f98dde1404c6c8b6628716ecd82549ba996b7441d57a782b5c6c1b0b264fe5c9bef52b5779421ff1258ff16ba8b30009dd40c501182b4ffae561d206b8606086cd7f969b73270e0be5a314e12570781ac859036fbd1c51c2e625d81b9ebdb9c3aa1b228c94344eb2d9e4be8cbef81b8025033ffe327a8e581d26fc4f66b8057a5eb464a24fb678a8b843eac3a929bea3df169a0a5bdb573cf2a0c9ac1b95b4375aadbb337bcce4c8eea59ef48b595b7820ea16798ea2537df5d21de1585779d9c8e7f6a7efb8b0eb630615b96a957309f673c3c043058fcc2d40216e461b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104312c9604a84210603451b933d0023cc8919495e17da4878b5e92096ae26211826a9cd84ae885f98dde1404c6c8b6628716ecd82549ba996b7441d57a782b5c6c1b0b264fe5c9bef52b5779421ff1258ff16ba8b30009dd40c501182b4ffae561d206b8606086cd7f969b73270e0be5a314e12570781ac859036fbd1c51c2e625d81b9ebdb9c3aa1b228c94344eb2d9e4be8cbef81b8025033ffe327a8e581d26fc4f66b8057a5eb464a24fb678a8b843eac3a929bea3df169a0a5bdb573cf2a0c9ac1b95b4375aadbb337bcce4c8eea59ef48b595b7820ea16798ea2537df5d21de1585779d9c8e7f6a7efb8b0eb630615b96a957309f673c3c043058fcc2d40216e461b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xffffff4f3bac444b2c0ecf2a1840d018be783937":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: frxusd-owner
  call: "0xcacd6fd266af91b8aed52accc382b4e165586e29"
  fn: "owner()(address)"
  is: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  says: "the Safe owns frxUSD"
  for: [what, evidence-2, project, justification, notes]
- id: frxusd-name
  call: "0xcacd6fd266af91b8aed52accc382b4e165586e29"
  fn: "name()(string)"
  is: "Frax USD"
  says: "the token is Frax's dollar"
  for: [what, project]
- id: frxusd-timelock
  call: "0xcacd6fd266af91b8aed52accc382b4e165586e29"
  fn: "timelock()(address)"
  is: "0xb898ad2976b4d8f2e21521c9db16b7497825e503"
  says: "only this timelock may add a minter of frxUSD"
  for: [what, notes]
- id: timelock-admin
  call: "0xb898ad2976b4d8f2e21521c9db16b7497825e503"
  fn: "admin()(address)"
  is: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  says: "the Safe is its only admin"
  for: [what, evidence-2, notes]
- id: timelock-delay
  call: "0xb898ad2976b4d8f2e21521c9db16b7497825e503"
  fn: "delay()(uint256)"
  is: 86400
  says: "it waits one day"
  for: [what, evidence-2, notes]
- id: ustb-owner
  call: "0x5fbaa3a3b489199338fbd85f7e3d444dc0504f33"
  fn: "owner()(address)"
  is: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  says: "the Safe owns the reserve contract for USTB"
  for: [what, evidence-2, notes]
- id: buidl-owner
  call: "0xe827abf9f462ac4f147753d86bc5f91e186e4e9c"
  fn: "owner()(address)"
  is: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  says: "the Safe owns the reserve contract for BUIDL"
  for: [what, evidence-2, notes]
- id: wtgxx-owner
  call: "0x860cc723935fc9a15ff8b1a94237a711dfef7857"
  fn: "owner()(address)"
  is: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  says: "the Safe owns the reserve contract for WTGXX"
  for: [what, evidence-2, notes]
- id: ustb-holds
  call: "0x43415eb6ff9db7e26a15b704e7a3edce97d31c4e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5fbaa3a3b489199338fbd85f7e3d444dc0504f33"]
  is: 788482400426
  says: "that contract holds 788,482 USTB"
  for: [what, notes]
- id: buidl-holds
  call: "0x7712c34205737192402172409a8f7ccef8aa2aec"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe827abf9f462ac4f147753d86bc5f91e186e4e9c"]
  is: 15968120790000
  says: "that contract holds 15,968,121 BUIDL"
  for: [notes]
- id: wtgxx-holds
  call: "0x1fecf3d9d4fee7f2c02917a66028a48c6706c179"
  fn: "balanceOf(address)(uint256)"
  args: ["0x860cc723935fc9a15ff8b1a94237a711dfef7857"]
  is: 11689405440732148347061151
  says: "that contract holds 11,689,405 WTGXX"
  for: [notes]
- id: ustb-admin
  storage: "0x5fbaa3a3b489199338fbd85f7e3d444dc0504f33"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000003046a74ff708774efbabba685b5b93fa1d134aeb"
  says: "this ProxyAdmin can replace the USTB reserve's code"
  for: [what, notes]
- id: ustb-admin-owner
  call: "0x3046a74ff708774efbabba685b5b93fa1d134aeb"
  fn: "owner()(address)"
  is: "0xb898ad2976b4d8f2e21521c9db16b7497825e503"
  says: "and the timelock owns it"
  for: [what, notes]
- id: burns
  call: "0xcacd6fd266af91b8aed52accc382b4e165586e29"
  data: "0x9dc29fac0000000000000000000000004b45d73b83686e69d08e61105fdb7f7b51f41bc10000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0xffffff4f3bac444b2c0ecf2a1840d018be783937"
  is: "0x"
  says: "the Safe can destroy a holder's frxUSD with no wait"
  for: [notes]
- id: burns-stranger
  call: "0xcacd6fd266af91b8aed52accc382b4e165586e29"
  data: "0x9dc29fac0000000000000000000000004b45d73b83686e69d08e61105fdb7f7b51f41bc10000000000000000000000000000000000000000000000000de0b6b3a7640000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: buidl-paused
  call: "0x57dd4e92712b0fbc8d3f3e3645eebcf2600acef0"
  fn: "paused()(bool)"
  is: true
  says: "the contract that pays for redeemed BUIDL is paused"
  for: [notes]
- id: buidl-empty
  call: "0x57dd4e92712b0fbc8d3f3e3645eebcf2600acef0"
  fn: "availableLiquidity()(uint256)"
  is: 0
  says: "and has no USDC to pay"
  for: [notes]
- id: frxusd-supply
  call: "0xcacd6fd266af91b8aed52accc382b4e165586e29"
  fn: "totalSupply()(uint256)"
  is: 80931829422952052701399271
  says: "there are 80.9M frxUSD"
  for: [notes]
- id: frax-safe
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getOwners()(address[])"
  is: ["0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "five of the seven owners are the owners of Safe 0xb1748c79"
  for: [what, notes]
- id: frax-safe-need
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "which needs three signatures"
  for: [what, notes]
- id: frax-owner
  call: "0x853d955acef822db058eb8505911ed77f175b99e"
  fn: "owner_address()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "and runs FRAX"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/run-frxusd.txt"
  says: "the run on a fork: what four keys mint and redeem, which reserves refuse, and who is refused"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/FraxUsd.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/README.md"
  says: "the reserves one by one, the prices, and what could not be run"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-b1748c79-owner-ecdsa-keys, gnosissafe-8306300f-owner-ecdsa-keys]
---

## What happens

This Safe runs Frax's dollar, frxUSD, and obeys four of its seven owners, all ECDSA keys. An attacker who derives four can, after a one-day wait, mint any amount of frxUSD and turn $8.9M of its reserves into USDC for himself. Any three of five of these keys also open the Safe that runs FRAX.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xffffff4f3bac444b2c0ecf2a1840d018be783937#readProxyContract) needs four of its seven owners, none with code. It owns [frxUSD](https://etherscan.io/address/0xcacd6fd266af91b8aed52accc382b4e165586e29#readProxyContract) and its reserve contracts, and runs their one-day timelock.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/2b683c0e784abc82b0f5aefd3bfe90881ebe6233/multisig-power/frax-tokens/run-frxusd.txt), four test keys in the owners' places mint 1 billion frxUSD and redeem the USTB reserve for 8,936,263 USDC. With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $8,936,741, the USDC the run pays out: 8,936,263 for the USTB reserve, which Superstate redeems at once, and 478 from the USDC reserve. The Safe itself holds next to nothing.
- Another reserve, 100,000 AUSD, can be redeemed too, with the same made-up frxUSD. The keys of 0xb1748c79 reach it as well, after two days. Our tool has no price for it.
- **BUIDL and WTGXX, $27.7M, were not reached.** Both tokens move only to accounts their issuer approves; they refused a stranger and refused this Safe. An attacker who replaces those reserve contracts' code could ask the issuer to redeem them. At the block the contract that pays for redeemed BUIDL was paused and had nothing to pay (buidl-paused, buidl-empty).
- The wait: the Safe is the timelock's only admin, so nobody else can cancel, and forged keys can replace its owners first.
- With no wait, the Safe can destroy any holder's frxUSD (burns). It can also freeze accounts and pause the token (read, not run).
- Ceiling: all frxUSD is 80.9M, $80.9M at DefiLlama's price for the block's time. That is what holders could lose, not what an attacker gets.
- Shared keys: the five owners of gnosissafe-b1748c79-owner-ecdsa-keys are among these seven. Three of the five open that Safe; any four of them open both.
- No module and no guard at the block, so no other key set acts for the Safe.

### Questions

- Whose money is it? The reserves back frxUSD, which anyone may hold. How much of it Frax's own accounts hold was not read. The rating does not depend on it.
- Would the issuers of BUIDL and WTGXX redeem for an attacker who controls the reserve contracts? They decide off the chain.

### History

- 2027-01-02: written from the run on frxUSD and its reserves (#7481).
