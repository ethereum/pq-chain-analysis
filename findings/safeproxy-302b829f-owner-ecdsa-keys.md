---
id: safeproxy-302b829f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x302b829fd9cb8433b08f841737bed10839c277f8#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9
  whose: operator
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
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  fn: "getOwners()(address[])"
  is: ["0x501adb9c93c0d70a0090068617f7dc96aec96e08", "0xe8d8bb57edf69e4daf806ba60bf2658c81eb91db", "0x12950c240b198c2b8a0e02d88ddcac160079ef6a"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x501adb9c93c0d70a0090068617f7dc96aec96e08"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xe8d8bb57edf69e4daf806ba60bf2658c81eb91db"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x12950c240b198c2b8a0e02d88ddcac160079ef6a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  fn: "nonce()(uint256)"
  is: 8
  says: "the Safe has run 8 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x60b1e75ede859e496c281d308bc94b6965ac4847"
  fn: "balanceOf(address)(uint256)"
  args: ["0x302b829fd9cb8433b08f841737bed10839c277f8"]
  is: 10569199962024741040087280
  says: "the Safe holds 10,569,200 PT-apyUSD-11FEB2027"
  for: [what, evidence-3]
- id: taken
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  data: "0x6a76120200000000000000000000000060b1e75ede859e496c281d308bc94b6965ac48470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000008be1d7a5f1022e530e0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082caaa7fe045a7d868afed44f5c6f79da0cf440719a23889c481585b5deeacb8d64d25d3ffd9af247731551dadc6dd5985f784a0cc92a57099aeffadf8ff5f0e751be708325fcb5da7d1aaaaa4dcf78fbee11b6d9d95236aa77d5b91976dfca1326b694e59582b6d93cc67e2ffef4aaef9f216fd7c499bac32b0f70ad8224db14c6a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x302b829fd9cb8433b08f841737bed10839c277f8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the PT-apyUSD-11FEB2027 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  data: "0x6a76120200000000000000000000000060b1e75ede859e496c281d308bc94b6965ac48470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000008be1d7a5f1022e530e0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082caaa7fe045a7d868afed44f5c6f79da0cf440719a23889c481585b5deeacb8d64d25d3ffd9af247731551dadc6dd5985f784a0cc92a57099aeffadf8ff5f0e751be708325fcb5da7d1aaaaa4dcf78fbee11b6d9d95236aa77d5b91976dfca1326b694e59582b6d93cc67e2ffef4aaef9f216fd7c499bac32b0f70ad8224db14c6a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  data: "0x6a76120200000000000000000000000060b1e75ede859e496c281d308bc94b6965ac48470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000008be1d7a5f1022e530e0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082caaa7fe045a7d868afed44f5c6f79da0cf440719a23889c481585b5deeacb8d64d25d3ffd9af247731551dadc6dd5985f784a0cc92a57099aeffadf8ff5f0e751be708325fcb5da7d1aaaaa4dcf78fbee11b6d9d95236aa77d5b91976dfca1326b694e59582b6d93cc67e2ffef4aaef9f216fd7c499bac32b0f70ad8224db14c6a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x302b829fd9cb8433b08f841737bed10839c277f8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000501adb9c93c0d70a0090068617f7dc96aec96e08000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000501adb9c93c0d70a0090068617f7dc96aec96e08000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: lighter-tx
  tx: "0x0b2f4d30c603b3a186bf4c8d4981e519d6caf052ff82b309ff1923ce53172b80"
  to: "0x302b829fd9cb8433b08f841737bed10839c277f8"
  ok: true
  says: "the Safe's transaction of nonce 1 succeeded"
  for: [notes]
- id: lighter-request
  logs: "0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"
  topic: "0xefdd379e3e15772fcc7d2a67fa5bbb0790b932724153aded4648307094733b2f"
  from: 26360743
  to: 26360743
  has: "3e0000000bb5c70000000bb5c700"
  says: "in it the Safe asked Lighter to set a key on its account 767,431 (a change-key request naming that account)"
  for: [notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b3c8fbee3932e4cbc0f4983f7e0ea1b4dab0d369/safe-cards/whose/group-c1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d592-9ddf-7270-a375-b35fc7fe4528, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe 1.5.0, three keyless owners; taken/refused/one-short runs move all 10,569,200 PT only with two test keys; swap-run shows the owners' fix"
  claims: "3aa373a1d99f3732eddad66597ec10b4818bef8368405bde4ea2683cbc1ba324"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 10,569,200 PT-apyUSD-11FEB2027.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x302b829fd9cb8433b08f841737bed10839c277f8#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [PT-apyUSD-11FEB2027](https://etherscan.io/address/0x60b1e75ede859e496c281d308bc94b6965ac4847?a=0x302b829fd9cb8433b08f841737bed10839c277f8) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x302b829fd9cb8433b08f841737bed10839c277f8: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 1 priced token = $9
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: PT-apyUSD-11FEB2027 $10.00M. `value.usd` counts none of it: our tool has no price for it. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- The Safe has an account on Lighter, index 767,431: its transaction of nonce 1 set a key there (checks lighter-tx, lighter-request). Lighter keeps that balance off Ethereum, so it isn't read here. Compound v3, Liquity v1, Maker, Uniswap v3 and v4, Aave v4: no position.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xe8d8bb57 paid in $12.2M; the owners took out $2.2M. No owner was ever removed. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-02: filed for #6610, from a search of the Safes with version 1.5.0's short proxy.
- 2027-01-02: confirmed for #7515. The rating stands.
