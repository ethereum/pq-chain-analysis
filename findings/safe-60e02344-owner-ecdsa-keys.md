---
id: safe-60e02344-owner-ecdsa-keys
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
  address: "0x60e023448e6224194f2077c644903813042cb5cd"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x60e023448e6224194f2077c644903813042cb5cd#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1398358
  whose: mixed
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
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  fn: "getOwners()(address[])"
  is: ["0xa4fa16b9598f924af2546994073d711f0d12c8b4", "0xc8d2f48f7646b0002b6b059281af59b9a6af3663", "0x2e46c9cefcb8255c3e53a8cd5ee829c577d41668"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa4fa16b9598f924af2546994073d711f0d12c8b4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc8d2f48f7646b0002b6b059281af59b9a6af3663"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x2e46c9cefcb8255c3e53a8cd5ee829c577d41668"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x60e023448e6224194f2077c644903813042cb5cd"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  fn: "nonce()(uint256)"
  is: 36
  says: "the Safe has run 36 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x60e023448e6224194f2077c644903813042cb5cd"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x60e023448e6224194f2077c644903813042cb5cd"]
  is: 976512128146
  says: "the Safe holds 976,512 spUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e35ca894920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820ffcfc288f74753885e173bcbf1f36d3185cc86cabf3ec92746963dccce48eff4de4ceebca6ae997e1718b8b23d4c367283f59dfb5416a9827eaea4840fd5dc01c9bf67cb4928417c2c0c5b19e60b34a4947893e6b209b07577681cf902ddfefda730a420494b42eb827c439059eb2d10d3f21541f09564c535ad92e6d41465e3d1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x60e023448e6224194f2077c644903813042cb5cd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the spUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e35ca894920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820ffcfc288f74753885e173bcbf1f36d3185cc86cabf3ec92746963dccce48eff4de4ceebca6ae997e1718b8b23d4c367283f59dfb5416a9827eaea4840fd5dc01c9bf67cb4928417c2c0c5b19e60b34a4947893e6b209b07577681cf902ddfefda730a420494b42eb827c439059eb2d10d3f21541f09564c535ad92e6d41465e3d1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  data: "0x6a76120200000000000000000000000028b3a8fb53b741a8fd78c0fb9a6b2393d896a43d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e35ca894920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820ffcfc288f74753885e173bcbf1f36d3185cc86cabf3ec92746963dccce48eff4de4ceebca6ae997e1718b8b23d4c367283f59dfb5416a9827eaea4840fd5dc01c9bf67cb4928417c2c0c5b19e60b34a4947893e6b209b07577681cf902ddfefda730a420494b42eb827c439059eb2d10d3f21541f09564c535ad92e6d41465e3d1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x60e023448e6224194f2077c644903813042cb5cd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fa16b9598f924af2546994073d711f0d12c8b4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x60e023448e6224194f2077c644903813042cb5cd"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fa16b9598f924af2546994073d711f0d12c8b4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x60e023448e6224194f2077c644903813042cb5cd"]
  is: 52969730569307661427482
  says: "the Safe holds 52,970 UNI"
  for: [what, notes]
- id: taken-2
  call: "0x60e023448e6224194f2077c644903813042cb5cd"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000b377eae5b1ff4fa631a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824c63c6f4feac220267c9056780f7725e8332e9c7d7ee7738331283559edbfa93539dbd5478836a861d6c38459fd56d8e7e7d48a0daa090865acd4748871040c61b4fdc7892fd3cedd5b77a4a6f8c9fcd5ca5431622648ccde1f580998d20b8927c5dbb063b391f34887828ccf69fb8e080ca9dc4f671e8a93a428cc0cafc7dc7441c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x60e023448e6224194f2077c644903813042cb5cd":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 52,970 UNI to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x60e023448e6224194f2077c644903813042cb5cd"]
  is: 160960064511469106882517
  says: "the Safe holds 160,960 MORPHO"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, two owners 7702-delegated to one delegate, no module or guard; taken, refused, one-short and swap-run ok; name and code settle; whose=mixed fits; MEDIUM holds."
  claims: "adb61db492d8effb398c92abaa8f7e0c8976fd2717dde0a31b0b8af4e0b5a043"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New holds-2/-3 and taken-2 (52,970 UNI) pass; spUSDC $1.0M, UNI and MORPHO $0.2M each are the largest; no debt, positions or NFTs found; mixed and MEDIUM unchanged."
  claims: "f116d0d393180b6b883d4c465d95e71c62cefc384c457495590cc3564c752c03"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,398,358 equals the tool's figure (verify --value, deposits net of debt); spUSDC $1.02M on deposit plus ETH and priced tokens $0.38M; changed text matches; nothing else changed."
  claims: "a8d1f64f9bed402db0ee0aa07584c9b3831d1389e338ff07d3d021b187c8919b"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 976,512 spUSDC, 52,970 UNI and 160,960 MORPHO.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x60e023448e6224194f2077c644903813042cb5cd#readProxyContract) needs two of its three owners; two of them carry an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [spUSDC](https://etherscan.io/address/0x28b3a8fb53b741a8fd78c0fb9a6b2393d896a43d?a=0x60e023448e6224194f2077c644903813042cb5cd) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x60e023448e6224194f2077c644903813042cb5cd: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 3.00 ETH + 3 priced tokens = $1,398,358, of it $1,021,057 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 976,512 spUSDC ($1.0M), 52,970 UNI ($0.2M), 160,960 MORPHO ($0.2M), 1,040,535 CRV ($0.1M), 114,025 PENDLE ($0.1M), 758,298 sENA ($90k). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $13.3M and took out $11.6M. Of that, $13.0M had reached an owner within the week before from 0x17170904, which had sent no owner ETH before the owner ran the Safe. No other account paid in. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
