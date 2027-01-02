---
id: safeproxy-40614e78-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40614e78af6e637b06b574a102d71e91a897cdb2#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1719574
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
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  fn: "getOwners()(address[])"
  is: ["0x8de3f67bd59d7eb1c2802ae4365259c1c9512d4b", "0x7fef0e0b46830d8d2f1a596b13aa3bc5f82ddbe4", "0xd813266db735618b96d5f6ee34a5f5708f70e311"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8de3f67bd59d7eb1c2802ae4365259c1c9512d4b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7fef0e0b46830d8d2f1a596b13aa3bc5f82ddbe4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd813266db735618b96d5f6ee34a5f5708f70e311"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x40614e78af6e637b06b574a102d71e91a897cdb2"]
  is: 1719911435854
  says: "the Safe holds 1,719,911 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000019072b5ce4e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821917bb6cb694c4ab6d2ca3e51b73374cbf716d413b097cb82bbdede22e1fbbef1d4f9787a94cbd079c72e7a06a564a40e68371a05ffbdc33995c17c461f2a3901b1db491a869988e63e331d32cd59164f79424b457c7d2d34da239066b8bfd53aa037300c01414024eb244c1e0dbd5ebc81bcdb3fc81dc9d91822768981861afa21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x40614e78af6e637b06b574a102d71e91a897cdb2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000019072b5ce4e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821917bb6cb694c4ab6d2ca3e51b73374cbf716d413b097cb82bbdede22e1fbbef1d4f9787a94cbd079c72e7a06a564a40e68371a05ffbdc33995c17c461f2a3901b1db491a869988e63e331d32cd59164f79424b457c7d2d34da239066b8bfd53aa037300c01414024eb244c1e0dbd5ebc81bcdb3fc81dc9d91822768981861afa21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000019072b5ce4e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821917bb6cb694c4ab6d2ca3e51b73374cbf716d413b097cb82bbdede22e1fbbef1d4f9787a94cbd079c72e7a06a564a40e68371a05ffbdc33995c17c461f2a3901b1db491a869988e63e331d32cd59164f79424b457c7d2d34da239066b8bfd53aa037300c01414024eb244c1e0dbd5ebc81bcdb3fc81dc9d91822768981861afa21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x40614e78af6e637b06b574a102d71e91a897cdb2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008de3f67bd59d7eb1c2802ae4365259c1c9512d4b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x40614e78af6e637b06b574a102d71e91a897cdb2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008de3f67bd59d7eb1c2802ae4365259c1c9512d4b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner-1
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000007fef0e0b46830d8d2f1a596b13aa3bc5f82ddbe4", "0x00000000000000000000000040614e78af6e637b06b574a102d71e91a897cdb2"]
  from: 26340883
  to: 26340883
  min: 1
  has: "000000000000000000000000000000000000000000000000000000a549ae11a3"
  says: "owner 0x7fef0e0b paid 709,906 aEthUSDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008de3f67bd59d7eb1c2802ae4365259c1c9512d4b", "0x00000000000000000000000040614e78af6e637b06b574a102d71e91a897cdb2"]
  from: 26368041
  to: 26368041
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005fb969b82d"
  says: "owner 0x8de3f67b paid 411,133 aEthUSDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008de3f67bd59d7eb1c2802ae4365259c1c9512d4b", "0x00000000000000000000000040614e78af6e637b06b574a102d71e91a897cdb2"]
  from: 26360193
  to: 26360193
  min: 1
  has: "0000000000000000000000000000000000000000000000000000004ce5ed5462"
  says: "owner 0x8de3f67b paid 330,275 aEthUSDC into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008de3f67bd59d7eb1c2802ae4365259c1c9512d4b", "0x00000000000000000000000040614e78af6e637b06b574a102d71e91a897cdb2"]
  from: 26370832
  to: 26370832
  min: 1
  has: "0000000000000000000000000000000000000000000000000000003a14ee4f29"
  says: "owner 0x8de3f67b paid 249,459 aEthUSDC into the Safe"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-026d-729e-9161-e7b375f65507, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: two forged owner keys meet the 2-of-3 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "3dff70311ba546d6dac86611e526bef91f66eb09ef2922a8db0dc797a1e1635a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $1,719,574 (was $108), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "354e121e54eccbf05f701d659b23042e853be0b3df7256ba3a561d9b9c2147ca"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,719,911 aEthUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x40614e78af6e637b06b574a102d71e91a897cdb2#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x40614e78af6e637b06b574a102d71e91a897cdb2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x40614e78af6e637b06b574a102d71e91a897cdb2: verified, name SafeProxy
- value at block 26,738,500: 0.01 ETH + 1 priced token = $1,719,574, of it $1,719,466 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x7fef0e0b paid in 709,906 aEthUSDC and owner 0x8de3f67b paid in 990,867 aEthUSDC (checks paid-by-owner). At the block's prices that is worth about $1.7M, about as much as the $1.7M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
