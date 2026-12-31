---
id: gnosissafe-d5bc4bc0-admin-owner-keys
format: 2
title: "Five forged keys can mint FBTC without limit after three days"
status: candidate
severity: MEDIUM
justification: "Five forged keys mint unlimited FBTC after three days; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 20525109
  whose: mixed
  basis: market-cap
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
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "five owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  fn: "getOwners()(address[])"
  is: ["0x76dffd8677a2b008557178e28baed443414ed77e", "0x3b271f19385e35111f7e375e20b148c8aa777076", "0xe1e6e2166e045f5ff02c9ebfb9b3ca98cee96063", "0xd816c1552ee62ba3abb1306879941f239fa6cf83", "0xe192bebd1784f5f0d67979d2a4af903a4378ad00", "0xfddbeb376c4aad1db4ebd66f3b797b7ed776d001", "0xbe73dea9c8dcddb6b03f7e5797b85982065fe34e", "0x4e59e778a0fb77fbb305637435c62faed9aed40f"]
  says: "the eight owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x76dffd8677a2b008557178e28baed443414ed77e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x3b271f19385e35111f7e375e20b148c8aa777076"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xe1e6e2166e045f5ff02c9ebfb9b3ca98cee96063"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xd816c1552ee62ba3abb1306879941f239fa6cf83"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xe192bebd1784f5f0d67979d2a4af903a4378ad00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xfddbeb376c4aad1db4ebd66f3b797b7ed776d001"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0xbe73dea9c8dcddb6b03f7e5797b85982065fe34e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8
  code: "0x4e59e778a0fb77fbb305637435c62faed9aed40f"
  is: contract
  says: "this owner is a contract, itself a Safe; the attack does not need it"
  for: [what, evidence-1]
- id: owner-4-live
  nonce: "0xd816c1552ee62ba3abb1306879941f239fa6cf83"
  min: 17
  says: "this key has sent 17 transactions, so it is live"
  for: [action, notes]
- id: owner-7-live
  nonce: "0xbe73dea9c8dcddb6b03f7e5797b85982065fe34e"
  min: 194
  says: "this key has sent 194 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  fn: "nonce()(uint256)"
  is: 21
  says: "the Safe has run 21 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x09e4c43ed89e5972df026d94fda3a7680637c59a"], "0x0000000000000000000000000000000000000001"]
  says: "the modules enabled on the Safe"
  for: [notes]
- id: guard
  storage: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x000000000000000000000000612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  says: "the guard that checks each transaction of the Safe"
  for: [notes]
- id: controls
  call: "0xc96de26018a54d51c097160568752c4e3bd6c364"
  fn: "owner()(address)"
  is: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  says: "this Safe owns FBTC"
  for: [what, evidence-2, justification]
- id: supply
  call: "0xc96de26018a54d51c097160568752c4e3bd6c364"
  fn: "totalSupply()(uint256)"
  is: 42833245647
  says: "428.33 FBTC are outstanding"
  for: [what, whose, notes]
- id: order
  call: "0xc96de26018a54d51c097160568752c4e3bd6c364"
  data: "0x8dd14802000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  is: "0x"
  says: "the Safe can name any account the bridge"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0xc96de26018a54d51c097160568752c4e3bd6c364"
  data: "0x8dd14802000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: mint
  source: "0xc96de26018a54d51c097160568752c4e3bd6c364"
  file: "contracts/base/FToken.sol"
  line: 49
  has: "function mint(address to, uint256 amount) external onlyBridge {"
  says: "the bridge mints any amount to anyone"
  for: [what, evidence-2, notes]
- id: schedule
  call: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  data: "0x9d860bca000000000000000000000000c96de26018a54d51c097160568752c4e3bd6c36400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000248dd14802000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000"
  from: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  is: "0x"
  says: "the Safe can schedule that order in its guard"
  for: [what, evidence-2, notes]
- id: schedule-stranger
  call: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  data: "0x9d860bca000000000000000000000000c96de26018a54d51c097160568752c4e3bd6c36400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000248dd14802000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: wait
  call: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  fn: "getMinDelay()(uint256)"
  is: 259200
  says: "a scheduled order waits 259,200 seconds, three days"
  for: [what, evidence-2, justification, notes]
- id: guard-ready
  source: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  file: "src/TimelockSafeGuard.sol"
  line: 485
  has: "isOperationReady(id),"
  says: "the guard refuses an order whose wait isn't over"
  for: [what, evidence-2, notes]
- id: executor
  call: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  data: "0x2f2ff15dd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  is: "0x"
  says: "the Safe can let any account send the orders"
  for: [what, evidence-2, notes]
- id: executor-stranger
  call: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  data: "0x2f2ff15dd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: guard-open
  source: "0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21"
  file: "src/TimelockSafeGuard.sol"
  line: 415
  has: "method == this.scheduleSimple.selector"
  says: "scheduling itself passes the guard at once"
  for: [notes]
