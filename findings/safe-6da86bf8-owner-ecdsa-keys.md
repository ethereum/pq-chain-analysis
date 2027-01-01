---
id: safe-6da86bf8-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6da86bf835124c5b7665d1010da47ab5ae564e34#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3236755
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
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "getOwners()(address[])"
  is: ["0x911f99ad3f7e1dbee4aa7a1a280cd6845a12444c", "0xb44089d54db121abbc0142363e7d00490149f0ce", "0x3227c9169ac8c7b5df1c5b7927d90df5cf43b1fc", "0xa51297dfbce19372c190e18e6b7261efd0a3363e", "0x5604b568c26c6e4fbe4a6a6f8ed6afa243c36471", "0x11c34d9c67162dd21273e8844c831f7b182026a6"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x911f99ad3f7e1dbee4aa7a1a280cd6845a12444c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb44089d54db121abbc0142363e7d00490149f0ce"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3227c9169ac8c7b5df1c5b7927d90df5cf43b1fc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa51297dfbce19372c190e18e6b7261efd0a3363e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5604b568c26c6e4fbe4a6a6f8ed6afa243c36471"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x11c34d9c67162dd21273e8844c831f7b182026a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "nonce()(uint256)"
  is: 100
  says: "the Safe has run 100 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6da86bf835124c5b7665d1010da47ab5ae564e34"]
  is: 1399949746674035867360
  says: "the Safe holds 1,400 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004be4349d5930003ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822f472125948169022d158a29ff80b003e93781d154e2b734697cd52c60ba8c3d23fcd64de72c30d2dd6cfbf4378d41b1aa4790837fab134c1a1d14f9455c2c461c3bc2fccc71745f1bc33e6ae2046c20a286f5faba6e944e033a13a41a582bb62f268d28561ceb9f9068b4e1dff4e07a55dd5f4572afabb4862526baca9e6945131c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6da86bf835124c5b7665d1010da47ab5ae564e34":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004be4349d5930003ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822f472125948169022d158a29ff80b003e93781d154e2b734697cd52c60ba8c3d23fcd64de72c30d2dd6cfbf4378d41b1aa4790837fab134c1a1d14f9455c2c461c3bc2fccc71745f1bc33e6ae2046c20a286f5faba6e944e033a13a41a582bb62f268d28561ceb9f9068b4e1dff4e07a55dd5f4572afabb4862526baca9e6945131c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004be4349d5930003ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822f472125948169022d158a29ff80b003e93781d154e2b734697cd52c60ba8c3d23fcd64de72c30d2dd6cfbf4378d41b1aa4790837fab134c1a1d14f9455c2c461c3bc2fccc71745f1bc33e6ae2046c20a286f5faba6e944e033a13a41a582bb62f268d28561ceb9f9068b4e1dff4e07a55dd5f4572afabb4862526baca9e6945131c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6da86bf835124c5b7665d1010da47ab5ae564e34":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000911f99ad3f7e1dbee4aa7a1a280cd6845a12444c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6da86bf835124c5b7665d1010da47ab5ae564e34"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000911f99ad3f7e1dbee4aa7a1a280cd6845a12444c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6da86bf835124c5b7665d1010da47ab5ae564e34"]
  is: 568238800000000000000
  says: "and 568 wstETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d23f-23d7-7421-8551-26a0f1546c98, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold on the node: 2-of-6 Safe of ECDSA owners, no module or guard, 1,400 stETH taken by test keys; whose mixed backed by the payer table."
  claims: "4780ba614a7780aa68af2d7949b328b3e335dc4f984b6aeabea8baa111662096"
related: []
---

## What happens

This Safe runs any transaction that two of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,400 stETH and 568 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6da86bf835124c5b7665d1010da47ab5ae564e34#readProxyContract) needs two of its six owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x6da86bf835124c5b7665d1010da47ab5ae564e34) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x6da86bf835124c5b7665d1010da47ab5ae564e34: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 5 priced tokens = $3,236,755
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $2.1M, wstETH $1.1M; $3.2M in all. It owes $0k (aave3 debt). `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x11c34d9c paid in $25k; the owners took out $12k. 0xcacaf09d paid in $3.1M, and gave an owner most of its ETH before that owner ran the Safe. Two former owners count as owners. $15k of the $3.1M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x67959227, so it doesn't count as the owners'. Of what it holds today, 29 to 36% is the owners' by three ways of counting. The rest came out of contracts, such as pools and exchanges, or from other accounts in small sums; nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
