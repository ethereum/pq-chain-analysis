---
id: safe-55d5c8ac-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55d5c8ace3186a14d181f0e3d564ff78992541ab#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1653077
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
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "getOwners()(address[])"
  is: ["0xc92d76e01bd4e7ce25819c94fc6c3aea7b2cd155", "0x8c02ec654e17151aa6c3969638ff8796dab65fb8", "0xf890b7c0bc6fcb7f2a8f19f04197e63b9de024fb", "0x48a63097e1ac123b1f5a8bbffafa4afa8192fab0"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc92d76e01bd4e7ce25819c94fc6c3aea7b2cd155"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8c02ec654e17151aa6c3969638ff8796dab65fb8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf890b7c0bc6fcb7f2a8f19f04197e63b9de024fb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x48a63097e1ac123b1f5a8bbffafa4afa8192fab0"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "nonce()(uint256)"
  is: 3
  says: "the Safe has run 3 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x55d5c8ace3186a14d181f0e3d564ff78992541ab"]
  is: 1601149446117
  says: "the Safe holds 1,601,149 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000174cbf1a7e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c316b489a9d23561db654c409c48976ca73473eb3a6fb6820d0fc4653bb5616af113517b5c612a1d935701a4ff0c0c44e1079a2868e109975a901024f3fdd59a8d1c42abf4176ffbc7a459e97c688180ee77a77b003805d3ae2e4e8ddcffc81d58175ae297091131c2bc10389a2560a7a0e980d724dbd08a174c41ca26a97ac8ba941c8bd2a923528dce448e1fc94bc1604989689166b8e46db1346aff35a44690844270890310e86c17a78dbd55f5f817dac169b914f9b8d1f1218e04ac03544bc85c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x55d5c8ace3186a14d181f0e3d564ff78992541ab":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000174cbf1a7e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c316b489a9d23561db654c409c48976ca73473eb3a6fb6820d0fc4653bb5616af113517b5c612a1d935701a4ff0c0c44e1079a2868e109975a901024f3fdd59a8d1c42abf4176ffbc7a459e97c688180ee77a77b003805d3ae2e4e8ddcffc81d58175ae297091131c2bc10389a2560a7a0e980d724dbd08a174c41ca26a97ac8ba941c8bd2a923528dce448e1fc94bc1604989689166b8e46db1346aff35a44690844270890310e86c17a78dbd55f5f817dac169b914f9b8d1f1218e04ac03544bc85c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000174cbf1a7e50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c316b489a9d23561db654c409c48976ca73473eb3a6fb6820d0fc4653bb5616af113517b5c612a1d935701a4ff0c0c44e1079a2868e109975a901024f3fdd59a8d1c42abf4176ffbc7a459e97c688180ee77a77b003805d3ae2e4e8ddcffc81d58175ae297091131c2bc10389a2560a7a0e980d724dbd08a174c41ca26a97ac8ba941c8bd2a923528dce448e1fc94bc1604989689166b8e46db1346aff35a44690844270890310e86c17a78dbd55f5f817dac169b914f9b8d1f1218e04ac03544bc85c1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x55d5c8ace3186a14d181f0e3d564ff78992541ab":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c92d76e01bd4e7ce25819c94fc6c3aea7b2cd155000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x55d5c8ace3186a14d181f0e3d564ff78992541ab"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c92d76e01bd4e7ce25819c94fc6c3aea7b2cd155000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "getOwners()(address[])"
  is: ["0x175fc685b9adc465195c144492693d808fd6a10d", "0x0b98b719e90fd27a6ac61a80a3005dc61411039f", "0x8c02ec654e17151aa6c3969638ff8796dab65fb8", "0x48a63097e1ac123b1f5a8bbffafa4afa8192fab0", "0xc92d76e01bd4e7ce25819c94fc6c3aea7b2cd155"]
  says: "Safe 0xfe90d435 has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xfe90d43567a1bae1a6d780856d523230eddaf232"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: 3-of-4 Safe, three codeless owners and one 7702-delegated key that still signs via ecrecover; override run sends all USDC with three test keys; swapOwner by self-call; whose mixed (58%)"
  claims: "38278261c55f4a4e8a58a910f604df4f63eb85e61ddf57ad5b096149321fbbce"
related: [gnosissafe-fe90d435-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,601,149 USDC. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x55d5c8ace3186a14d181f0e3d564ff78992541ab#readProxyContract) needs three of its four owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x55d5c8ace3186a14d181f0e3d564ff78992541ab) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x55d5c8ace3186a14d181f0e3d564ff78992541ab: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 34.00 ETH + 2 priced tokens = $1,653,077
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.60M, ETH $52k.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xfe90d435 (gnosissafe-fe90d435-owner-ecdsa-keys), $1.9M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $910k and took out $2k, 0x48a63097 the most. No owner was ever removed. Of what it holds today, about 58% is the owners' by three ways of counting. The rest came from other accounts: the contract 0xee7ae85f paid in $590k and 0x9b9620f1 $100k; nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: confirmed for #7481; the largest outside payer, the contract 0xee7ae85f, now named as the who-paid record lists it.
