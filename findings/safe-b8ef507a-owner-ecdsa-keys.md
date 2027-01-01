---
id: safe-b8ef507a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8ef507a308828eb364b79abd6e262899c71af0c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3000645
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
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  fn: "getOwners()(address[])"
  is: ["0x154d9fe8232fb7c1d455eafa73c29f4cb19d5dbc", "0x42f9134e9d3bf7eee1f8a5ac2a4328b059e7468c", "0x25b9c537379cf2cd462ddabf6add7f875c4782b8", "0x9c5db86b30f6a71692990ce7907d51a4dc81f7fd", "0x849672e86899006e88b8d005f6483659f8dc32cc", "0xaea72335e7474fa8ea7aaa80f57093105b9f8173"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x154d9fe8232fb7c1d455eafa73c29f4cb19d5dbc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x42f9134e9d3bf7eee1f8a5ac2a4328b059e7468c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x25b9c537379cf2cd462ddabf6add7f875c4782b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9c5db86b30f6a71692990ce7907d51a4dc81f7fd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x849672e86899006e88b8d005f6483659f8dc32cc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xaea72335e7474fa8ea7aaa80f57093105b9f8173"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  fn: "nonce()(uint256)"
  is: 7
  says: "the Safe has run 7 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb8ef507a308828eb364b79abd6e262899c71af0c"]
  is: 3000000001120
  says: "the Safe holds 3,000,000 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002ba7def34600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34cdf0f488860c0aba7d08a6511f04615a99c49e2270eeca27efd1ac70ad7094866ef88b4b6469819b3b96e191f1b2aecd05b7cfd8703a6f648893d1af4ff4f481cf448cba307504866eca555e07aa24671b0fb469f8ed80e327dfb8f2607aae9b977a1b1597599aaca9128e2f0cf21dd4d9459b1158f052cbefa18ed0a824ed14a1cdd7fc190672d096aa9e19a3870734840a2ae01b3eea639d4dedfbacb3b24e1e709f1a63c17b49ec228d47e3c783005eca1a5c2fa3f0b325e8da963e59efb66601c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8ef507a308828eb364b79abd6e262899c71af0c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002ba7def34600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34cdf0f488860c0aba7d08a6511f04615a99c49e2270eeca27efd1ac70ad7094866ef88b4b6469819b3b96e191f1b2aecd05b7cfd8703a6f648893d1af4ff4f481cf448cba307504866eca555e07aa24671b0fb469f8ed80e327dfb8f2607aae9b977a1b1597599aaca9128e2f0cf21dd4d9459b1158f052cbefa18ed0a824ed14a1cdd7fc190672d096aa9e19a3870734840a2ae01b3eea639d4dedfbacb3b24e1e709f1a63c17b49ec228d47e3c783005eca1a5c2fa3f0b325e8da963e59efb66601c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002ba7def34600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c34cdf0f488860c0aba7d08a6511f04615a99c49e2270eeca27efd1ac70ad7094866ef88b4b6469819b3b96e191f1b2aecd05b7cfd8703a6f648893d1af4ff4f481cf448cba307504866eca555e07aa24671b0fb469f8ed80e327dfb8f2607aae9b977a1b1597599aaca9128e2f0cf21dd4d9459b1158f052cbefa18ed0a824ed14a1cdd7fc190672d096aa9e19a3870734840a2ae01b3eea639d4dedfbacb3b24e1e709f1a63c17b49ec228d47e3c783005eca1a5c2fa3f0b325e8da963e59efb66601c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb8ef507a308828eb364b79abd6e262899c71af0c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000154d9fe8232fb7c1d455eafa73c29f4cb19d5dbc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb8ef507a308828eb364b79abd6e262899c71af0c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000154d9fe8232fb7c1d455eafa73c29f4cb19d5dbc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-6 on singleton 0x41675c09 (1.4.1): (bytes,bytes) fits; no module or guard; five current owner keys have signed on chain; record gives 38.3/66.5/38.3%, so mixed holds; $3.0M USDC read."
  claims: "5d124df0f8c7757c0dea18c3f0e32b5115a2834cac1e13dccd7d8789824776f0"
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,000,000 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb8ef507a308828eb364b79abd6e262899c71af0c#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xb8ef507a308828eb364b79abd6e262899c71af0c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0xb8ef507a308828eb364b79abd6e262899c71af0c: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.92 ETH + 1 priced token = $3,000,645
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $3.0M, ETH $1k; $3.0M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xacc46d8f paid in $2.0M, and gave an owner most of its ETH before that owner ran the Safe. One former owner counts as owner. $10k of the $2.0M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x49e13cc2, so it doesn't count as the owners'. Of what it holds today, 38 to 66% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x8988530e ($2.2M), 0xcf56dd84 ($541k), 0x88e2e409 ($300k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
