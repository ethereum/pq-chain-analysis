---
id: safe-371f99e9-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6076843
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
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  fn: "getOwners()(address[])"
  is: ["0x13677fb7b60d607f7d84eeb2224ab6e66f48eeaf", "0xa5e0787d9dab3ff5ba6b6be8454cc7e4c6c58126", "0xb2ba1ce352d0f7f86fdeb9722312dd92ed717031", "0xaca0fed558e57f95c5a831f30feaa0455d2bbe63", "0xa12fce5077747fdc4f563573cd3be41a9e0427d8", "0x2d8372120466050875bcd881ada35192d29901f3", "0x1fb65541bf707a3bab76dac3bdfc24ad54df2b3c"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x13677fb7b60d607f7d84eeb2224ab6e66f48eeaf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa5e0787d9dab3ff5ba6b6be8454cc7e4c6c58126"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb2ba1ce352d0f7f86fdeb9722312dd92ed717031"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xaca0fed558e57f95c5a831f30feaa0455d2bbe63"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa12fce5077747fdc4f563573cd3be41a9e0427d8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x2d8372120466050875bcd881ada35192d29901f3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x1fb65541bf707a3bab76dac3bdfc24ad54df2b3c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"]
  is: 4301050299092
  says: "the Safe holds 4,301,050 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003e96a9342d4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104388368e1286fbbf95d23578b5f4d90a82f49f3c5f439c56cd1e2184ce87a6aa71cbef58258f22e00ce077d492b67c8444087be1eae6781c206c9dca701c05ae71ce1e0ee80fc528b7028958c9132e651dfec48b7c5f7cb8a4a50775f3d64d2a37d77288038bcfb17b27df54645ae5158fbc3aa18cd927dc959f0fcd7ff1e4fa8db1c32b4dbd2aedc122d9cac4aad88cec36eade991c35bf13a4c210afbf22d5c417a190cdb64f7cdbb3018e40ab4709bcfebc90cedb19c5e39ba955fc587392ec6631be8cdb65501fcade8c061caf0d320d3ecbf15c2b87758507bb65e48fba48730d31e24a5555f7e7955c413fc644b0cf7504afe740bd0bbc586bb86e2439783d92c1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003e96a9342d4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104388368e1286fbbf95d23578b5f4d90a82f49f3c5f439c56cd1e2184ce87a6aa71cbef58258f22e00ce077d492b67c8444087be1eae6781c206c9dca701c05ae71ce1e0ee80fc528b7028958c9132e651dfec48b7c5f7cb8a4a50775f3d64d2a37d77288038bcfb17b27df54645ae5158fbc3aa18cd927dc959f0fcd7ff1e4fa8db1c32b4dbd2aedc122d9cac4aad88cec36eade991c35bf13a4c210afbf22d5c417a190cdb64f7cdbb3018e40ab4709bcfebc90cedb19c5e39ba955fc587392ec6631be8cdb65501fcade8c061caf0d320d3ecbf15c2b87758507bb65e48fba48730d31e24a5555f7e7955c413fc644b0cf7504afe740bd0bbc586bb86e2439783d92c1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003e96a9342d4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104388368e1286fbbf95d23578b5f4d90a82f49f3c5f439c56cd1e2184ce87a6aa71cbef58258f22e00ce077d492b67c8444087be1eae6781c206c9dca701c05ae71ce1e0ee80fc528b7028958c9132e651dfec48b7c5f7cb8a4a50775f3d64d2a37d77288038bcfb17b27df54645ae5158fbc3aa18cd927dc959f0fcd7ff1e4fa8db1c32b4dbd2aedc122d9cac4aad88cec36eade991c35bf13a4c210afbf22d5c417a190cdb64f7cdbb3018e40ab4709bcfebc90cedb19c5e39ba955fc587392ec6631be8cdb65501fcade8c061caf0d320d3ecbf15c2b87758507bb65e48fba48730d31e24a5555f7e7955c413fc644b0cf7504afe740bd0bbc586bb86e2439783d92c1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000013677fb7b60d607f7d84eeb2224ab6e66f48eeaf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000013677fb7b60d607f7d84eeb2224ab6e66f48eeaf000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 4,301,050 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x371f99e9cf6c83a2d7c4554f356f1e4e596f683d: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $6,076,843
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDT $4.30M, USDC $1.78M. `value.usd` doesn't count OUSG $5k. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x0d070796 ($2.5M), 0x7a2fd912 ($1.3M), 0xca6ae701 ($50k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
