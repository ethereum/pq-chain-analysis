---
id: safe-25c173a4-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25c173a491c445fec7380346db8f3dc54d73192b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2805662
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
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "getOwners()(address[])"
  is: ["0xb387a889a149dbe12f56c9ca0f064e06bb68f764", "0x1278ae449135feae16ba9d94f4eb02732ee43133", "0x397b820ec5c593208605b3cf63b70f45a7aaa7a2", "0xdee0b1324655cc69a7b0b13c2357abffce281156"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb387a889a149dbe12f56c9ca0f064e06bb68f764"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1278ae449135feae16ba9d94f4eb02732ee43133"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x397b820ec5c593208605b3cf63b70f45a7aaa7a2"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdee0b1324655cc69a7b0b13c2357abffce281156"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "nonce()(uint256)"
  is: 2
  says: "the Safe has run 2 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25c173a491c445fec7380346db8f3dc54d73192b"]
  is: 1473781794452
  says: "the Safe holds 1,473,782 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000157243d869400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297013029bf39feb1832e607099250136721799bec9f581d62f6b79fe23020a5a03c105cb4bb20723218fb498175c9950b291399c5f8b1b4e1b73fcf1ccd643211ca88f565f916ef38cc64ffe4aa34ff26fce828d5aa92ab291c6678b432fa28c5f7bf4afb3c9c9ca15b9f0b4ff788826de7d5d77e6724be590e2e99ee5dbfc1bf61b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x25c173a491c445fec7380346db8f3dc54d73192b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000157243d869400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297013029bf39feb1832e607099250136721799bec9f581d62f6b79fe23020a5a03c105cb4bb20723218fb498175c9950b291399c5f8b1b4e1b73fcf1ccd643211ca88f565f916ef38cc64ffe4aa34ff26fce828d5aa92ab291c6678b432fa28c5f7bf4afb3c9c9ca15b9f0b4ff788826de7d5d77e6724be590e2e99ee5dbfc1bf61b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000157243d869400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008297013029bf39feb1832e607099250136721799bec9f581d62f6b79fe23020a5a03c105cb4bb20723218fb498175c9950b291399c5f8b1b4e1b73fcf1ccd643211ca88f565f916ef38cc64ffe4aa34ff26fce828d5aa92ab291c6678b432fa28c5f7bf4afb3c9c9ca15b9f0b4ff788826de7d5d77e6724be590e2e99ee5dbfc1bf61b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x25c173a491c445fec7380346db8f3dc54d73192b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b387a889a149dbe12f56c9ca0f064e06bb68f764000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b387a889a149dbe12f56c9ca0f064e06bb68f764000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "getOwners()(address[])"
  is: ["0x1d19dbe1e218f9eefc3953371347b33daa71fb7c", "0xea6b72e21b699eafd337bd9287b5a4fecacc1e85", "0xb387a889a149dbe12f56c9ca0f064e06bb68f764", "0xdee0b1324655cc69a7b0b13c2357abffce281156", "0x397b820ec5c593208605b3cf63b70f45a7aaa7a2", "0x1278ae449135feae16ba9d94f4eb02732ee43133"]
  says: "Safe 0x1e49616f has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1e49616fd3471cb9b961b54e355a93853dc976c9"]
  is: 1899798933971
  says: "what 0x1e49616f holds in USDC, the group's largest holding"
  for: [what, notes]
- id: holds-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25c173a491c445fec7380346db8f3dc54d73192b"]
  is: 1184392386484
  says: "and 1,184,392 USDT"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,473,782 USDC and 1,184,392 USDT. Three of the same keys also open one more Safe; the two hold about $5 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x25c173a491c445fec7380346db8f3dc54d73192b#readProxyContract) needs two of its four owners; one of them carries an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x25c173a491c445fec7380346db8f3dc54d73192b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x25c173a491c445fec7380346db8f3dc54d73192b: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 96.81 ETH + 2 priced tokens = $2,805,662
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.5M, USDT $1.2M, ETH $149k; $2.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x1e49616f $2.2M. With this one's $2.8M, $5.0M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xdf0bdc2c ($2.2M), 0x9696f59e ($320k), 0x28c6c062 ($100k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
