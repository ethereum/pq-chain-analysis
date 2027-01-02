---
id: safe-bc9d1be2-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc9d1be2a5609525efd9273cd254ef7c156ac33c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 58160
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  says: owner changes need a Safe transaction, so its one owner approves them
  for: [action, justification]
- id: threshold
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  fn: "getOwners()(address[])"
  is: ["0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x20811867707eb9f2c8a1b2bb8bae6ce3f9befbdd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  fn: "nonce()(uint256)"
  is: 173
  says: "the Safe has run 173 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc035a7cf15375ce2706766804551791ad035e0c2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"]
  is: 906776899404053150961
  says: "the Safe holds 907 aEthLidowstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  data: "0x6a761202000000000000000000000000c035a7cf15375ce2706766804551791ad035e0c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000064ac26491c11d4f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f8ce7ca3a76507a690eac23180f608d57b6ae63a06dcf2a825c001da114b2d560b88bfb037801c23d861e1d071b63c70de64128abf9c016139889da21f819361c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 0.45 of the aEthLidowstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  data: "0x6a761202000000000000000000000000c035a7cf15375ce2706766804551791ad035e0c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000064ac26491c11d4f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412f8ce7ca3a76507a690eac23180f608d57b6ae63a06dcf2a825c001da114b2d560b88bfb037801c23d861e1d071b63c70de64128abf9c016139889da21f819361c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000020811867707eb9f2c8a1b2bb8bae6ce3f9befbdd000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-prime
  call: "0x4e033931ad43597d96d6bcc25c280717730b58b1"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xbc9d1be2a5609525efd9273cd254ef7c156ac33c"]
  is: [174300682887457, 167972688698422, 0, 9650, 9500, 1001354209959586971]
  says: "Aave Prime counts $1.7M of this Safe's deposits and $1.7M of its debt"
  for: [what, justification, notes]
- id: monad-traders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/4337c5d20df9cc16eaf1babd0b2e75ecaceaa932/safe-owner-payments/monad-traders/README.md"
  says: "who sent the owner's money from Monad, and the owner's share without what isn't his"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26,738,500: one forged owner key meets the 1-of-1 threshold, the owners can swap in signer contracts, and whose is operator from the corrected whole-life reading."
  claims: "7b9c486c21ee11e0999b471fd432abb7e59f9144a5cbb5bbd6f566ed122b9669"
- who: "skylenet:T-01a2d497-0b09-77c8-9493-af437c1c3178, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks hold at block 26,738,500: 1-of-1 Safe, one plain ECDSA owner, no module or guard, owner can swap in a post-quantum signer contract; whose mixed 95%, 91%, 95% and $58,160 with deposits match."
  claims: "a90a59cc39506069ae31b08e6ffc01e01d6487816293cd11acdedf51997e79fd"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 907 aEthLidowstETH, less the $1.7M it owes Aave Prime.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xbc9d1be2a5609525efd9273cd254ef7c156ac33c#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 0.45 [aEthLidowstETH](https://etherscan.io/address/0xc035a7cf15375ce2706766804551791ad035e0c2?a=0xbc9d1be2a5609525efd9273cd254ef7c156ac33c) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xbc9d1be2a5609525efd9273cd254ef7c156ac33c: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $58,160, all of it on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave Prime counts $1.7M of deposits against $1.7M of debt, so $0.1M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $17.7M and took out $17.5M. No other account paid in. But part of what he paid in had just come from trading accounts on Monad that sent him more than he had sent them (monad-traders). Without that part, his share of what the Safe holds is 95%, 91% and 95% by three counts. So part is his own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2027-01-02: `whose` from operator to mixed: the senders of the owner's money were read on Monad (#6677). `value.usd` now counts deposits.
