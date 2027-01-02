---
id: safe-adb2e162-owner-ecdsa-keys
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
  address: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xadb2e162935b10a2580bc88c2622e7632b2789d5#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1455421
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
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  fn: "getOwners()(address[])"
  is: ["0x25ae70c70d9f7708d2b353d99955ab62a871c152", "0x4bd2f21536ff16f4a9588e403910c952ca75b0ec", "0x084f8750cbbb169333c045536f4d6d3b8d695820"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x25ae70c70d9f7708d2b353d99955ab62a871c152"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x4bd2f21536ff16f4a9588e403910c952ca75b0ec"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x084f8750cbbb169333c045536f4d6d3b8d695820"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run 1 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbeef01735c132ada46aa9aa4c54623caa92a64cb"
  fn: "balanceOf(address)(uint256)"
  args: ["0xadb2e162935b10a2580bc88c2622e7632b2789d5"]
  is: 1262455138360098679264957
  says: "the Safe holds 1,262,455 steakUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  data: "0x6a761202000000000000000000000000beef01735c132ada46aa9aa4c54623caa92a64cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000010b55d486ec84d05996bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826f4477dc35dfc871c4412656ad03b073e8e80d9761b79b520d9c844e7967be7b3dad0bbde863f4c8593ecdc570ba3da7086b49899d36f14661eaadc2e74a7c961b08b363c6f8e383b4db674fce6ecb149963453a3485447987ab0c11db8f63459302dea964c097b90b717e89886a939dbb3c88b93f523347e9e5cb8778b3c619001b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xadb2e162935b10a2580bc88c2622e7632b2789d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the steakUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  data: "0x6a761202000000000000000000000000beef01735c132ada46aa9aa4c54623caa92a64cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000010b55d486ec84d05996bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826f4477dc35dfc871c4412656ad03b073e8e80d9761b79b520d9c844e7967be7b3dad0bbde863f4c8593ecdc570ba3da7086b49899d36f14661eaadc2e74a7c961b08b363c6f8e383b4db674fce6ecb149963453a3485447987ab0c11db8f63459302dea964c097b90b717e89886a939dbb3c88b93f523347e9e5cb8778b3c619001b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  data: "0x6a761202000000000000000000000000beef01735c132ada46aa9aa4c54623caa92a64cb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000010b55d486ec84d05996bd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000826f4477dc35dfc871c4412656ad03b073e8e80d9761b79b520d9c844e7967be7b3dad0bbde863f4c8593ecdc570ba3da7086b49899d36f14661eaadc2e74a7c961b08b363c6f8e383b4db674fce6ecb149963453a3485447987ab0c11db8f63459302dea964c097b90b717e89886a939dbb3c88b93f523347e9e5cb8778b3c619001b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xadb2e162935b10a2580bc88c2622e7632b2789d5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025ae70c70d9f7708d2b353d99955ab62a871c152000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xadb2e162935b10a2580bc88c2622e7632b2789d5"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025ae70c70d9f7708d2b353d99955ab62a871c152000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: paid-by-owner
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025ae70c70d9f7708d2b353d99955ab62a871c152", "0x000000000000000000000000adb2e162935b10a2580bc88c2622e7632b2789d5"]
  from: 24467461
  to: 24467461
  min: 1
  has: "000000000000000000000000000000000000000000000000000001488cc0e478"
  says: "owner 0x25ae70c7 paid 1,411,111 USDC into the Safe"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: two forged owner keys meet the 2-of-3 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "786884963702a543a14b494d50a6fa99a384668b801d0b5209f5ae3c7a07f064"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $1,455,421 (was $0), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "149436f34399fcbb9c45c7b6b43b14a990e396e1744155770a748b075688cb48"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,262,455 steakUSDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xadb2e162935b10a2580bc88c2622e7632b2789d5#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [steakUSDC](https://etherscan.io/address/0xbeef01735c132ada46aa9aa4c54623caa92a64cb?a=0xadb2e162935b10a2580bc88c2622e7632b2789d5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xadb2e162935b10a2580bc88c2622e7632b2789d5: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $1,455,421, of it $1,455,421 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: owner 0x25ae70c7 paid in 1,411,111 USDC (check paid-by-owner). At the block's prices that is worth about $1.4M, about 97% of the $1.5M the Safe holds. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).
