---
id: safe-44ac1031-owner-ecdsa-keys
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
  address: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44ac1031d245d965fe5f016da9ba643cd79f95f3#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 21550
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  fn: "getOwners()(address[])"
  is: ["0x90e29ad2b060df04f281a3d919f18c57fcc7d471", "0xcc771952fde840e30c6802734e5ad20479c2959f", "0x387cde8598e1cbb297fdc5baeba5e5c5c2735344", "0x0d61c8b6ca9669a36f351de3ae335e9689dd9c5b"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x90e29ad2b060df04f281a3d919f18c57fcc7d471"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xcc771952fde840e30c6802734e5ad20479c2959f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x387cde8598e1cbb297fdc5baeba5e5c5c2735344"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0d61c8b6ca9669a36f351de3ae335e9689dd9c5b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  fn: "nonce()(uint256)"
  is: 541
  says: "the Safe has run 541 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb"
  fn: "balanceOf(address)(uint256)"
  args: ["0x44ac1031d245d965fe5f016da9ba643cd79f95f3"]
  is: 1522459363071202433995
  says: "the Safe holds 1,522 ynETHx"
  for: [what, evidence-3]
- id: taken
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  data: "0x6a761202000000000000000000000000657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000052885e3460ba7c1bcb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bcfbba114cceebe911ef684c5915c396189262e263f96b08942de8c591f6f5bc59aeaf4af7220c6358c887f0c03f5f1d11e8410428d575a5880ad07332686bbf1b69f98f4af246d15543f87ae8ad5aff62287daac18812100b82c069c10c0515f276fbae83d8267f4038e64d552a168dea10191d603e94b96e94120d926cd59e231b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x44ac1031d245d965fe5f016da9ba643cd79f95f3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ynETHx to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  data: "0x6a761202000000000000000000000000657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000052885e3460ba7c1bcb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bcfbba114cceebe911ef684c5915c396189262e263f96b08942de8c591f6f5bc59aeaf4af7220c6358c887f0c03f5f1d11e8410428d575a5880ad07332686bbf1b69f98f4af246d15543f87ae8ad5aff62287daac18812100b82c069c10c0515f276fbae83d8267f4038e64d552a168dea10191d603e94b96e94120d926cd59e231b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  data: "0x6a761202000000000000000000000000657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000052885e3460ba7c1bcb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bcfbba114cceebe911ef684c5915c396189262e263f96b08942de8c591f6f5bc59aeaf4af7220c6358c887f0c03f5f1d11e8410428d575a5880ad07332686bbf1b69f98f4af246d15543f87ae8ad5aff62287daac18812100b82c069c10c0515f276fbae83d8267f4038e64d552a168dea10191d603e94b96e94120d926cd59e231b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x44ac1031d245d965fe5f016da9ba643cd79f95f3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000090e29ad2b060df04f281a3d919f18c57fcc7d471000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000090e29ad2b060df04f281a3d919f18c57fcc7d471000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-1
  call: "0xac499adf00a54044b988a59b19016655c3494b06"
  fn: "balanceOf(address)(uint256)"
  args: ["0x44ac1031d245d965fe5f016da9ba643cd79f95f3"]
  is: 4050109985015285556981069
  says: "the Safe holds 4,050,110 usdSHFmk"
  for: [what, notes]
- id: taken-2
  call: "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"
  data: "0x6a761202000000000000000000000000ac499adf00a54044b988a59b19016655c3494b060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000359a4e6f8690936c82d4d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008275a1dff19adb219692e899fbd63181b744a19fbcaa6ea3539bd0ba3011d8d272402e3fa7554227e6e2e52521a177c111e675d8231004d2d058d0ba00e725dd661b5125214aa1796098d883ccad4bc2418513833a89d6d04a3f05eca44ff89b02971f1d991805b47c040bac52d91d6c8379ed7c2ba9e3b50cec7bea4985bc1794fc1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x44ac1031d245d965fe5f016da9ba643cd79f95f3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 4,050,110 usdSHFmk to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x58d97b57bb95320f9a05dc918aef65434969c2b2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x44ac1031d245d965fe5f016da9ba643cd79f95f3"]
  is: 940982100683628323464188
  says: "the Safe holds 940,982 MORPHO"
  for: [what, notes]
- id: debt-morpho-ae18
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xae1839e7d779b32e91e2128405525b7f38478f38fed74b9a4795e8ed952592b7", "0x44ac1031d245d965fe5f016da9ba643cd79f95f3"]
  is: [0, 900000000000, 30000000000000000]
  says: "the Safe owes Morpho in this market: the middle number is its share of the loans"
  for: [what, justification, notes]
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,050,110 usdSHFmk, 1,522 ynETHx and 940,982 MORPHO.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x44ac1031d245d965fe5f016da9ba643cd79f95f3#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ynETHx](https://etherscan.io/address/0x657d9aba1dbb59e53f9f3ecaa878447dcfc96dcb?a=0x44ac1031d245d965fe5f016da9ba643cd79f95f3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x44ac1031d245d965fe5f016da9ba643cd79f95f3: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $21,550
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,050,110 usdSHFmk ($4.2M), 1,522 ynETHx ($2.6M), 940,982 MORPHO ($1.4M), 19,291,158 SKY staked with Sky ($0.8M), 20.18 bbqXAUTturbo ($72k), 21,556 USDC ($22k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
