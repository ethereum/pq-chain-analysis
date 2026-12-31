---
id: safe-237a398c-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x237a398ce090e8f64df9351821f7a1b24cb734b2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 230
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
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "getOwners()(address[])"
  is: ["0xddbdc4a3af9daa4005c039be8329c1f03f01edb9", "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8", "0x01c6d1f320b88d55dbeb9642746f6ea60ad09c61", "0x6e89a4fd8597589ad5ccb6bf2f55740dff3ac9af", "0xe3dd76b6464ea46b8942c0b4fab7a4920dac25b8", "0xf4dfcd61c36fc3ac374e52206c43253e14c2ffe2"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xddbdc4a3af9daa4005c039be8329c1f03f01edb9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x88ccc376a3b2fc0582c1fb4a09f6bb8967b537f8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x01c6d1f320b88d55dbeb9642746f6ea60ad09c61"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x6e89a4fd8597589ad5ccb6bf2f55740dff3ac9af"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe3dd76b6464ea46b8942c0b4fab7a4920dac25b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xf4dfcd61c36fc3ac374e52206c43253e14c2ffe2"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "nonce()(uint256)"
  is: 216
  says: "the Safe has run 216 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x237a398ce090e8f64df9351821f7a1b24cb734b2"]
  is: 804682433379435846646
  says: "the Safe holds 805 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000ba1ec57f02f857ee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e15b8dd6c7efc6bb9985d1c58a94ecd2b1229b8345647571de1a5831f9faf1dd14b5da2e71b285e44df351908e004ec91d27039255917d473f781214381827951ba7df70a1209ddbd9a5ef652becc16d5a574d5adf4134c2d0127728e9e99b56ee0c12d91518f0afd57ffcaca8fdfca87772bef900b24a815de20eb4da070b6f251b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x237a398ce090e8f64df9351821f7a1b24cb734b2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 13.41 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000ba1ec57f02f857ee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e15b8dd6c7efc6bb9985d1c58a94ecd2b1229b8345647571de1a5831f9faf1dd14b5da2e71b285e44df351908e004ec91d27039255917d473f781214381827951ba7df70a1209ddbd9a5ef652becc16d5a574d5adf4134c2d0127728e9e99b56ee0c12d91518f0afd57ffcaca8fdfca87772bef900b24a815de20eb4da070b6f251b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000ba1ec57f02f857ee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e15b8dd6c7efc6bb9985d1c58a94ecd2b1229b8345647571de1a5831f9faf1dd14b5da2e71b285e44df351908e004ec91d27039255917d473f781214381827951ba7df70a1209ddbd9a5ef652becc16d5a574d5adf4134c2d0127728e9e99b56ee0c12d91518f0afd57ffcaca8fdfca87772bef900b24a815de20eb4da070b6f251b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x237a398ce090e8f64df9351821f7a1b24cb734b2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ddbdc4a3af9daa4005c039be8329c1f03f01edb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ddbdc4a3af9daa4005c039be8329c1f03f01edb9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x237a398ce090e8f64df9351821f7a1b24cb734b2"]
  is: [19761205151194, 18211110346724, 166810443886, 9500, 9300, 1030862178978087653]
  says: "Aave counts $0.2M of this Safe's deposits and $0.2M of its debt"
  for: [what, justification, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x237a398ce090e8f64df9351821f7a1b24cb734b2"]
  is: [154615232478939, 139080477265476, 3165536615148, 9300, 9200, 1033877428612380699]
  says: "Spark counts $1.5M of this Safe's deposits and $1.4M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e"
  fn: "ownerOf(uint256)(address)"
  args: [474674]
  is: "0x237a398ce090e8f64df9351821f7a1b24cb734b2"
  says: "the Safe owns Uniswap position 474674, its largest"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-026d-729e-9161-e7b375f65507, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: two forged owner keys meet the 2-of-6 threshold, the owners can swap in signer contracts, and whose is mixed from the corrected whole-life reading."
  claims: "bcd85b03a33977fd8de9fa1dd8766c33d3045444dedc684b8b7c8fa7590b58da"
related: []
---

## What happens

This Safe runs any transaction that two of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 805 spwstETH and Uniswap positions worth $1.1M, less the $1.4M it owes Spark and $0.2M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x237a398ce090e8f64df9351821f7a1b24cb734b2#readProxyContract) needs two of its six owners; two of them carry an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send 13.41 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0x237a398ce090e8f64df9351821f7a1b24cb734b2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x237a398ce090e8f64df9351821f7a1b24cb734b2: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.09 ETH + 5 priced tokens = $230
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 805 spwstETH ($1.5M), Uniswap positions worth $1.1M ($1.1M), 103 aEthwstETH ($0.2M). It owes $1.4M to Spark and $0.2M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The Uniswap backs the debt: in the runs none of it could leave before some of the debt is repaid.
- Aave counts $0.2M of deposits against $0.2M of debt, so $0.0M there is the Safe's own.
- Spark counts $1.5M of deposits against $1.4M of debt, so $0.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $4.7M and took out $3.9M. Other accounts left $462k, the largest 0x5f4cfc9d with $307k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` left open again: other accounts paid in too, or the payments cited no longer cover the balance after what left (#6709).
- 2026-12-31: `whose` changed from open to mixed: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
