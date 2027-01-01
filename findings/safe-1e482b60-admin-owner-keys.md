---
id: safe-1e482b60-admin-owner-keys
format: 2
title: "Four forged keys can empty CCIP's USDf pool at once"
status: confirmed
severity: MEDIUM
justification: "Four forged keys take all the pool holds at once; the owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 164649983
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so four owners approve them
  for: [action, justification]
- id: threshold
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  fn: "getOwners()(address[])"
  is: ["0x804016c31e52805eb00e0ef42126fd3e980a0b33", "0xf4161ed9cfa2ac91068556387f9ce225fce6893f", "0xe313dbd8693d656fe760ba3e766c80eb08f06734", "0xa91472acc85272fd4119a946796aaf6c8392b0c0", "0x276c580545293da6c7c0fdd12038cc75accbd211", "0xa76095b4a145055c3cc46ed64dd1bcf8a8544e6c"]
  says: "the six owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x804016c31e52805eb00e0ef42126fd3e980a0b33"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0xf4161ed9cfa2ac91068556387f9ce225fce6893f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0xe313dbd8693d656fe760ba3e766c80eb08f06734"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xa91472acc85272fd4119a946796aaf6c8392b0c0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x276c580545293da6c7c0fdd12038cc75accbd211"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0xa76095b4a145055c3cc46ed64dd1bcf8a8544e6c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x804016c31e52805eb00e0ef42126fd3e980a0b33"
  min: 185
  says: "this key has sent 185 transactions, so it is live"
  for: [action, notes]
- id: owner-2-live
  nonce: "0xf4161ed9cfa2ac91068556387f9ce225fce6893f"
  min: 4
  says: "this key has sent 4 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0xe313dbd8693d656fe760ba3e766c80eb08f06734"
  min: 1
  says: "this key has sent 1 transaction, so it is live"
  for: [action, notes]
- id: owner-6-live
  nonce: "0xa76095b4a145055c3cc46ed64dd1bcf8a8544e6c"
  min: 3
  says: "this key has sent 3 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  fn: "nonce()(uint256)"
  is: 18
  says: "the Safe has run 18 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: controls
  call: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  fn: "owner()(address)"
  is: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  says: "this Safe owns CCIP's USDf pool"
  for: [what, evidence-2, justification]
- id: holds
  call: "0xfa2b947eec368f42195f24f36d2af29f7c24cec2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xecf61d6faa3b9fae7195af3bc9891450c1733f78"]
  is: 165289909606013940205531262
  says: "it holds 165,289,909.61 USDf"
  for: [what, evidence-3, whose, notes]
- id: order
  call: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  data: "0x6cfd1553000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  is: "0x"
  says: "the Safe can name any account the rebalancer"
  for: [what, evidence-2, notes]
- id: order-stranger
  call: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  data: "0x6cfd1553000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: rebalancer-takes
  source: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 125
  has: "if (s_rebalancer != msg.sender) revert Unauthorized(msg.sender);"
  says: "only the rebalancer may take liquidity out"
  for: [what, evidence-2, notes]
- id: rebalancer-paid
  source: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  file: "node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol"
  line: 128
  has: "i_token.safeTransfer(msg.sender, amount);"
  says: "the pool sends it the amount it asks for"
  for: [what, evidence-2, notes]
