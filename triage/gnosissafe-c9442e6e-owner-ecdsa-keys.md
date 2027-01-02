---
id: gnosissafe-c9442e6e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9442e6eecd5389d73322e965cd3fa488aaeee20#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8095002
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
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  fn: "getOwners()(address[])"
  is: ["0x2e7e21f7eac94d0ec5fd112b16c78373bb2e4f6b", "0x95c24cc97781deded057fb025cc6b858d282ab54", "0x96e665f7d7929a6e64c96c133b92f3d96d035650", "0xad5d26a471d7b27b3b4d555a9e545b7567b0c4b4"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2e7e21f7eac94d0ec5fd112b16c78373bb2e4f6b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x95c24cc97781deded057fb025cc6b858d282ab54"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x96e665f7d7929a6e64c96c133b92f3d96d035650"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xad5d26a471d7b27b3b4d555a9e545b7567b0c4b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  fn: "nonce()(uint256)"
  is: 286
  says: "the Safe has run 286 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x5c20b550819128074fd538edf79791733ccedd18"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9442e6eecd5389d73322e965cd3fa488aaeee20"]
  is: 3733202911902
  says: "the Safe holds 3,733,203 fUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  data: "0x6a7612020000000000000000000000005c20b550819128074fd538edf79791733ccedd180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000365343bc29e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c385979fb3c50d7666950cad2ecf5938f0b4332b581a6f9c0c9ad88b61e095971268c48b002fb013bbbb2fb694033759837d98ddaf92dd0f1c9e2fa392304d06e01b679c7d3d536f6500c9c764d55bf06654eb2a28f80b24b02a070691e1f5736d2e73c9974ed6b5f14b02136b99f585d9fd413e081b8c07b3cf3d1ea7ed2388ac851b5d9fccedc4baafa42090ccb30cc71347f9a34c10fa3ff088628b8e67b937069e24ca6519092828d8a28360a853eb926313eb740cea0f6132ad42d8e335ef71dc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc9442e6eecd5389d73322e965cd3fa488aaeee20":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the fUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  data: "0x6a7612020000000000000000000000005c20b550819128074fd538edf79791733ccedd180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000365343bc29e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c385979fb3c50d7666950cad2ecf5938f0b4332b581a6f9c0c9ad88b61e095971268c48b002fb013bbbb2fb694033759837d98ddaf92dd0f1c9e2fa392304d06e01b679c7d3d536f6500c9c764d55bf06654eb2a28f80b24b02a070691e1f5736d2e73c9974ed6b5f14b02136b99f585d9fd413e081b8c07b3cf3d1ea7ed2388ac851b5d9fccedc4baafa42090ccb30cc71347f9a34c10fa3ff088628b8e67b937069e24ca6519092828d8a28360a853eb926313eb740cea0f6132ad42d8e335ef71dc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  data: "0x6a7612020000000000000000000000005c20b550819128074fd538edf79791733ccedd180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000365343bc29e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c385979fb3c50d7666950cad2ecf5938f0b4332b581a6f9c0c9ad88b61e095971268c48b002fb013bbbb2fb694033759837d98ddaf92dd0f1c9e2fa392304d06e01b679c7d3d536f6500c9c764d55bf06654eb2a28f80b24b02a070691e1f5736d2e73c9974ed6b5f14b02136b99f585d9fd413e081b8c07b3cf3d1ea7ed2388ac851b5d9fccedc4baafa42090ccb30cc71347f9a34c10fa3ff088628b8e67b937069e24ca6519092828d8a28360a853eb926313eb740cea0f6132ad42d8e335ef71dc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc9442e6eecd5389d73322e965cd3fa488aaeee20":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002e7e21f7eac94d0ec5fd112b16c78373bb2e4f6b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002e7e21f7eac94d0ec5fd112b16c78373bb2e4f6b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x9fb7b4477576fe5b32be4c1843afb1e55f251b33"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9442e6eecd5389d73322e965cd3fa488aaeee20"]
  is: 2227491604250
  says: "the Safe holds 2,227,492 fUSDC"
  for: [what, notes]
- id: taken-2
  call: "0xc9442e6eecd5389d73322e965cd3fa488aaeee20"
  data: "0x6a7612020000000000000000000000009fb7b4477576fe5b32be4c1843afb1e55f251b330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000206a0d8871a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ce5f7441d99ad79e67b1d421f2d84c34d331b2c0a302dc2275678a80ff4f53366d2ee5c7b21128a48c82c619b474a736c299377c08eb91f57777a2479c63cdf91be650be92bbc314100c91aec3280fd3021907a8334454eeb0e9618f32a451fd1961a7d77b8693d0acef400c6faffd6046b45f456b452cfc3063aff906894576821b29f0cd9092ac81ccf20cb4146c9cdf82a039b97047d3688f30d5797a7aaab0454befd4586600975f819846437f4ffeebbb7fcc35a9ff09dcc80ea1cdbad9a2071c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc9442e6eecd5389d73322e965cd3fa488aaeee20":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,227,492 fUSDC to a stranger"
  for: [what, notes]
- id: holds-note-1
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9442e6eecd5389d73322e965cd3fa488aaeee20"]
  is: 160484048884715076134
  says: "the Safe holds 160 wstETH"
  for: [notes]
- id: holds-note-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9442e6eecd5389d73322e965cd3fa488aaeee20"]
  is: 300000000000
  says: "the Safe holds 300,000 USDT"
  for: [notes]
- id: holds-note-3
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9442e6eecd5389d73322e965cd3fa488aaeee20"]
  is: 81769627591927857026
  says: "the Safe holds 81.77 stETH"
  for: [notes]
- id: holds-note-4
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9442e6eecd5389d73322e965cd3fa488aaeee20"]
  is: 45059162647
  says: "the Safe holds 45,059 USDC"
  for: [notes]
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

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,733,203 fUSDT and 2,227,492 fUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc9442e6eecd5389d73322e965cd3fa488aaeee20#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [fUSDT](https://etherscan.io/address/0x5c20b550819128074fd538edf79791733ccedd18?a=0xc9442e6eecd5389d73322e965cd3fa488aaeee20) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xc9442e6eecd5389d73322e965cd3fa488aaeee20: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.92 ETH + 9 priced tokens = $8,095,002, of it $7,315,515 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,733,203 fUSDT ($4.6M), 2,227,492 fUSDC ($2.8M), 160 wstETH ($0.3M), 300,000 USDT ($0.3M), 81.77 stETH ($0.1M), 45,059 USDC ($45k). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
