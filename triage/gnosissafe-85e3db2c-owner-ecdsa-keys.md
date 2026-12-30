---
id: gnosissafe-85e3db2c-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85e3db2cd8966bc061eb86655725f536514e1bfd#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 141
  whose: operator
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
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  fn: "getOwners()(address[])"
  is: ["0xdaefb7bfe825e9b06a0547685a24458b8ba06365", "0x95adcb8b9d8f75236d2c1c27757d9bfbccf0e960"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdaefb7bfe825e9b06a0547685a24458b8ba06365"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x95adcb8b9d8f75236d2c1c27757d9bfbccf0e960"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  fn: "nonce()(uint256)"
  is: 136
  says: "the Safe has run 136 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x85e3db2cd8966bc061eb86655725f536514e1bfd"]
  is: 612592696721396756913
  says: "the Safe holds 613 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000109ab73a01a6ba38d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082be6e24e128897f73b2da649a4f0521b872c03fc1b36c9c3ceefa2cd7a684da3b18eb79b78d3e42aa33ddd9c272b4668287b2700c85a0f06d189fd8e883a16fbb1b1ce4e60e3ea61652aa9e5cc03ad9bf7d35f38212755dc73d4031143ef420337622adf12b66d69b2b5727f0e6d0b4fe58b2285c8350d99cf330311a631643772c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x85e3db2cd8966bc061eb86655725f536514e1bfd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 306 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000109ab73a01a6ba38d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082be6e24e128897f73b2da649a4f0521b872c03fc1b36c9c3ceefa2cd7a684da3b18eb79b78d3e42aa33ddd9c272b4668287b2700c85a0f06d189fd8e883a16fbb1b1ce4e60e3ea61652aa9e5cc03ad9bf7d35f38212755dc73d4031143ef420337622adf12b66d69b2b5727f0e6d0b4fe58b2285c8350d99cf330311a631643772c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000109ab73a01a6ba38d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082be6e24e128897f73b2da649a4f0521b872c03fc1b36c9c3ceefa2cd7a684da3b18eb79b78d3e42aa33ddd9c272b4668287b2700c85a0f06d189fd8e883a16fbb1b1ce4e60e3ea61652aa9e5cc03ad9bf7d35f38212755dc73d4031143ef420337622adf12b66d69b2b5727f0e6d0b4fe58b2285c8350d99cf330311a631643772c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x85e3db2cd8966bc061eb86655725f536514e1bfd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000daefb7bfe825e9b06a0547685a24458b8ba06365000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000daefb7bfe825e9b06a0547685a24458b8ba06365000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x85e3db2cd8966bc061eb86655725f536514e1bfd"]
  is: [120793611861245, 51878483574192, 45614040559018, 8379, 8071, 1951112634074470805]
  says: "Aave counts $1.2M of this Safe's deposits and $0.5M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000095adcb8b9d8f75236d2c1c27757d9bfbccf0e960", "0x00000000000000000000000085e3db2cd8966bc061eb86655725f536514e1bfd"]
  from: 20207726
  to: 20207726
  min: 1
  has: "000000000000000000000000000000000000000000000000000000001d7b406c"
  says: "owner 0x95adcb8b paid 4.95 WBTC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000daefb7bfe825e9b06a0547685a24458b8ba06365"]
  from: 22389695
  to: 22389695
  min: 1
  has: "0000000000000000000000000000000000000000000000069d17119dc5a80000"
  says: "owner 0xdaefb7bf paid 122 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000095adcb8b9d8f75236d2c1c27757d9bfbccf0e960"]
  from: 20513847
  to: 20513847
  min: 1
  has: "0000000000000000000000000000000000000000000000057844cf68acea0000"
  says: "owner 0x95adcb8b paid 101 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x00000000000000000000000095adcb8b9d8f75236d2c1c27757d9bfbccf0e960"]
  from: 20443153
  to: 20443153
  min: 1
  has: "000000000000000000000000000000000000000000000003cb71f51fc5580000"
  says: "owner 0x95adcb8b paid 70.00 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x85e3db2cd8966bc061eb86655725f536514e1bfd"
  topic: "0x3d0ce9bfc3ed7d6862dbb28b2dea94561fe714a1b4d019aa8af39730d1ad7c3d"
  topics: ["0x000000000000000000000000daefb7bfe825e9b06a0547685a24458b8ba06365"]
  from: 21943699
  to: 21943699
  min: 1
  has: "000000000000000000000000000000000000000000000003cb71f51fc5580000"
  says: "owner 0xdaefb7bf paid 70.00 ETH into the Safe (its SafeReceived event)"
  for: [whose, notes]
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

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take what it holds, above all 613 aEthWETH, less the $0.5M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x85e3db2cd8966bc061eb86655725f536514e1bfd#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 306 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x85e3db2cd8966bc061eb86655725f536514e1bfd) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x85e3db2cd8966bc061eb86655725f536514e1bfd: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.09 ETH + 2 priced tokens = $141
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $1,207,936 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $1.2M of deposits against $0.5M of debt, so $0.7M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x95adcb8b paid in 4.95 WBTC and 171 ETH and owner 0xdaefb7bf paid in 192 ETH (checks paid-by-owner). At the block's prices that is worth about $793k, more than the $689k the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
