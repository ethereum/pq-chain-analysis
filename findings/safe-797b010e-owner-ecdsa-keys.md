---
id: safe-797b010e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  name: "Safe"
  project: spark
  label:
  code: verified
  code_url: https://etherscan.io/address/0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2320153
  whose: operator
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
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  fn: "getOwners()(address[])"
  is: ["0x3126c94c032a1d9be9294cf5be2da99255b00cc8", "0xacd204885e9ea069c1cd3e4b12a75ce478de6f1d", "0x8a714da4cd3ad43442a092227db52860329e0742", "0x52a8305f29f85bec5fa6ee78b87ddd2218d8e12e", "0xf01d0a6f78180c4c9583a848192dd2f250ef4b8f"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3126c94c032a1d9be9294cf5be2da99255b00cc8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xacd204885e9ea069c1cd3e4b12a75ce478de6f1d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x8a714da4cd3ad43442a092227db52860329e0742"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x52a8305f29f85bec5fa6ee78b87ddd2218d8e12e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf01d0a6f78180c4c9583a848192dd2f250ef4b8f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  fn: "nonce()(uint256)"
  is: 23
  says: "the Safe has run 23 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"]
  is: 2320600228605461191774616
  says: "the Safe holds 2,320,600 USDS"
  for: [what, evidence-3]
- id: taken
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001eb67fd8f31b6886cd1980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35e0c35bb75ccd6ca71e22194616f4b3f1ea6607c7f20822bd4289ccb00f003323d6c6f1bc29b5b9f6c13e97be0dcbad3dd37346eeeb42276c6b9264370b22d6b1ccc8b6ddafbb328e878f39f0cf46f824a00531e3797fe2714aac52c7f723aeb6c690562e5306608c95aa34582ad4941f09df3c61a0a9a8f1a6d451e3ecce3b4911b7b668f287ad5e1efcd1404983b885d5e5af873be1afffd3cf0d5fa0ba13aeef60e8da6796684946cfbff0ff5a8cafa784c33343685dc717930b099cdd8fe541c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001eb67fd8f31b6886cd1980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35e0c35bb75ccd6ca71e22194616f4b3f1ea6607c7f20822bd4289ccb00f003323d6c6f1bc29b5b9f6c13e97be0dcbad3dd37346eeeb42276c6b9264370b22d6b1ccc8b6ddafbb328e878f39f0cf46f824a00531e3797fe2714aac52c7f723aeb6c690562e5306608c95aa34582ad4941f09df3c61a0a9a8f1a6d451e3ecce3b4911b7b668f287ad5e1efcd1404983b885d5e5af873be1afffd3cf0d5fa0ba13aeef60e8da6796684946cfbff0ff5a8cafa784c33343685dc717930b099cdd8fe541c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001eb67fd8f31b6886cd1980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35e0c35bb75ccd6ca71e22194616f4b3f1ea6607c7f20822bd4289ccb00f003323d6c6f1bc29b5b9f6c13e97be0dcbad3dd37346eeeb42276c6b9264370b22d6b1ccc8b6ddafbb328e878f39f0cf46f824a00531e3797fe2714aac52c7f723aeb6c690562e5306608c95aa34582ad4941f09df3c61a0a9a8f1a6d451e3ecce3b4911b7b668f287ad5e1efcd1404983b885d5e5af873be1afffd3cf0d5fa0ba13aeef60e8da6796684946cfbff0ff5a8cafa784c33343685dc717930b099cdd8fe541c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003126c94c032a1d9be9294cf5be2da99255b00cc8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003126c94c032a1d9be9294cf5be2da99255b00cc8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/Ethereum.sol#L186"
  says: "Spark's own address registry names this exact address ALM_OPS_MULTISIG_2 (line 186), beside ALM_OPS_MULTISIG 0x2e1b01ad (line 185)"
  for: [project, whose, notes]
- id: funds
  logs: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000002e1b01adabb8d4981863394bea23a1263cbaedfc", "0x000000000000000000000000797b010e0babb493b8dedd6f6ce5cc72778c2bf3"]
  from: 26603140
  to: 26603140
  min: 1
  has: "0000000000000000000000000000000000000000000237d57470466d4f19761b"
  says: "Spark's first operational Safe paid in 2,681,519 USDS"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d257-bc8e-7488-9f6a-606c4a491085, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe needs three of five plain ECDSA owners, ecrecover only checks membership, no module or guard is set, swapOwner lets the owners put a contract signer in place, and the simulation sends the USDS with test keys and is refused with the real owners; the named check confirms Spark's address registry names this Safe ALM_OPS_MULTISIG_2 and its USDS came from ALM_OPS_MULTISIG."
  claims: "2e54987e3523b3d2e47220c04eaeec909f58927fd1d72fb48e3763d2f7074e6b"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,320,600 USDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDS](https://etherscan.io/address/0xdc035d45d973e3ec169d2276ddab16f1e407384f?a=0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,320,153
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDS $2.3M; $2.3M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Spark's own. Spark's address registry names this Safe ALM_OPS_MULTISIG_2. All its USDS came from the Safe the registry names ALM_OPS_MULTISIG, 0x2e1b01ad (named, funds). It buys Spark's token SPK with them and sends it back there. A project's own treasury or budget counts as the operator's (the census on #6753).

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
