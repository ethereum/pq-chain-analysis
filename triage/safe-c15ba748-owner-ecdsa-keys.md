---
id: safe-c15ba748-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc15ba74898532e6c9694fe1994772f544f69bfab#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2260398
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
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  fn: "getOwners()(address[])"
  is: ["0x9d7694627fff8bc7dacc43f57a62c5a2485511ef", "0x6709e50b984026699bae5e2f936e1990c4969ff5", "0x9ba552dcf3d641795786fba37a52b0b27a0c061c", "0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d", "0x691c2ef68e25e620fa6cade2728f6ae34f37aad2"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9d7694627fff8bc7dacc43f57a62c5a2485511ef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6709e50b984026699bae5e2f936e1990c4969ff5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9ba552dcf3d641795786fba37a52b0b27a0c061c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x691c2ef68e25e620fa6cade2728f6ae34f37aad2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  fn: "nonce()(uint256)"
  is: 130
  says: "the Safe has run 130 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc15ba74898532e6c9694fe1994772f544f69bfab"]
  is: 2245050284506
  says: "the Safe holds 2,245,050 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000020ab76cb9da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31d05e364a9dd1d10d891695912e65fe6a83fc011ea83df85b67d9fcd8d985f060175ea7dc21c523b47d3c9eeb121b22a8c17d549eec03aca8f8aea719da46f521c05d6014984582653c3820f0d33f79fbb523da72d8b79c20c22ae625e2fd1309530342acbadef0e84620e9d5ca47e113a3a5fe8693bbd73b5f4e5d3f37fbbc5561b834fa38201799b9fab8ebda1ad87bef3b7fe2d07cf3690827663cd8798c5c3e55eadd9af14f47ec8a988dc9bb14e19b0bf2e3dc4ddd29d3ebbd86be1d43c58431b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc15ba74898532e6c9694fe1994772f544f69bfab":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000020ab76cb9da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31d05e364a9dd1d10d891695912e65fe6a83fc011ea83df85b67d9fcd8d985f060175ea7dc21c523b47d3c9eeb121b22a8c17d549eec03aca8f8aea719da46f521c05d6014984582653c3820f0d33f79fbb523da72d8b79c20c22ae625e2fd1309530342acbadef0e84620e9d5ca47e113a3a5fe8693bbd73b5f4e5d3f37fbbc5561b834fa38201799b9fab8ebda1ad87bef3b7fe2d07cf3690827663cd8798c5c3e55eadd9af14f47ec8a988dc9bb14e19b0bf2e3dc4ddd29d3ebbd86be1d43c58431b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000020ab76cb9da0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31d05e364a9dd1d10d891695912e65fe6a83fc011ea83df85b67d9fcd8d985f060175ea7dc21c523b47d3c9eeb121b22a8c17d549eec03aca8f8aea719da46f521c05d6014984582653c3820f0d33f79fbb523da72d8b79c20c22ae625e2fd1309530342acbadef0e84620e9d5ca47e113a3a5fe8693bbd73b5f4e5d3f37fbbc5561b834fa38201799b9fab8ebda1ad87bef3b7fe2d07cf3690827663cd8798c5c3e55eadd9af14f47ec8a988dc9bb14e19b0bf2e3dc4ddd29d3ebbd86be1d43c58431b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc15ba74898532e6c9694fe1994772f544f69bfab":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d7694627fff8bc7dacc43f57a62c5a2485511ef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc15ba74898532e6c9694fe1994772f544f69bfab"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009d7694627fff8bc7dacc43f57a62c5a2485511ef000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "getOwners()(address[])"
  is: ["0x9d7694627fff8bc7dacc43f57a62c5a2485511ef", "0x5be3e96cdc3a97628bd7308d3588b9a474f4a54d", "0xa75e53ffb0534ec853bbc83109a5a397893f0324", "0x691c2ef68e25e620fa6cade2728f6ae34f37aad2", "0x6709e50b984026699bae5e2f936e1990c4969ff5"]
  says: "Safe 0x163407fd has four of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x163407fda1a93941358c1bfda39a868599553b6d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,245,050 USDC. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc15ba74898532e6c9694fe1994772f544f69bfab#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xc15ba74898532e6c9694fe1994772f544f69bfab) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xc15ba74898532e6c9694fe1994772f544f69bfab: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $2,260,398, of it $132 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $2.24M, wstETH $16k.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x163407fd, $1.9M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Eight former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x0fa394da ($4.2M), 0x9bdbdaf2 ($3.9M), 0x184f86ee ($3.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
