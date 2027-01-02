---
id: safe-55858ec0-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1846432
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
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  fn: "getOwners()(address[])"
  is: ["0x0a7436033421be76bfdc3917e1386fc49bf11ec5", "0x3496a60d2bb556c018efec10263be24ce3a0f117", "0x6dcfb084ac7266d773f1c9fda18debb19d76baaa", "0xab7131bc650e9506c30ecb8e0276b332b202b68d", "0x19a430a99d7d70d1cfd82b8063b4d5924613e5f1"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0a7436033421be76bfdc3917e1386fc49bf11ec5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3496a60d2bb556c018efec10263be24ce3a0f117"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6dcfb084ac7266d773f1c9fda18debb19d76baaa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xab7131bc650e9506c30ecb8e0276b332b202b68d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x19a430a99d7d70d1cfd82b8063b4d5924613e5f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  fn: "nonce()(uint256)"
  is: 442
  says: "the Safe has run 442 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"]
  is: 1010462091783957511345334
  says: "the Safe holds 1,010,462 apyUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  data: "0x6a76120200000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d5f9427f63e6514314b6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fbc47c9590a7da52edbe1f456270a6c1a708c08baa4f0c4cbdc3df2a6b347ef671bcba1dde1195142fcd88afe49153f7a3c5527a9b994fab1949891e535f132d1b2973fa92a49f33f0de3b5a85a0c7864a241f14ecc25baae201b2081ab21a53c14310c8b25bdb0996ecc2ef96afacbc0899d3186772481dec0f4b38482211a38d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the apyUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  data: "0x6a76120200000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d5f9427f63e6514314b6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fbc47c9590a7da52edbe1f456270a6c1a708c08baa4f0c4cbdc3df2a6b347ef671bcba1dde1195142fcd88afe49153f7a3c5527a9b994fab1949891e535f132d1b2973fa92a49f33f0de3b5a85a0c7864a241f14ecc25baae201b2081ab21a53c14310c8b25bdb0996ecc2ef96afacbc0899d3186772481dec0f4b38482211a38d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  data: "0x6a76120200000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d5f9427f63e6514314b6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fbc47c9590a7da52edbe1f456270a6c1a708c08baa4f0c4cbdc3df2a6b347ef671bcba1dde1195142fcd88afe49153f7a3c5527a9b994fab1949891e535f132d1b2973fa92a49f33f0de3b5a85a0c7864a241f14ecc25baae201b2081ab21a53c14310c8b25bdb0996ecc2ef96afacbc0899d3186772481dec0f4b38482211a38d1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000a7436033421be76bfdc3917e1386fc49bf11ec5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000a7436033421be76bfdc3917e1386fc49bf11ec5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-5 Safe, five codeless owners, no module or guard; the override run sends all apyUSD with two test keys and fails one short; swapOwner gated by self-call; whose mixed per record (8-12%)"
  claims: "8c63040fc1460e9595a89d39d744a71316fddfc79551ef0172fb3452b3466bdc"
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,010,462 apyUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [apyUSD](https://etherscan.io/address/0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a?a=0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x55858ec09b82ee2d43fa0d33472242a1a9aa2ee2: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 5 priced tokens = $1,846,432
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: apyUSD $1.49M, cbBTC $221k, CRV $71k, WBTC $39k, RLUSD $24k. `value.usd` doesn't count cvxCRV $12k. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x19a430a9 paid in $188k; the owners took out $186k. No owner was ever removed. Of what it holds today, 8 to 12% is the owners' by three ways of counting. The rest came from other accounts, the most from the contract 0xa9d1e08c ($4.9M by the first count), then 0x0b4c655b ($95k) and 0x699ee12a ($88k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: confirmed for #7481; the largest outside payers now named as the who-paid record lists them, contracts included.
