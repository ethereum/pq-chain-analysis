---
id: safe-da4e8158-owner-ecdsa-keys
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
  address: "0xda4e815832d7fec2986793ba456166167d8a3418"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda4e815832d7fec2986793ba456166167d8a3418#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1577886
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
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  fn: "getOwners()(address[])"
  is: ["0x82a66e3b4447202a142d2c4a154a670c6ae40519", "0xa92f0d85e5e3b26a8dd6424261ac846d76c8a478", "0x138a67efce304f31c1c64c1f8bd8da5d3d2a711c", "0x7849410af33bc312af105365c9a6183f0c1f0283", "0xe27f6f8db541d1d6e1b390e16f9d54822f2ae23c"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x82a66e3b4447202a142d2c4a154a670c6ae40519"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa92f0d85e5e3b26a8dd6424261ac846d76c8a478"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x138a67efce304f31c1c64c1f8bd8da5d3d2a711c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x7849410af33bc312af105365c9a6183f0c1f0283"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe27f6f8db541d1d6e1b390e16f9d54822f2ae23c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xda4e815832d7fec2986793ba456166167d8a3418"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  fn: "nonce()(uint256)"
  is: 94
  says: "the Safe has run 94 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xda4e815832d7fec2986793ba456166167d8a3418"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xda4e815832d7fec2986793ba456166167d8a3418"]
  is: 1146455368154
  says: "the Safe holds 1,146,455 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010aee10a1da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32a616807c34281a4d465ba00fe70d7a500361fef5fc99eafbb2784ddec799e5934f1058c5bffa418c7084b1717b64d4bc4e965d17c063f5ada69a76d1369922c1b3a6b7e2018d97dce840adfb03badba0c175e8a3f79045c6d6d4a25f6072b0b91071d37edfb5c9736568638681d2a87f8126ccf8a464c69f5ba920e0a13dc242a1b0cfae4c36c52a89094e448de0a403ece031b5a605416df1a6bc063c48f7adcfe2cdefc3552e636b94403c142efa30ee67109fe9dd83ed197a8c52e94feb55a161b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xda4e815832d7fec2986793ba456166167d8a3418":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010aee10a1da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32a616807c34281a4d465ba00fe70d7a500361fef5fc99eafbb2784ddec799e5934f1058c5bffa418c7084b1717b64d4bc4e965d17c063f5ada69a76d1369922c1b3a6b7e2018d97dce840adfb03badba0c175e8a3f79045c6d6d4a25f6072b0b91071d37edfb5c9736568638681d2a87f8126ccf8a464c69f5ba920e0a13dc242a1b0cfae4c36c52a89094e448de0a403ece031b5a605416df1a6bc063c48f7adcfe2cdefc3552e636b94403c142efa30ee67109fe9dd83ed197a8c52e94feb55a161b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010aee10a1da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c32a616807c34281a4d465ba00fe70d7a500361fef5fc99eafbb2784ddec799e5934f1058c5bffa418c7084b1717b64d4bc4e965d17c063f5ada69a76d1369922c1b3a6b7e2018d97dce840adfb03badba0c175e8a3f79045c6d6d4a25f6072b0b91071d37edfb5c9736568638681d2a87f8126ccf8a464c69f5ba920e0a13dc242a1b0cfae4c36c52a89094e448de0a403ece031b5a605416df1a6bc063c48f7adcfe2cdefc3552e636b94403c142efa30ee67109fe9dd83ed197a8c52e94feb55a161b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xda4e815832d7fec2986793ba456166167d8a3418":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082a66e3b4447202a142d2c4a154a670c6ae40519000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xda4e815832d7fec2986793ba456166167d8a3418"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xda4e815832d7fec2986793ba456166167d8a3418"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000082a66e3b4447202a142d2c4a154a670c6ae40519000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xda4e815832d7fec2986793ba456166167d8a3418"]
  is: 432155520433
  says: "and 432,156 USDT"
  for: [what, notes]
- id: holds-3
  call: "0x42bbfa2e77757c645eeaad1655e0911a7553efbc"
  fn: "balanceOf(address)(uint256)"
  args: ["0xda4e815832d7fec2986793ba456166167d8a3418"]
  is: 72000000000000000000000000
  says: "and 72,000,000 BOBA"
  for: [what, notes]
- id: shared-1
  call: "0x56121a8612474c3eb65d69a3b871f284705b9bc4"
  fn: "getOwners()(address[])"
  is: ["0xa92f0d85e5e3b26a8dd6424261ac846d76c8a478", "0x138a67efce304f31c1c64c1f8bd8da5d3d2a711c", "0x7849410af33bc312af105365c9a6183f0c1f0283", "0xe27f6f8db541d1d6e1b390e16f9d54822f2ae23c", "0xccdebe62f7378d5a931970a847cdf1ecffc71c63", "0x6976498e37e4941e167161fc3bc5191eedc302ab", "0xbec9d08ddfb46f20f3a847180e6bc04c8dc8acb4"]
  says: "Safe 0x56121a86 has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x56121a8612474c3eb65d69a3b871f284705b9bc4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-56121a86-admin-owner-keys]
---

## What happens

This Safe obeys three of its five owners. All five owners are ECDSA keys. Whoever derives three of them can take all it holds, above all 1,146,455 USDC, 432,156 USDT and 72,000,000 BOBA. Three of the same keys also open one more Safe; the two hold about $2 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xda4e815832d7fec2986793ba456166167d8a3418#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xda4e815832d7fec2986793ba456166167d8a3418) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0xda4e815832d7fec2986793ba456166167d8a3418: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $1,577,886
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.1M, USDT $432k, BOBA $388k; $2.0M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out BOBA ($388k).
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x56121a86 nothing. With this one's $2.0M, $2.0M in all.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of Safes of $1M to $2M without a card.
