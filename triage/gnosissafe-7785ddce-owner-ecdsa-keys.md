---
id: gnosissafe-7785ddce-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 11666335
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
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "getOwners()(address[])"
  is: ["0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e", "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"]
  is: 7628951072720768687760
  says: "the Safe holds 7,629 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000019d90f6d4b974ab5e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082326370ea775963b411884d62783aa20d81f1ee35b6eb73627a85e17df0604df66af379f0aa78fff128ef02cfb2d6560282ac94bb2b0c239e7f69fa2e9e4298e31b7f4c2e527a411b2e594537f736f505204e9a267a53395f02026249ce0ca8fc1476078dcd52c560175aa62e5401ad4645b4705c48ab24b334fb8128c6e43bc1b81c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000019d90f6d4b974ab5e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082326370ea775963b411884d62783aa20d81f1ee35b6eb73627a85e17df0604df66af379f0aa78fff128ef02cfb2d6560282ac94bb2b0c239e7f69fa2e9e4298e31b7f4c2e527a411b2e594537f736f505204e9a267a53395f02026249ce0ca8fc1476078dcd52c560175aa62e5401ad4645b4705c48ab24b334fb8128c6e43bc1b81c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000019d90f6d4b974ab5e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082326370ea775963b411884d62783aa20d81f1ee35b6eb73627a85e17df0604df66af379f0aa78fff128ef02cfb2d6560282ac94bb2b0c239e7f69fa2e9e4298e31b7f4c2e527a411b2e594537f736f505204e9a267a53395f02026249ce0ca8fc1476078dcd52c560175aa62e5401ad4645b4705c48ab24b334fb8128c6e43bc1b81c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e46bb4f87278af83b16213ea3c3d2cd5e7d49b8e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e46bb4f87278af83b16213ea3c3d2cd5e7d49b8e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51"
  fn: "getOwners()(address[])"
  is: ["0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e", "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a", "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"]
  says: "Safe 0xfe80804d has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51"]
  is: 12074701907437
  says: "what 0xfe80804d holds in USDT, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 7,629 stETH. Two of the same keys also open one more Safe; the two hold about $25 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.01 ETH + 2 priced tokens = $11,666,335
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: stETH worth $11,666,289, ETH worth $15.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xfe80804d $13.6M. With this one's $11.7M, $25.3M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $10.7M, the largest 0xfe80804d with $10.7M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
