---
id: safe-46dce51a-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  name: "Safe"
  project: spark
  label:
  code: verified
  code_url: https://etherscan.io/address/0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2999422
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
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  fn: "getOwners()(address[])"
  is: ["0xfe01e7a26c23caff75f80a846baf745d24b83548", "0xce6101294b77fea202c4f136039f480aa5f6e1ca", "0x6c0f5da508c6f26f5cb00670270bbe39f08e52c8", "0x51a9f9c3485cf88674ef825825076268b7b7ffbc", "0xaca96cc5e4c3db40e069fbe5c7ebeac70defee5e"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xfe01e7a26c23caff75f80a846baf745d24b83548"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xce6101294b77fea202c4f136039f480aa5f6e1ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6c0f5da508c6f26f5cb00670270bbe39f08e52c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x51a9f9c3485cf88674ef825825076268b7b7ffbc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xaca96cc5e4c3db40e069fbe5c7ebeac70defee5e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc20059e0317de91738d13af027dfc4a50781b066"
  fn: "balanceOf(address)(uint256)"
  args: ["0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"]
  is: 600000000000000000000000000
  says: "the Safe holds 600,000,000 SPK"
  for: [what, evidence-3]
- id: taken
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  data: "0x6a761202000000000000000000000000c20059e0317de91738d13af027dfc4a50781b0660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001f04ef12cb04cf158000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ee9d0cdaf6a42b51d914f5ed93f89b83eab815c95762056008d945e9c014335a214516552ec1a8c71912c7c117e1ce93d59db5380e44477b3ddf04bbed66d5711c984e6d31377591a8c3220b3cf2b3ac0a944211f6ba323c297df3042f903c397d79c951b339b26d30c7404fe796a8e2d7c2fbb7f27f05a4eb65026a7b631331951b37ec688f17bca75dfeac4968f55a367cb8b9fc76874105cd9451a0512cc50f624e7c70b38e7eeb85e0506bc76e168ea65846e5fcc515432f30cbc9cfa8ede4de1bf38e182f65dea45569c2ea328b0e4194c0755de9657dcab2fe84bc6108fbb8630a4f93cdfacc558692d1b571f8c64d4c849635e36de84d9751c2cbf107ba74df1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the SPK to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  data: "0x6a761202000000000000000000000000c20059e0317de91738d13af027dfc4a50781b0660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001f04ef12cb04cf158000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ee9d0cdaf6a42b51d914f5ed93f89b83eab815c95762056008d945e9c014335a214516552ec1a8c71912c7c117e1ce93d59db5380e44477b3ddf04bbed66d5711c984e6d31377591a8c3220b3cf2b3ac0a944211f6ba323c297df3042f903c397d79c951b339b26d30c7404fe796a8e2d7c2fbb7f27f05a4eb65026a7b631331951b37ec688f17bca75dfeac4968f55a367cb8b9fc76874105cd9451a0512cc50f624e7c70b38e7eeb85e0506bc76e168ea65846e5fcc515432f30cbc9cfa8ede4de1bf38e182f65dea45569c2ea328b0e4194c0755de9657dcab2fe84bc6108fbb8630a4f93cdfacc558692d1b571f8c64d4c849635e36de84d9751c2cbf107ba74df1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  data: "0x6a761202000000000000000000000000c20059e0317de91738d13af027dfc4a50781b0660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000001f04ef12cb04cf158000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ee9d0cdaf6a42b51d914f5ed93f89b83eab815c95762056008d945e9c014335a214516552ec1a8c71912c7c117e1ce93d59db5380e44477b3ddf04bbed66d5711c984e6d31377591a8c3220b3cf2b3ac0a944211f6ba323c297df3042f903c397d79c951b339b26d30c7404fe796a8e2d7c2fbb7f27f05a4eb65026a7b631331951b37ec688f17bca75dfeac4968f55a367cb8b9fc76874105cd9451a0512cc50f624e7c70b38e7eeb85e0506bc76e168ea65846e5fcc515432f30cbc9cfa8ede4de1bf38e182f65dea45569c2ea328b0e4194c0755de9657dcab2fe84bc6108fbb8630a4f93cdfacc558692d1b571f8c64d4c849635e36de84d9751c2cbf107ba74df1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fe01e7a26c23caff75f80a846baf745d24b83548000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fe01e7a26c23caff75f80a846baf745d24b83548000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/Ethereum.sol#L198-L204"
  says: "Spark's own list of addresses calls this Safe its long-term treasury"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-5, singleton 0x41675c09 (1.4.1), legacy (bytes,bytes) selector, no module or guard; SPK, USDS and MORPHO trace to Spark's own multisigs and proxy; the 600M SPK round trip returns; operator holds."
  claims: "9ed183ff3669a8aacc1518c4aab7bfcd63f478f3c9423169cad5af25fd28b726"
related: []
---

## What happens

This Safe runs any transaction that four of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 600,000,000 SPK.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847#readProxyContract) needs four of its five owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [SPK](https://etherscan.io/address/0xc20059e0317de91738d13af027dfc4a50781b066?a=0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x46dce51a3f4cbea91f3a1bbd48ca5079397d5847: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,999,422
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDS $3.00M. `value.usd` doesn't count SPK $8.95M, MORPHO $3.65M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Three former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x6fe588fd ($9.1M), 0xd216ad9b ($9.1M), 0x92e4629a ($6.7M). Spark's own list of addresses calls this Safe its long-term treasury, and names two of the Safes that paid it, 0x6fe588fd and 0x92e4629a, as its company's and its foundation's (check named). So the money is read as Spark's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
