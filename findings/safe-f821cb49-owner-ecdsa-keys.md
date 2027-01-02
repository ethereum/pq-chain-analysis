---
id: safe-f821cb49-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8796193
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
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  fn: "getOwners()(address[])"
  is: ["0x6736bdd5c1f35a2da47e59e9c79571ce9acb10ee", "0xf9dc8ebd8d552e13631b25dba5c188cb400ade50", "0x7b708e25aee108bdcfbc92b4ed7e8fa61c7836cb", "0x9d66fce4c85eaa3f4b5c1d4732c8fc6394cf704e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6736bdd5c1f35a2da47e59e9c79571ce9acb10ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf9dc8ebd8d552e13631b25dba5c188cb400ade50"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7b708e25aee108bdcfbc92b4ed7e8fa61c7836cb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9d66fce4c85eaa3f4b5c1d4732c8fc6394cf704e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  fn: "nonce()(uint256)"
  is: 84
  says: "the Safe has run 84 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"]
  is: 4885234310764
  says: "the Safe holds 4,885,234 aEthEURC"
  for: [what, evidence-3]
- id: taken
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  data: "0x6a761202000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004716ea7de6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f40106c46eee1bc467c9df1010b722fcbe8f8585107ec2799f54570db97c20d07c473ad91e2d2d5a6ce172263d7d56ea04a2314c520ba8fa5c7e9fe3d39124881b5c1bc7f96beb1d0a79e2fb7861264dd01cc1d420338d79ce0f3f93b5b18cc4350e722ac05ceffd192dd3e7fc50757b08b885ba77dddb60d6f01d0e7226c01da21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthEURC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  data: "0x6a761202000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004716ea7de6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f40106c46eee1bc467c9df1010b722fcbe8f8585107ec2799f54570db97c20d07c473ad91e2d2d5a6ce172263d7d56ea04a2314c520ba8fa5c7e9fe3d39124881b5c1bc7f96beb1d0a79e2fb7861264dd01cc1d420338d79ce0f3f93b5b18cc4350e722ac05ceffd192dd3e7fc50757b08b885ba77dddb60d6f01d0e7226c01da21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  data: "0x6a761202000000000000000000000000aa6e91c82942aeae040303bf96c15a6dbcb82ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000004716ea7de6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f40106c46eee1bc467c9df1010b722fcbe8f8585107ec2799f54570db97c20d07c473ad91e2d2d5a6ce172263d7d56ea04a2314c520ba8fa5c7e9fe3d39124881b5c1bc7f96beb1d0a79e2fb7861264dd01cc1d420338d79ce0f3f93b5b18cc4350e722ac05ceffd192dd3e7fc50757b08b885ba77dddb60d6f01d0e7226c01da21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006736bdd5c1f35a2da47e59e9c79571ce9acb10ee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006736bdd5c1f35a2da47e59e9c79571ce9acb10ee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"]
  is: 1877329719800963706034
  says: "the Safe holds 1,877 aEthwstETH"
  for: [what, notes]
- id: taken-2
  call: "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000065c52ef9a3cc0eacb2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082caf45b75c30a893401af031cf9acd8e589bc9b8c4186d2886e5a3e8758aa673a02bcede914ddfc77805c5afd5686d2574af205aef2904f6a6bd317adf3b35dc61b43eb84549c8439730999422c09b9b1b94317873d3ded3af5ab379be302faeb330ac9be48fb63386b20196480fa7d62a1ad9201957eb8cfa508e3ff365248e9711c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,877 aEthwstETH to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "8157d68c053be08d1f23c5260048a19dd7c1adf14619fa0f30f2a450f1927044"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "5f8d16a6c7faf2efa4fd33bede506d50a2c7aa682dc49161a7332a152cbe0780"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: Safe 1.4.1 proxy, 2-of-4 plain ECDSA owners, no modules or guard, 4,885,234 aEthEURC and 1,877 aEthwstETH held; test keys move them."
  claims: "16bbde70bc1c359b1b679ac94db5a61d3e06c52d043cffd000443a4f148b2435"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $8,796,193 (was $10), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "b64f247fc7997c2614dfbf3fa216d4e3ae373a4a0a8eaef656ba21a05e23a3b9"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,885,234 aEthEURC and 1,877 aEthwstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthEURC](https://etherscan.io/address/0xaa6e91c82942aeae040303bf96c15a6dbcb82ca0?a=0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xf821cb496e8bb0e175c9f23ac0b1ccca58d3101e: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $8,796,193, of it $8,796,183 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,885,234 aEthEURC ($5.2M), 1,877 aEthwstETH ($3.6M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, not re-run here. It covers every transfer of ETH and of about 280 priced tokens into or out of the Safe, matched by full address and counted once by transaction hash and log index at the block's prices, and what a protocol paid straight to an owner in the Safe's own transactions. The owners' accounts paid in $4.0M and took out nothing. Other accounts left $17.0M, the largest 0xe0af41de with $5.2M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` figures counted again by full address and with about 280 tokens (#6709); `mixed` holds.
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
