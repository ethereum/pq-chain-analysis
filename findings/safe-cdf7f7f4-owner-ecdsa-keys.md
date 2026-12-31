---
id: safe-cdf7f7f4-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 22330991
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc65234606924b2cf833dc91d87f25480bc2cb541"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run 1 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"]
  is: 12345678028368
  says: "the Safe holds 12,345,678 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000b3a73c0de50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082680d155be38b7882e75af0bbed9eb601f0c2deb1e06e4b77ec898cf1050305bb7f54afcbdaf2022006b2881ddd726e031b2e6f2e992424afe9b14e44f8bc2a0a1cb7425504b7e5921b99634a0fc59dd4e9bad2905068653c54873739a50ba0cbfc5bc0347ca6dcad46d12274e1a92f95ae593d62fd38b181e348b7e9039ae427671b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000b3a73c0de50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082680d155be38b7882e75af0bbed9eb601f0c2deb1e06e4b77ec898cf1050305bb7f54afcbdaf2022006b2881ddd726e031b2e6f2e992424afe9b14e44f8bc2a0a1cb7425504b7e5921b99634a0fc59dd4e9bad2905068653c54873739a50ba0cbfc5bc0347ca6dcad46d12274e1a92f95ae593d62fd38b181e348b7e9039ae427671b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000b3a73c0de50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082680d155be38b7882e75af0bbed9eb601f0c2deb1e06e4b77ec898cf1050305bb7f54afcbdaf2022006b2881ddd726e031b2e6f2e992424afe9b14e44f8bc2a0a1cb7425504b7e5921b99634a0fc59dd4e9bad2905068653c54873739a50ba0cbfc5bc0347ca6dcad46d12274e1a92f95ae593d62fd38b181e348b7e9039ae427671b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c65234606924b2cf833dc91d87f25480bc2cb541000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c65234606924b2cf833dc91d87f25480bc2cb541000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "Safe 0xb6a0af3f has 3 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-2
  call: "0x990bc09130b9006523e97aadc1f8406aedad35d9"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "Safe 0x990bc091 has 3 of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x990bc09130b9006523e97aadc1f8406aedad35d9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-3
  call: "0x888e47c0b79e145c04853d61b7cab0f5e559a0b2"
  fn: "getOwners()(address[])"
  is: ["0xc65234606924b2cf833dc91d87f25480bc2cb541", "0xfce8967553ef5cb58d4a9ce399126a908a1cfa73", "0x87432165ef7ee53c60219f6793aa74fa0d6e1d09"]
  says: "Safe 0x888e47c0 has 3 of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x888e47c0b79e145c04853d61b7cab0f5e559a0b2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb6a0af3f5d1c4682e2179e5224d19020b4e357a7"]
  is: 13087045370001
  says: "what 0xb6a0af3f holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-2-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x990bc09130b9006523e97aadc1f8406aedad35d9"]
  is: 12195881021250
  says: "what 0x990bc091 holds in USDT, the group's largest holding"
  for: [what, notes]
- id: shared-3-holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x888e47c0b79e145c04853d61b7cab0f5e559a0b2"]
  is: 12145577030688
  says: "what 0x888e47c0 holds in USDT, the group's largest holding"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the 2-of-3 Safe checks owner ECDSA signatures by ecrecover with only an owner-membership check, has no module or guard, holds the stated USDT and USDC, and its owners can swap in contract signers through swapOwner. The whole-life reading in ### Checks supports whose: operator."
  claims: "e4e7ff01144ecafde70c92c157ea470ec83c7b11e216814b47014041c61bfbef"
related: [safe-b6a0af3f-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 12,345,678 USDT. Two of the same keys also open three more Safes; the four hold about $60 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xcdf7f7f4b6b9ac3bd8da849296131b431fe51c77: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $22,330,991
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $12,333,456, USDC worth $9,997,536.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0xb6a0af3f $13.1M, 0x990bc091 $12.2M, 0x888e47c0 $12.1M. With this one's $22.3M, $59.7M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. 0x810a04c3 left $22.3M, and it had sent ETH to an owner who then ran the Safe. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
