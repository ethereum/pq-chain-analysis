---
id: safe-7be29fdd-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4422902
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
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "getOwners()(address[])"
  is: ["0x7907e88eadeb927c372960ad92f412e24f6497ee", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xc5509018919828d2d64175e2ef25ed1f303445f9"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7907e88eadeb927c372960ad92f412e24f6497ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x95cedc6cae970e28c400ca280ba7e19d40f13be9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xc5509018919828d2d64175e2ef25ed1f303445f9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "nonce()(uint256)"
  is: 371
  says: "the Safe has run 371 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"]
  is: 2624146295860899162244
  says: "the Safe holds 2,624 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008e415870c3360128840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c384c32c8e1a1570447ce40ebd55212c3ac1a9242646cb89114c9853ec3c132c462ce424e427454bd3057aaa006d6ebd6aa75a87980539ba850217694876b03b3a1b8b95107d5fc8b9b194892fefee27a33bbd6cdc02be5329efba25a59975758e783fe8292bc12ea4f94de14550e2f8a712822ab945c2e78e4a294c86b63549c9061c739cfb922a1456b7a8bcf9315daf94d73fcbc2fa603d8c32fe2359c7e12377f83218a793a9cc72c01c8bdb9e7f1a8d7ea317e36fb01384efee8d66a6ba1441331c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008e415870c3360128840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c384c32c8e1a1570447ce40ebd55212c3ac1a9242646cb89114c9853ec3c132c462ce424e427454bd3057aaa006d6ebd6aa75a87980539ba850217694876b03b3a1b8b95107d5fc8b9b194892fefee27a33bbd6cdc02be5329efba25a59975758e783fe8292bc12ea4f94de14550e2f8a712822ab945c2e78e4a294c86b63549c9061c739cfb922a1456b7a8bcf9315daf94d73fcbc2fa603d8c32fe2359c7e12377f83218a793a9cc72c01c8bdb9e7f1a8d7ea317e36fb01384efee8d66a6ba1441331c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008e415870c3360128840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c384c32c8e1a1570447ce40ebd55212c3ac1a9242646cb89114c9853ec3c132c462ce424e427454bd3057aaa006d6ebd6aa75a87980539ba850217694876b03b3a1b8b95107d5fc8b9b194892fefee27a33bbd6cdc02be5329efba25a59975758e783fe8292bc12ea4f94de14550e2f8a712822ab945c2e78e4a294c86b63549c9061c739cfb922a1456b7a8bcf9315daf94d73fcbc2fa603d8c32fe2359c7e12377f83218a793a9cc72c01c8bdb9e7f1a8d7ea317e36fb01384efee8d66a6ba1441331c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007907e88eadeb927c372960ad92f412e24f6497ee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007907e88eadeb927c372960ad92f412e24f6497ee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  fn: "getOwners()(address[])"
  is: ["0xb38d24ef7234118adfaf663c6cd690520144c72c", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x7907e88eadeb927c372960ad92f412e24f6497ee", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"]
  says: "Safe 0x30a5066b has 5 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x30a5066b2c6efa86e48bb304172debbdb83fe01c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-2
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getOwners()(address[])"
  is: ["0xb2edbefc5571a4b8189b81ee93966278aca60e36", "0x368e10c83440f3d1e14bfb8a6af363473b963915", "0x95cedc6cae970e28c400ca280ba7e19d40f13be9", "0x6f931388cd80d38c1d6dddfe6795c25bc544b40e", "0xfd33b35e5720fcf1be15c5b8fe6faa8adc508a06", "0x3ac6cb2ccfd8c8aae3ba31d7ed44c20d241b16a4"]
  says: "Safe 0x7dc3b586 has 4 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs 3 of them"
  for: [what, notes]
- id: shared-2-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7dc3b586d4f3df925a707cd4ffa7c8f4c74c7498"]
  is: 5145033994372
  says: "what 0x7dc3b586 holds in USDC, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4084df16e294b7cd96ec68dd60a979610843375a/safe-cards/whose/group-46d3-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-30a5066b-staked-eth-owner-keys, safe-7dc3b586-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,624 stETH. Three of the same keys also open two more Safes; the three hold about $16 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 254.47 ETH + 8 priced tokens = $4,422,902
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: stETH $4.0M, ETH $392k, ENS $111k, SNT $86k, uniswap3 WETH $6k, wstETH $5k, DAI $3k; $4.6M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out ENS ($111k), SNT ($86k).
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x30a5066b $540k, 0x7dc3b586 $11.2M. With this one's $4.6M, $16.4M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x6f931388 paid in $56k; the owners took out nothing. 0x0eab74d4 paid in $12.8M, and gave an owner most of its ETH before that owner ran the Safe. 0xdc8cbace paid in $407k, and gave an owner most of its ETH before that owner ran the Safe. Seven former owners count as owners. 0x5b0be18c, a Safe under the same owners, paid in $752k; where that came from isn't read, so it doesn't count as theirs. Of what it holds today, 0 to 1% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x21a31ee1 ($16.3M), 0xdfd5293d ($9.0M), 0xddfabcdc ($2.3M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
