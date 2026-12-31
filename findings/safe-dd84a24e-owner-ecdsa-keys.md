---
id: safe-dd84a24e-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdd84a24eedde63f10ec3e928f1c8302a47538b6b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 77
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
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  fn: "getOwners()(address[])"
  is: ["0x349bb895db64f74ab9788693a16ee03776195504", "0xaa10a4d3fc764f8d0a7ce9e2adf54aa4d36251c7", "0xe34a3fb26b3121f4e68be89ea553bac2149f975d"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x349bb895db64f74ab9788693a16ee03776195504"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xaa10a4d3fc764f8d0a7ce9e2adf54aa4d36251c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe34a3fb26b3121f4e68be89ea553bac2149f975d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  fn: "nonce()(uint256)"
  is: 272
  says: "the Safe has run 272 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x866c6c6627303be103814150fc0e886be5d9ea83"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"]
  is: 4999998500000
  says: "the Safe holds 4,999,998 preNUSD"
  for: [what, evidence-3]
- id: taken
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  data: "0x6a761202000000000000000000000000866c6c6627303be103814150fc0e886be5d9ea830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000048c27226ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419d1c2df2e0a0d687ca06cfbeb0a6151bd82cb50a346d0adfa9c47be7f4da6f886b5985ada08e9eaf5de4bb19d5d72764417ae54f6487e6a5cb867c9beda94a6a1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the preNUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  data: "0x6a761202000000000000000000000000866c6c6627303be103814150fc0e886be5d9ea830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000048c27226ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419d1c2df2e0a0d687ca06cfbeb0a6151bd82cb50a346d0adfa9c47be7f4da6f886b5985ada08e9eaf5de4bb19d5d72764417ae54f6487e6a5cb867c9beda94a6a1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000349bb895db64f74ab9788693a16ee03776195504000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdd84a24eedde63f10ec3e928f1c8302a47538b6b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000349bb895db64f74ab9788693a16ee03776195504000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  note: "tools/verify_card.py, another model, from --prepare: 1-of-3 Safe, three plain-key owners; one test key sends all 4,999,998 preNUSD, refused with real owners; no module or guard; mixed whose stated."
  claims: "bc23656f4494d52f5f41a53a2459100768525a8e284c5cb3216686d19d3bf809"
related: []
---

## What happens

This Safe runs any transaction that one of its three owners signs. All three owners are ECDSA keys. A quantum attacker who derives one of them can take all it holds, above all 4,999,998 preNUSD.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdd84a24eedde63f10ec3e928f1c8302a47538b6b#readProxyContract) needs one of its three owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send all its [preNUSD](https://etherscan.io/address/0x866c6c6627303be103814150fc0e886be5d9ea83?a=0xdd84a24eedde63f10ec3e928f1c8302a47538b6b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xdd84a24eedde63f10ec3e928f1c8302a47538b6b: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.05 ETH + 4 priced tokens = $77
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $2,969,723 at the block, by those protocols' own prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0x4352cc84 left $32.8M, and it had sent ETH to an owner who then ran the Safe. Other accounts left $7.1M, the largest 0x28355886 with $1.5M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
