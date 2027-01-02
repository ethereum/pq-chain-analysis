---
id: safe-6ada17fd-owner-ecdsa-keys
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
  address: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ada17fd28c8c274fa919dd107e83992202e62b5#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2187413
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
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  fn: "getOwners()(address[])"
  is: ["0x5104a5c66f8049e4123e5b1855950b3306a4331d", "0x0bb5d4e102be08fd94aeca553658935d0208e4c4", "0x51aa7f4efd9a4d4e1086f01eb3bfe74d7f741e68"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5104a5c66f8049e4123e5b1855950b3306a4331d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0bb5d4e102be08fd94aeca553658935d0208e4c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x51aa7f4efd9a4d4e1086f01eb3bfe74d7f741e68"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ada17fd28c8c274fa919dd107e83992202e62b5"]
  is: 1727982388004386621076621
  says: "the Safe holds 1,727,982 sUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000016dea1cea96ec06cfb48d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082183ca10a6334da28b982012b734e2223de73c8bec9db108b58147b7952b284b300289727de0e4773a2b830d702dbb61ffff3991627ac5836fd88a63f558a55b11c1817f0d014cda29038e75e210a575dbc7160b4800734e5f8b88a8b38ac78610464a5eb91c7a59f560b04ce90f169e04f6241a63f0a67bafc9fc711194bfde91c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ada17fd28c8c274fa919dd107e83992202e62b5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000016dea1cea96ec06cfb48d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082183ca10a6334da28b982012b734e2223de73c8bec9db108b58147b7952b284b300289727de0e4773a2b830d702dbb61ffff3991627ac5836fd88a63f558a55b11c1817f0d014cda29038e75e210a575dbc7160b4800734e5f8b88a8b38ac78610464a5eb91c7a59f560b04ce90f169e04f6241a63f0a67bafc9fc711194bfde91c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000016dea1cea96ec06cfb48d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082183ca10a6334da28b982012b734e2223de73c8bec9db108b58147b7952b284b300289727de0e4773a2b830d702dbb61ffff3991627ac5836fd88a63f558a55b11c1817f0d014cda29038e75e210a575dbc7160b4800734e5f8b88a8b38ac78610464a5eb91c7a59f560b04ce90f169e04f6241a63f0a67bafc9fc711194bfde91c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6ada17fd28c8c274fa919dd107e83992202e62b5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005104a5c66f8049e4123e5b1855950b3306a4331d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6ada17fd28c8c274fa919dd107e83992202e62b5"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005104a5c66f8049e4123e5b1855950b3306a4331d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xf3972a7153ff9615beb6eef6d6d7a1d477554ef2"
  fn: "getOwners()(address[])"
  is: ["0x5104a5c66f8049e4123e5b1855950b3306a4331d", "0x0bb5d4e102be08fd94aeca553658935d0208e4c4", "0x51aa7f4efd9a4d4e1086f01eb3bfe74d7f741e68"]
  says: "Safe 0xf3972a71 has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xf3972a7153ff9615beb6eef6d6d7a1d477554ef2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-2
  call: "0x2327a40429cb4cd21c7648eb0493c3770fd30341"
  fn: "getOwners()(address[])"
  is: ["0x5104a5c66f8049e4123e5b1855950b3306a4331d", "0x0bb5d4e102be08fd94aeca553658935d0208e4c4", "0xf3fe88ed47aa7c024c2785dc1b24ed3df8a6011c"]
  says: "Safe 0x2327a404 has two of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x2327a40429cb4cd21c7648eb0493c3770fd30341"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-3
  call: "0xd4b1c82ec1d342cf2876f3d78a911518e9cb836a"
  fn: "getOwners()(address[])"
  is: ["0x5104a5c66f8049e4123e5b1855950b3306a4331d", "0x0bb5d4e102be08fd94aeca553658935d0208e4c4", "0x51aa7f4efd9a4d4e1086f01eb3bfe74d7f741e68"]
  says: "Safe 0xd4b1c82e has three of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0xd4b1c82ec1d342cf2876f3d78a911518e9cb836a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-f3972a71-owner-ecdsa-keys, safe-2327a404-owner-ecdsa-keys, safe-d4b1c82e-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,727,982 sUSDe. Two of the same keys also open three more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6ada17fd28c8c274fa919dd107e83992202e62b5#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sUSDe](https://etherscan.io/address/0x9d39a5de30e57443bff2a8307a4256c8797a3497?a=0x6ada17fd28c8c274fa919dd107e83992202e62b5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x6ada17fd28c8c274fa919dd107e83992202e62b5: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.06 ETH + 4 priced tokens = $2,187,413
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: sUSDe $2.19M.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xf3972a71 (safe-f3972a71-owner-ecdsa-keys); 0x2327a404 (safe-2327a404-owner-ecdsa-keys); 0xd4b1c82e (safe-d4b1c82e-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x0efe6928 ($19.8M), 0x675dfd60 ($188k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
