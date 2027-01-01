---
id: safe-62c7d15d-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4426545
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
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  fn: "getOwners()(address[])"
  is: ["0x07499c08287a6cd6514cace69100916c67631dc7", "0x4fe45d7ec4152cc427696ac11c0027be11cdd975", "0xe4a6f42ae8917bdc8ab8fce933b787cb66ecb459"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x07499c08287a6cd6514cace69100916c67631dc7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x4fe45d7ec4152cc427696ac11c0027be11cdd975"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe4a6f42ae8917bdc8ab8fce933b787cb66ecb459"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  fn: "nonce()(uint256)"
  is: 31
  says: "the Safe has run 31 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"]
  is: 2548623839436322437287262
  says: "the Safe holds 2,548,624 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021bb12cd87b836f4b4d5e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820f2b2bc133604d686e81f3b020ab55532e98f53371e90fbd3a46ec6735165e68251be3dc69d3fba065272f1dc1d76c996305b1921cbcb13d180599c01b467eb21b07d8df17ca871e2750321cfd7a0f66c98680296c31f7d33e697403d05c75d6c75d059d4e33a3c53518f86797afbd62d989c15d870a66fb71f7003d149be768c91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021bb12cd87b836f4b4d5e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820f2b2bc133604d686e81f3b020ab55532e98f53371e90fbd3a46ec6735165e68251be3dc69d3fba065272f1dc1d76c996305b1921cbcb13d180599c01b467eb21b07d8df17ca871e2750321cfd7a0f66c98680296c31f7d33e697403d05c75d6c75d059d4e33a3c53518f86797afbd62d989c15d870a66fb71f7003d149be768c91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000021bb12cd87b836f4b4d5e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820f2b2bc133604d686e81f3b020ab55532e98f53371e90fbd3a46ec6735165e68251be3dc69d3fba065272f1dc1d76c996305b1921cbcb13d180599c01b467eb21b07d8df17ca871e2750321cfd7a0f66c98680296c31f7d33e697403d05c75d6c75d059d4e33a3c53518f86797afbd62d989c15d870a66fb71f7003d149be768c91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000007499c08287a6cd6514cace69100916c67631dc7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000007499c08287a6cd6514cace69100916c67631dc7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5"]
  is: 816963910274419797287
  says: "and 817 wstETH"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4084df16e294b7cd96ec68dd60a979610843375a/safe-cards/whose/group-46d3-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d1e9-fd12-726d-a3c5-747e19d1ea67, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2-of-3 Safe on 1.4.1, three plain ECDSA owners, no module or guard, 2,548,624 sUSDS and 817 wstETH match; the 99.9% owners' share supports operator."
  claims: "1e9b79f2bf5041d7b5ad7c5773ea4671b31b666d56e752b739da2c56d65121b6"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,548,624 sUSDS and 817 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x62c7d15dc4268ce173cb9398d3ceb8a22b85d1a5: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $4,426,545
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: sUSDS $2.9M, wstETH $1.6M; $4.4M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x07499c08 paid in $5.6M; the owners took out $758k. One former owner counts as owner. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
