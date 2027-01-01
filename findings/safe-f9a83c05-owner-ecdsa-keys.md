---
id: safe-f9a83c05-owner-ecdsa-keys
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
  address: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9a83c051b6658077415ef077fe0732e4ca46ae4#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "getOwners()(address[])"
  is: ["0x0660db80d6e5dfd9fe168b7967b09a09328e6bf2", "0xa415ab58938d58dc402b82d880130e00fbc8897e", "0xf5e68cbd19d94d5e2ddeac8db020cae604074444"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0660db80d6e5dfd9fe168b7967b09a09328e6bf2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa415ab58938d58dc402b82d880130e00fbc8897e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf5e68cbd19d94d5e2ddeac8db020cae604074444"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc3d688b66703497daa19211eedff47f25384cdc3"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf9a83c051b6658077415ef077fe0732e4ca46ae4"]
  is: 4424142715010
  says: "the Safe holds 4,424,143 cUSDCv3"
  for: [what, evidence-3]
- id: taken
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000406137478820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821bdbe89594bd3bad3ad0d0bed685b7c0e8082c788b1e94891c858ddd576728af209ac71b0fbe722fea42c476011d4ab6a7623a6f9d62a768500f10d78ecbd2221c366fd8101cfe5d4ea2aa6d6bf721704cc3dbe17f3e3409ec9ff96a72a0b523f01b198b608409845995e74969746b1572f56f57ec901361ee13c2399c8a857f1d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9a83c051b6658077415ef077fe0732e4ca46ae4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the cUSDCv3 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000406137478820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821bdbe89594bd3bad3ad0d0bed685b7c0e8082c788b1e94891c858ddd576728af209ac71b0fbe722fea42c476011d4ab6a7623a6f9d62a768500f10d78ecbd2221c366fd8101cfe5d4ea2aa6d6bf721704cc3dbe17f3e3409ec9ff96a72a0b523f01b198b608409845995e74969746b1572f56f57ec901361ee13c2399c8a857f1d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  data: "0x6a761202000000000000000000000000c3d688b66703497daa19211eedff47f25384cdc30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000406137478820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000821bdbe89594bd3bad3ad0d0bed685b7c0e8082c788b1e94891c858ddd576728af209ac71b0fbe722fea42c476011d4ab6a7623a6f9d62a768500f10d78ecbd2221c366fd8101cfe5d4ea2aa6d6bf721704cc3dbe17f3e3409ec9ff96a72a0b523f01b198b608409845995e74969746b1572f56f57ec901361ee13c2399c8a857f1d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf9a83c051b6658077415ef077fe0732e4ca46ae4":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000660db80d6e5dfd9fe168b7967b09a09328e6bf2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf9a83c051b6658077415ef077fe0732e4ca46ae4"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000660db80d6e5dfd9fe168b7967b09a09328e6bf2000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: grant
  tx: "0xc21e86838c09406232c81da11a8d9d3b4bb26bc2d5ef7e70c2fec2cdce846975"
  to: "0x309a862bbc1a00e45506cb8a802d1ff10004c8c0"
  ok: true
  says: "governor 0x309a862b executed a proposal in block 24,491,477"
  for: [notes, whose]
- id: timelock-admin
  call: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  fn: "admin()(address)"
  is: "0x309a862bbc1a00e45506cb8a802d1ff10004c8c0"
  at: 24491477
  says: "that governor was the admin of timelock 0x6d903f60"
  for: [notes, whose]
- id: grant-paid
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006d903f6003cca6255d85cca4d3b5e5146dc33925", "0x000000000000000000000000f9a83c051b6658077415ef077fe0732e4ca46ae4"]
  from: 24491477
  to: 24491477
  count: 1
  says: "the timelock sent the Safe 5,000,000 USDC in that transaction, by a plain transfer"
  for: [notes, whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 30 checks re-ran ok: 2-of-3 Safe, three plain keys, all 4,424,143 cUSDCv3 can leave; all of it came from one governance grant of 5,000,000 USDC."
  claims: "18cc985f25959d0a3ce577a4081cd41b3b4107fddb3ee7d06cf0a0543711177a"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,424,143 cUSDCv3.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf9a83c051b6658077415ef077fe0732e4ca46ae4#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [cUSDCv3](https://etherscan.io/address/0xc3d688b66703497daa19211eedff47f25384cdc3?a=0xf9a83c051b6658077415ef077fe0732e4ca46ae4) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf9a83c051b6658077415ef077fe0732e4ca46ae4: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $4,424,143 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. All of it came in one payment: a governance proposal had timelock 0x6d903f60 send the Safe 5,000,000 USDC. It was a plain transfer from the treasury, not a deposit, so no depositor has a claim to it. Money that governance hands out counts as the operator's (census ruling on #6753).

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` set to operator: a governance grant paid all of it (#6753).
