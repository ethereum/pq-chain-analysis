---
id: gnosissafe-9b3c97db-owner-ecdsa-keys
format: 2
title: "Two forged owner keys, or one through a module, can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys, or one by a module, move all it holds; its owners can remove both ways in."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3790603
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the module first; then swap each owner for a post-quantum signer contract."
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
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  fn: "getOwners()(address[])"
  is: ["0x834bca62a7e3427a422d05311294ee1ae40654f1", "0x0148f15bea953f13dc74ffe2725570b72f47da90", "0x37ada3ec4d16ac8f55c1f8022a9b19e3378cec7f", "0x15a43f791163f3f9dec3cba2e74262b63459ad3a"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x834bca62a7e3427a422d05311294ee1ae40654f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0148f15bea953f13dc74ffe2725570b72f47da90"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x37ada3ec4d16ac8f55c1f8022a9b19e3378cec7f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x15a43f791163f3f9dec3cba2e74262b63459ad3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, DaaModule"
  for: [what, action, notes]
- id: module-rule
  source: "0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"
  file: DaaModule.sol
  line: 48
  has: "transfer(_safe, token, _whitelisted, amount);"
  says: "the module sends any amount of any token to one fixed account"
  for: [what, action, notes]
- id: module-who
  source: "0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"
  file: DaaModule.sol
  line: 66
  has: "if (_owners[i]==sender) { isOwner = true;}"
  says: "any one owner may order it"
  for: [what, action, notes]
- id: module-receiver
  call: "0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"
  fn: "_whitelisted()(address)"
  is: "0x0148f15bea953f13dc74ffe2725570b72f47da90"
  says: "that account is one of the owners"
  for: [what, action, justification, notes]
- id: module-run
  call: "0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"
  data: "0x72e34c9d000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000861e437ecc5724c385"
  from: "0x0148f15bea953f13dc74ffe2725570b72f47da90"
  is: "0x"
  says: "that owner alone sends all of the stETH to itself"
  for: [what, action, justification, notes]
- id: receiver-unused
  nonce: "0x0148f15bea953f13dc74ffe2725570b72f47da90"
  is: 0
  says: "that owner's account has sent no transaction"
  for: [what, notes]
- id: module-other
  call: "0x361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"
  data: "0x72e34c9d000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000861e437ecc5724c385"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "an account that is no owner cannot"
  for: [notes]
- id: module-off
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000361cd7c3c7b257b3adbff10d47b28fe0ee5ab947"
  from: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"]
  is: 2474044431937757823877
  says: "the Safe holds 2,474 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000861e437ecc5724c385000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d320cf21b214d25510fcd6bd92cced70c8a38d1ecdfcce3487efca49b78e519a6696c685593eeb528c0fc45bc0431663a6e67bce91cf4ef56f06b0dee0e6abd41c6c63a68161f8ce22180869814f7d1463544045970402968b789d03c24e01ac6a5596f97a75941ce4df8cba961504ab741d5394568e4355941051948122e309aa1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000861e437ecc5724c385000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d320cf21b214d25510fcd6bd92cced70c8a38d1ecdfcce3487efca49b78e519a6696c685593eeb528c0fc45bc0431663a6e67bce91cf4ef56f06b0dee0e6abd41c6c63a68161f8ce22180869814f7d1463544045970402968b789d03c24e01ac6a5596f97a75941ce4df8cba961504ab741d5394568e4355941051948122e309aa1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000861e437ecc5724c385000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082d320cf21b214d25510fcd6bd92cced70c8a38d1ecdfcce3487efca49b78e519a6696c685593eeb528c0fc45bc0431663a6e67bce91cf4ef56f06b0dee0e6abd41c6c63a68161f8ce22180869814f7d1463544045970402968b789d03c24e01ac6a5596f97a75941ce4df8cba961504ab741d5394568e4355941051948122e309aa1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000834bca62a7e3427a422d05311294ee1ae40654f1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000834bca62a7e3427a422d05311294ee1ae40654f1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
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

This Safe obeys two of its four owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,474 stETH. Through a module, the key of the owner 0x0148f15b is enough alone: it sends everything to itself. That account has sent no transaction yet.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x9b3c97db5538dd62c4e3f8f41f1277505fbb9e76: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $3,790,603
- DaaModule is the shorter way in. Any one owner can have it send any token to 0x0148f15b, which is itself an owner, so its one key orders the payment and receives it. It has sent no transaction and signed none of the Safe's 12, so its public key may not be on this chain yet; an attacker needs that first. The owners 0x15a43f79 and 0x37ada3ec have both signed here, and two are enough. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: stETH $3.79M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x7c195d98 ($787k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