- id: taken-over
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  data: "0x6a761202000000000000000000000000ecf61d6faa3b9fae7195af3bc9891450c1733f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000246cfd1553000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001042ab41560d927c6e1a56657936147dd55b8c0cc360eddd8f4d2647eab4a34fc366d017e9cd5c158a9e9ba28c823b8ebff84d6c677951639b02ce2a6f6cc49bac41ce1752b498643154b1c03cded3dd4697be39310bf203bc3cf49f15b8aa185d1b12431d322a747eda9e89b40f2795c6744d7c0234ffd5d5a71b76052806ed24f591b8e8fb02b49728bdc2fbfe6704b7083f164039f76796b55222cdce2cabe77a01f0bd24f9a086b3bb7fd58e2ca538013abc07fe99d1f033efc62a735cd39901a881c81d0ac32353a4a1a49612aaf4f271c1d63da4827238ab50e4262aad60386eb8b3594614885370e491ac8eb9beb7f122febb6857353a0ff5820df939e43c2c3021b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, the Safe gives the order"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  data: "0x6a761202000000000000000000000000ecf61d6faa3b9fae7195af3bc9891450c1733f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000246cfd1553000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001042ab41560d927c6e1a56657936147dd55b8c0cc360eddd8f4d2647eab4a34fc366d017e9cd5c158a9e9ba28c823b8ebff84d6c677951639b02ce2a6f6cc49bac41ce1752b498643154b1c03cded3dd4697be39310bf203bc3cf49f15b8aa185d1b12431d322a747eda9e89b40f2795c6744d7c0234ffd5d5a71b76052806ed24f591b8e8fb02b49728bdc2fbfe6704b7083f164039f76796b55222cdce2cabe77a01f0bd24f9a086b3bb7fd58e2ca538013abc07fe99d1f033efc62a735cd39901a881c81d0ac32353a4a1a49612aaf4f271c1d63da4827238ab50e4262aad60386eb8b3594614885370e491ac8eb9beb7f122febb6857353a0ff5820df939e43c2c3021b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  data: "0x6a761202000000000000000000000000ecf61d6faa3b9fae7195af3bc9891450c1733f780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000246cfd1553000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001042ab41560d927c6e1a56657936147dd55b8c0cc360eddd8f4d2647eab4a34fc366d017e9cd5c158a9e9ba28c823b8ebff84d6c677951639b02ce2a6f6cc49bac41ce1752b498643154b1c03cded3dd4697be39310bf203bc3cf49f15b8aa185d1b12431d322a747eda9e89b40f2795c6744d7c0234ffd5d5a71b76052806ed24f591b8e8fb02b49728bdc2fbfe6704b7083f164039f76796b55222cdce2cabe77a01f0bd24f9a086b3bb7fd58e2ca538013abc07fe99d1f033efc62a735cd39901a881c81d0ac32353a4a1a49612aaf4f271c1d63da4827238ab50e4262aad60386eb8b3594614885370e491ac8eb9beb7f122febb6857353a0ff5820df939e43c2c3021b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt"
  says: "the run on a fork: four test keys, and what they take"
  for: [what, evidence-3, justification, whose, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/AdminSafes.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000804016c31e52805eb00e0ef42126fd3e980a0b33000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000804016c31e52805eb00e0ef42126fd3e980a0b33000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four of six ECDSA owners sign; the Safe owns CCIP's USDf pool and its owner names the rebalancer, who withdraws all 165,289,909.61 USDf at once; no guard, module or wait."
  claims: "37b150e88a267b080a299403b4ff805875a3a811d5295589d88ae2c095108ad3"
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four of six ECDSA owners sign; the Safe owns CCIP's USDf pool and its owner names the rebalancer, who withdraws all 165,289,909.61 USDf at once; no guard, module or wait."
  claims: "e6991174b9ceca26f9aeba1bd9c3abce5336274c2cc965051ae0f9ba5a2aeefc"
related: [lockreleasetokenpool-ecf61d6f-ccip-commit-signers]
---

## What happens

This Safe owns the CCIP pool that holds the USDf users have sent to other chains, about $165 million. It obeys four of its six ECDSA keys. A quantum attacker who derives them names itself the pool's rebalancer and takes everything at once.

## Evidence

- [This Safe](https://etherscan.io/address/0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7#readProxyContract) needs four of its six owners, all ECDSA keys.
- It owns [the pool](https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78#code), and the owner can name any account the rebalancer, who takes tokens out with withdrawLiquidity.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/dd387d6e7488fac64e8ad67607a7d2209a2a2647/admin-safes/output-admin-safes.txt), four test keys take all 165,289,909 USDf; with three the Safe refuses.

## Reviewer notes

### Mechanism

setRebalancer is open to the pool's owner. The rebalancer may then call withdrawLiquidity for the whole balance, and the pool pays it. No message from another chain is needed.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, all the pool holds, by the tool's price for USDf. The pool's own card counts the same money.
- No wait: both calls can run in one block, and nobody can cancel.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Four of the six owners have sent transactions of their own, which shows their public keys.

### History

- 2026-12-31: found by reading who controls the contracts of the cards on main (#209).

- 2026-12-31: read and confirmed for #6922.
