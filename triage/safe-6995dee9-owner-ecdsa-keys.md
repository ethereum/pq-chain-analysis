---
id: safe-6995dee9-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6995dee9596553c18f3e85870108dbca13f6e3a6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2651469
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  fn: "getOwners()(address[])"
  is: ["0xedf3632c59ffad2fa7e135f0433c038bf805e2b0", "0xf518a7c2f076f95c9de1614fb9dca61daa8afc7d", "0x0063b6ca41383923419dd7b78d2ff34dceb2e8d3"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xedf3632c59ffad2fa7e135f0433c038bf805e2b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf518a7c2f076f95c9de1614fb9dca61daa8afc7d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0063b6ca41383923419dd7b78d2ff34dceb2e8d3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  fn: "nonce()(uint256)"
  is: 87
  says: "the Safe has run 87 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbeeff2c5bf38f90e3482a8b19f12e5a6d2fca757"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6995dee9596553c18f3e85870108dbca13f6e3a6"]
  is: 996467026217492886399446
  says: "the Safe holds 996,467 bbqUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  data: "0x6a761202000000000000000000000000beeff2c5bf38f90e3482a8b19f12e5a6d2fca7570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d30295f2843c405129d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fd997cf959e835e9bcb6f001d5bcac7b0118c54d264cefbf343977ff9e912c7b5e1c628816de729c57e6c1b44d4f0f59a4f00a31274ea52fdda02f05db8de4501c884a5bfb2e36b308611cadfd7c698d5626382908ba21b457de426c748f7c85cd38993dfbb49da8f3a4659605d1cbab31d49050a0bdf116fd7cf913d17a5877aa1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6995dee9596553c18f3e85870108dbca13f6e3a6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the bbqUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  data: "0x6a761202000000000000000000000000beeff2c5bf38f90e3482a8b19f12e5a6d2fca7570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d30295f2843c405129d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fd997cf959e835e9bcb6f001d5bcac7b0118c54d264cefbf343977ff9e912c7b5e1c628816de729c57e6c1b44d4f0f59a4f00a31274ea52fdda02f05db8de4501c884a5bfb2e36b308611cadfd7c698d5626382908ba21b457de426c748f7c85cd38993dfbb49da8f3a4659605d1cbab31d49050a0bdf116fd7cf913d17a5877aa1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  data: "0x6a761202000000000000000000000000beeff2c5bf38f90e3482a8b19f12e5a6d2fca7570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d30295f2843c405129d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fd997cf959e835e9bcb6f001d5bcac7b0118c54d264cefbf343977ff9e912c7b5e1c628816de729c57e6c1b44d4f0f59a4f00a31274ea52fdda02f05db8de4501c884a5bfb2e36b308611cadfd7c698d5626382908ba21b457de426c748f7c85cd38993dfbb49da8f3a4659605d1cbab31d49050a0bdf116fd7cf913d17a5877aa1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6995dee9596553c18f3e85870108dbca13f6e3a6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000edf3632c59ffad2fa7e135f0433c038bf805e2b0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000edf3632c59ffad2fa7e135f0433c038bf805e2b0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6995dee9596553c18f3e85870108dbca13f6e3a6"]
  is: 514646995691079262106030
  says: "the Safe holds 514,647 senPYUSDmain"
  for: [what, notes]
- id: taken-2
  call: "0x6995dee9596553c18f3e85870108dbca13f6e3a6"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000006cfb11cd5864410971ae00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008247b54039efd714a58556be6ca70b1e1eed39a871815b5e3fe1242cd324469e386c0a3179e593df673d35ce02bb7e186c8db2193b1ae7f60d6c373cd7f99fdad01bbe8ca94099b610ee312494a484341cde98d32a77eecbbc4612934940fdd5d87458ff597652e3f4a9ba39f3092c963881bdb4bd07f71c3b5c35f47890dd4dbf321b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6995dee9596553c18f3e85870108dbca13f6e3a6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 514,647 senPYUSDmain to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6995dee9596553c18f3e85870108dbca13f6e3a6"]
  is: 452249246435
  says: "the Safe holds 452,249 syrupUSDC"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 996,467 bbqUSDC, 514,647 senPYUSDmain and 452,249 syrupUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6995dee9596553c18f3e85870108dbca13f6e3a6#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [bbqUSDC](https://etherscan.io/address/0xbeeff2c5bf38f90e3482a8b19f12e5a6d2fca757?a=0x6995dee9596553c18f3e85870108dbca13f6e3a6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x6995dee9596553c18f3e85870108dbca13f6e3a6: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $2,651,469, of it $2,108,732 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 996,467 bbqUSDC ($1.1M), 514,647 senPYUSDmain ($1.0M), 452,249 syrupUSDC ($0.5M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