- id: taken-over
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  data: "0x6a761202000000000000000000000000612c5267ac7c728092d564eb9d91e9ca4fdb3b2100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000e49d860bca000000000000000000000000c96de26018a54d51c097160568752c4e3bd6c36400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000248dd14802000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014583f8bb814cd6de00e85c49106d4c54e6ceb1a4faff4434c0e1033bb878c131730f38f6d6e41455c7794dd4b26123b6bff8768164d3c9334a3ba063e0c650a3c61b673e14a283b8d74721a5f19b44a5090e25c96613623605b7c646b408a2d719ba4ad65ff5930a10c3d9abad07f705d8147debfe1e4e90d41c2f909358a13890101be9b5bdd3d81346223b453137034aa840a488845c0bf2b9d9935c282275ac85733d62ce0ad4d6382935a653ddfb4d56de4052818808419b2112de616c6fd38eb41ca3a330fd6414c4989a6b984cf6bf85f062df58d2cf9971ab66135b5c60fdf1186043be22132f7594f3d4fb792f17e85c45dbcb20635f4b31d17dee186f9abd2d1c4edf75d85e6d6edac3b60430f2b79ba3aa1223e4924bb753db5c4e5f2993f17d228fb59964a49c792eb0446b4ad71e228aacbff73cceb6d15dbdb42a7da04d761c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x05eca8292988efdef65ce1a692d7ccd6f76ebfacbf14ad9d62abe1d8c49a4bae": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with five test keys as owners, the Safe schedules the order in its guard"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  data: "0x6a761202000000000000000000000000612c5267ac7c728092d564eb9d91e9ca4fdb3b2100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000e49d860bca000000000000000000000000c96de26018a54d51c097160568752c4e3bd6c36400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000248dd14802000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014583f8bb814cd6de00e85c49106d4c54e6ceb1a4faff4434c0e1033bb878c131730f38f6d6e41455c7794dd4b26123b6bff8768164d3c9334a3ba063e0c650a3c61b673e14a283b8d74721a5f19b44a5090e25c96613623605b7c646b408a2d719ba4ad65ff5930a10c3d9abad07f705d8147debfe1e4e90d41c2f909358a13890101be9b5bdd3d81346223b453137034aa840a488845c0bf2b9d9935c282275ac85733d62ce0ad4d6382935a653ddfb4d56de4052818808419b2112de616c6fd38eb41ca3a330fd6414c4989a6b984cf6bf85f062df58d2cf9971ab66135b5c60fdf1186043be22132f7594f3d4fb792f17e85c45dbcb20635f4b31d17dee186f9abd2d1c4edf75d85e6d6edac3b60430f2b79ba3aa1223e4924bb753db5c4e5f2993f17d228fb59964a49c792eb0446b4ad71e228aacbff73cceb6d15dbdb42a7da04d761c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  data: "0x6a761202000000000000000000000000612c5267ac7c728092d564eb9d91e9ca4fdb3b2100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000e49d860bca000000000000000000000000c96de26018a54d51c097160568752c4e3bd6c36400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000248dd14802000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014583f8bb814cd6de00e85c49106d4c54e6ceb1a4faff4434c0e1033bb878c131730f38f6d6e41455c7794dd4b26123b6bff8768164d3c9334a3ba063e0c650a3c61b673e14a283b8d74721a5f19b44a5090e25c96613623605b7c646b408a2d719ba4ad65ff5930a10c3d9abad07f705d8147debfe1e4e90d41c2f909358a13890101be9b5bdd3d81346223b453137034aa840a488845c0bf2b9d9935c282275ac85733d62ce0ad4d6382935a653ddfb4d56de4052818808419b2112de616c6fd38eb41ca3a330fd6414c4989a6b984cf6bf85f062df58d2cf9971ab66135b5c60fdf1186043be22132f7594f3d4fb792f17e85c45dbcb20635f4b31d17dee186f9abd2d1c4edf75d85e6d6edac3b60430f2b79ba3aa1223e4924bb753db5c4e5f2993f17d228fb59964a49c792eb0446b4ad71e228aacbff73cceb6d15dbdb42a7da04d761c000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-fbtc.txt"
  says: "the run on a fork: five test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/Fbtc.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000076dffd8677a2b008557178e28baed443414ed77e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000076dffd8677a2b008557178e28baed443414ed77e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
reviews: []
related: [fbtc-c96de260-minter-key]
---

## What happens

This Safe decides who may mint FBTC, of which 428 are outstanding. It obeys five of its eight owners, seven of them ECDSA keys. A quantum attacker who derives five orders itself made the token's bridge, waits the three days its guard asks for, and mints as much as it likes.

## Evidence

- [This Safe](https://etherscan.io/address/0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9#readProxyContract) needs five of its eight owners, seven of them ECDSA keys.
- It owns [FBTC](https://etherscan.io/address/0xc96de26018a54d51c097160568752c4e3bd6c364#code) and can name any account its bridge, which mints without a cap. [Its guard](https://etherscan.io/address/0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21#code) lets that order run three days after it is scheduled.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-fbtc.txt), five test keys double the supply after three days; a second earlier, or with four keys, it's refused.

## Reviewer notes

### Mechanism

setBridge is open to the token's owner, and the bridge calls mint for any amount. The Safe's guard lets only a few orders through at once: scheduling, cancelling, and naming or removing the accounts that may send. Anything else has to be scheduled and waits three days. The forged owners schedule setBridge, name their own account a sender, and run the order when the wait is over.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is all FBTC outstanding at the BTC price of Chainlink's feed at the block: an upper bound, not funds held and not what the forged tokens would sell for.
- The three days are the defence: the Safe's owners and the accounts with the canceller role can cancel a scheduled order. The attacker's keys can schedule it again.
- One owner is a 6-of-14 Safe. The attack doesn't need it; its owners have to change their keys too.
- A module is enabled, FBTC's governor. It lets listed accounts pause, lock users and change fees, not name a bridge or a minter. The swap of an owner has to be scheduled and waits three days too.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).
