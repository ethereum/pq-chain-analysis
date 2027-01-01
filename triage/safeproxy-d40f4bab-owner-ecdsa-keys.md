---
id: safeproxy-d40f4bab-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd40f4bab07a1789c71157306bfa1aeed10f5e937#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7701300
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  fn: "getOwners()(address[])"
  is: ["0xdafb1220826d643567b79131b7f0f9441a6a2f45", "0xd19520e623adaa5ea394b4d21d3840b34d3e6f3e", "0xaa913001548604bbce41f5d244c88ace946cb0c1", "0x786ea1234770285143a25c16791222f42f402820", "0x00f4aa4898ba92210658b893b487049513752bbb"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdafb1220826d643567b79131b7f0f9441a6a2f45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd19520e623adaa5ea394b4d21d3840b34d3e6f3e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xaa913001548604bbce41f5d244c88ace946cb0c1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x786ea1234770285143a25c16791222f42f402820"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x00f4aa4898ba92210658b893b487049513752bbb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd40f4bab07a1789c71157306bfa1aeed10f5e937"]
  is: 5026465309537248408265
  says: "the Safe holds 5,026 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001107c380fab6792f2c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010432c222373afd9ab595ffc6f945da72bf5e73a40cc667533ac1b3165d7fe7d094281b1bacae421b2b39c9697d0924f5a1197ce4b9cc431b95d9135cdb726443ba1c213b919fee816c58d15cffcacd4e43e9b319ef9ac6d7c5b96be2f06b60b061d713455f81f2ad46f591b19359f3ecea511dd6bd54825f15922b23a0ed2c6b1f761b56f8bfee77887f1ef73b8e6ef4735f616ac0b6e752ab6b6ec72c9173119879606bc808116689881b7b386986bcf05a5b40bc3154f11263102218ae1e7e91338f1bd8b29534c538a2c2615364e4c58272dfeef3922716b45401a37c522f9d5c206f294a44c431c42ea90aaeea52ad75ce7a78bdb73c06beb199ef5ce95a312eff8f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd40f4bab07a1789c71157306bfa1aeed10f5e937":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001107c380fab6792f2c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010432c222373afd9ab595ffc6f945da72bf5e73a40cc667533ac1b3165d7fe7d094281b1bacae421b2b39c9697d0924f5a1197ce4b9cc431b95d9135cdb726443ba1c213b919fee816c58d15cffcacd4e43e9b319ef9ac6d7c5b96be2f06b60b061d713455f81f2ad46f591b19359f3ecea511dd6bd54825f15922b23a0ed2c6b1f761b56f8bfee77887f1ef73b8e6ef4735f616ac0b6e752ab6b6ec72c9173119879606bc808116689881b7b386986bcf05a5b40bc3154f11263102218ae1e7e91338f1bd8b29534c538a2c2615364e4c58272dfeef3922716b45401a37c522f9d5c206f294a44c431c42ea90aaeea52ad75ce7a78bdb73c06beb199ef5ce95a312eff8f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001107c380fab6792f2c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010432c222373afd9ab595ffc6f945da72bf5e73a40cc667533ac1b3165d7fe7d094281b1bacae421b2b39c9697d0924f5a1197ce4b9cc431b95d9135cdb726443ba1c213b919fee816c58d15cffcacd4e43e9b319ef9ac6d7c5b96be2f06b60b061d713455f81f2ad46f591b19359f3ecea511dd6bd54825f15922b23a0ed2c6b1f761b56f8bfee77887f1ef73b8e6ef4735f616ac0b6e752ab6b6ec72c9173119879606bc808116689881b7b386986bcf05a5b40bc3154f11263102218ae1e7e91338f1bd8b29534c538a2c2615364e4c58272dfeef3922716b45401a37c522f9d5c206f294a44c431c42ea90aaeea52ad75ce7a78bdb73c06beb199ef5ce95a312eff8f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd40f4bab07a1789c71157306bfa1aeed10f5e937":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dafb1220826d643567b79131b7f0f9441a6a2f45000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd40f4bab07a1789c71157306bfa1aeed10f5e937"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dafb1220826d643567b79131b7f0f9441a6a2f45000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62399901b084ac08a75fca6ae5a211261145f6b9/safe-cards/whose/group-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 5,026 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd40f4bab07a1789c71157306bfa1aeed10f5e937#readProxyContract) needs four of its five owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0xd40f4bab07a1789c71157306bfa1aeed10f5e937) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xd40f4bab07a1789c71157306bfa1aeed10f5e937: verified, name SafeProxy
- value at block 26,740,000: 0.01 ETH + 1 priced token = $7,701,300
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: stETH $7.70M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xc56c4768 ($6.2M), 0xfbd3e14b ($1.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
