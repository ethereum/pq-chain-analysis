---
id: safe-92f980a7-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2055485
  whose:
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  fn: "getOwners()(address[])"
  is: ["0x03f0f2196b77881e4e3e48cf140e348b6ddd0d81", "0xaff3dca18f5cbbe7b10f4222bafc65010f20ad4e", "0xbe9ea0e5d4114770238797c89436bd9ccb7aafb1"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x03f0f2196b77881e4e3e48cf140e348b6ddd0d81"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xaff3dca18f5cbbe7b10f4222bafc65010f20ad4e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xbe9ea0e5d4114770238797c89436bd9ccb7aafb1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"]
  is: 1314286747287
  says: "the Safe holds 1,314,287 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000013201983e9700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008211cdb3563eeeeb4dc657493139d4b9d74ca8f3c7fd9804ced4ac6d367954b61b51068922535b581f026ebe824311d0344b993f0ee1ec10eaa594fc6cfdb01c571c315d9e9ec4e1097fe352bcf409108d197fdc3a742469b28083e7042737f1db961e733f1e7e1d64347eb9119ebfd73c80d937837fa8da72ad36a954ed0beb04621c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000013201983e9700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008211cdb3563eeeeb4dc657493139d4b9d74ca8f3c7fd9804ced4ac6d367954b61b51068922535b581f026ebe824311d0344b993f0ee1ec10eaa594fc6cfdb01c571c315d9e9ec4e1097fe352bcf409108d197fdc3a742469b28083e7042737f1db961e733f1e7e1d64347eb9119ebfd73c80d937837fa8da72ad36a954ed0beb04621c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000013201983e9700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008211cdb3563eeeeb4dc657493139d4b9d74ca8f3c7fd9804ced4ac6d367954b61b51068922535b581f026ebe824311d0344b993f0ee1ec10eaa594fc6cfdb01c571c315d9e9ec4e1097fe352bcf409108d197fdc3a742469b28083e7042737f1db961e733f1e7e1d64347eb9119ebfd73c80d937837fa8da72ad36a954ed0beb04621c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000003f0f2196b77881e4e3e48cf140e348b6ddd0d81000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000003f0f2196b77881e4e3e48cf140e348b6ddd0d81000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xd0bdf7397c6e90879bf1a409714d1cfee597d121"
  fn: "getOwners()(address[])"
  is: ["0x03f0f2196b77881e4e3e48cf140e348b6ddd0d81", "0xaff3dca18f5cbbe7b10f4222bafc65010f20ad4e", "0xbe9ea0e5d4114770238797c89436bd9ccb7aafb1"]
  says: "Safe 0xd0bdf739 has 3 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xd0bdf7397c6e90879bf1a409714d1cfee597d121"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd0bdf7397c6e90879bf1a409714d1cfee597d121"]
  is: 3350095918424
  says: "what 0xd0bdf739 holds in USDC, the group's largest holding"
  for: [what, notes]
- id: holds-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d"]
  is: 716368095758
  says: "and 716,368 USDT"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-d0bdf739-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,314,287 USDC and 716,368 USDT. Two of the same keys also open one more Safe; the two hold about $5 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x92f980a7aae3574cfe45e30a21d6aa14d08f7c7d: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 13.63 ETH + 28 priced tokens = $2,055,485
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.3M, USDT $716k, ETH $21k, DAI $3k; $2.1M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xd0bdf739 $3.3M. With this one's $2.1M, $5.4M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x2cff890f ($13.9M), 0x097e7398 ($838k), 0xf70da978 ($229k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
