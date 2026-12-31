---
id: safe-38afc3aa-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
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
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  fn: "getOwners()(address[])"
  is: ["0xb9e913157fb2aa18175982fb7792316999dc49de", "0x82362918071ec32823cd0144257663f52f022b47", "0xa832e7afb91c8083d42474faaf05f9abfaf8abf8", "0x10f97841d3232bfbc62bc07e258e7c3ef129ae03", "0x382547a89309e686c69d1a578d649e508b4e1e33"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb9e913157fb2aa18175982fb7792316999dc49de"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x82362918071ec32823cd0144257663f52f022b47"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa832e7afb91c8083d42474faaf05f9abfaf8abf8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x10f97841d3232bfbc62bc07e258e7c3ef129ae03"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x382547a89309e686c69d1a578d649e508b4e1e33"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  fn: "nonce()(uint256)"
  is: 660
  says: "the Safe has run 660 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1265a81d42d513df40d0031f8f2e1346954d665a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"]
  is: 1678293068732890534780
  says: "the Safe holds 1,678 MC.eUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  data: "0x6a7612020000000000000000000000001265a81d42d513df40d0031f8f2e1346954d665a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005afafebe08e82ed37c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822699f2600d1687a7b81b14a323bfe96fe17e2211cdb38bd89530c7a34637d3b64645bcec6656a78fea9f46cac18480dbf7cb3aa397eba48402d6aadcfc851cec1bc53b37c167b4eae881d56d1260550a4ae7a706bd1d75d9fda3c13cf6546a581b006bf7ef0cfa5f91e76233b8d52d0ca2c5a566737d8c7765351f9438ab9db8771b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the MC.eUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  data: "0x6a7612020000000000000000000000001265a81d42d513df40d0031f8f2e1346954d665a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005afafebe08e82ed37c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822699f2600d1687a7b81b14a323bfe96fe17e2211cdb38bd89530c7a34637d3b64645bcec6656a78fea9f46cac18480dbf7cb3aa397eba48402d6aadcfc851cec1bc53b37c167b4eae881d56d1260550a4ae7a706bd1d75d9fda3c13cf6546a581b006bf7ef0cfa5f91e76233b8d52d0ca2c5a566737d8c7765351f9438ab9db8771b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  data: "0x6a7612020000000000000000000000001265a81d42d513df40d0031f8f2e1346954d665a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005afafebe08e82ed37c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822699f2600d1687a7b81b14a323bfe96fe17e2211cdb38bd89530c7a34637d3b64645bcec6656a78fea9f46cac18480dbf7cb3aa397eba48402d6aadcfc851cec1bc53b37c167b4eae881d56d1260550a4ae7a706bd1d75d9fda3c13cf6546a581b006bf7ef0cfa5f91e76233b8d52d0ca2c5a566737d8c7765351f9438ab9db8771b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b9e913157fb2aa18175982fb7792316999dc49de000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b9e913157fb2aa18175982fb7792316999dc49de000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-5 Safe, five plain-key owners; two test keys send all 1,678 MC.eUSDC, refused with real owners and one key short; no module or guard; mixed whose stated."
  claims: "cc135259a00e05d3a08248420d167fae5c7bf02c32905fef084ef72cfa007001"
related: []
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,678 MC.eUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [MC.eUSDC](https://etherscan.io/address/0x1265a81d42d513df40d0031f8f2e1346954d665a?a=0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,433,317 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in nothing and took out $10k. 0x39cba2e8 left $34k, and it had sent ETH to an owner who then ran the Safe. Other accounts left $7.8M, the largest tokens supplied for it by 0x044b5180 with $1.1M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
