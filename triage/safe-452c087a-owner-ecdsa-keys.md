---
id: safe-452c087a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x452c087a7c8965b94b9dde7418a5fbf90635ba86#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2697480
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
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  fn: "getOwners()(address[])"
  is: ["0xaf8cb91a389d7ebe7f3c9b8ade9c252620181ce8", "0x66f36e6b20471199b013cbd77bfebbbf81651d5e", "0x105d8fdb8f62143f365d87193703e973ab90ec65", "0x752962c903da1706afb8fe281c376cb9c17da7b7", "0xdf213347ae392ec3d6f31e6a9851e0dbdc2b9237"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xaf8cb91a389d7ebe7f3c9b8ade9c252620181ce8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x66f36e6b20471199b013cbd77bfebbbf81651d5e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x105d8fdb8f62143f365d87193703e973ab90ec65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x752962c903da1706afb8fe281c376cb9c17da7b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xdf213347ae392ec3d6f31e6a9851e0dbdc2b9237"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  fn: "nonce()(uint256)"
  is: 14
  says: "the Safe has run 14 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x452c087a7c8965b94b9dde7418a5fbf90635ba86"]
  is: 1927340184570
  says: "the Safe holds 1,927,340 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001c0be6d53fa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37155b61f0f0d3e96599ab3d5fc7d4567fa2330cd149d3636561c15a5932e40c05adbb89d07ea8fd33a5eeafd41156bce8a3938115bc62714b5743746b671fd341c006362cca3df51b3acdb5d3192ad798b672679b8a28b1deb0a5e0ac0cacec9e35376062bccbb5bded1dce62943e3f818b88748fe8ba36c4558dce405f7cb3d081c1cd95f539fdbafa0f7f056c0c1b579ee41c77fd1e44215871810d6d2c1dae2a318862e9800f02abd898165dea6b9bb5d77b52f5e3eaa2f3533ec9f09a81f88081c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x452c087a7c8965b94b9dde7418a5fbf90635ba86":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001c0be6d53fa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37155b61f0f0d3e96599ab3d5fc7d4567fa2330cd149d3636561c15a5932e40c05adbb89d07ea8fd33a5eeafd41156bce8a3938115bc62714b5743746b671fd341c006362cca3df51b3acdb5d3192ad798b672679b8a28b1deb0a5e0ac0cacec9e35376062bccbb5bded1dce62943e3f818b88748fe8ba36c4558dce405f7cb3d081c1cd95f539fdbafa0f7f056c0c1b579ee41c77fd1e44215871810d6d2c1dae2a318862e9800f02abd898165dea6b9bb5d77b52f5e3eaa2f3533ec9f09a81f88081c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001c0be6d53fa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37155b61f0f0d3e96599ab3d5fc7d4567fa2330cd149d3636561c15a5932e40c05adbb89d07ea8fd33a5eeafd41156bce8a3938115bc62714b5743746b671fd341c006362cca3df51b3acdb5d3192ad798b672679b8a28b1deb0a5e0ac0cacec9e35376062bccbb5bded1dce62943e3f818b88748fe8ba36c4558dce405f7cb3d081c1cd95f539fdbafa0f7f056c0c1b579ee41c77fd1e44215871810d6d2c1dae2a318862e9800f02abd898165dea6b9bb5d77b52f5e3eaa2f3533ec9f09a81f88081c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x452c087a7c8965b94b9dde7418a5fbf90635ba86":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000af8cb91a389d7ebe7f3c9b8ade9c252620181ce8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x452c087a7c8965b94b9dde7418a5fbf90635ba86"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000af8cb91a389d7ebe7f3c9b8ade9c252620181ce8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x452c087a7c8965b94b9dde7418a5fbf90635ba86"]
  is: 771402308146
  says: "and 771,402 USDT"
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,927,340 USDC and 771,402 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x452c087a7c8965b94b9dde7418a5fbf90635ba86#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x452c087a7c8965b94b9dde7418a5fbf90635ba86) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x452c087a7c8965b94b9dde7418a5fbf90635ba86: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $2,697,480
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.9M, USDT $771k; $2.7M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x774b77bb paid in $2.9M, and gave an owner most of its ETH before that owner ran the Safe. No owner was ever removed. $2.9M of the $2.9M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0xd1ad9489, so it doesn't count as the owners'. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x2c0b806b ($1.1M), 0x28c6c062 ($482k), 0x18e29605 ($173k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
