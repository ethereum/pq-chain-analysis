---
id: safe-1c7041d8-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1c7041d8dbe7a4e036af52000669286647b5d70d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4121355
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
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
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  fn: "getOwners()(address[])"
  is: ["0xbe487835f4bcca37ab8ee38b85b97ebba2c44cc6", "0x2585d85cf16aa2f2e9541c574b9b9aecef3208c3", "0x96a6d2aa93719df9045e8e81a13ff25ee4e5935d"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbe487835f4bcca37ab8ee38b85b97ebba2c44cc6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2585d85cf16aa2f2e9541c574b9b9aecef3208c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x96a6d2aa93719df9045e8e81a13ff25ee4e5935d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xdd040ccaca9f8a020865c4873e67fc9d75e71654"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x2585d85cf16aa2f2e9541c574b9b9aecef3208c3"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0x2585d85cf16aa2f2e9541c574b9b9aecef3208c3"
  is: empty
  says: "0x2585d85c has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  fn: "txCooldown()(uint256)"
  is: 172800
  says: "a queued transaction waits 172,800 seconds, 2 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  fn: "owner()(address)"
  is: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  fn: "target()(address)"
  is: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  data: "0x468721a7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x2585d85cf16aa2f2e9541c574b9b9aecef3208c3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x2585d85c can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xdd040ccaca9f8a020865c4873e67fc9d75e71654"
  data: "0x468721a7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dd040ccaca9f8a020865c4873e67fc9d75e71654"
  from: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1c7041d8dbe7a4e036af52000669286647b5d70d"]
  is: 1510000022105
  says: "the Safe holds 1,510,000 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000015f9303d25900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004104c7d9c361bb2ba71968f684ca5982961736be0ece4f6d387147699a3eecc1fa4e325c63765ecd9b422bc8190eeb88ee098d3d6e308caf8b40f97fac38f6a0941b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1c7041d8dbe7a4e036af52000669286647b5d70d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000015f9303d25900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004104c7d9c361bb2ba71968f684ca5982961736be0ece4f6d387147699a3eecc1fa4e325c63765ecd9b422bc8190eeb88ee098d3d6e308caf8b40f97fac38f6a0941b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000be487835f4bcca37ab8ee38b85b97ebba2c44cc6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1c7041d8dbe7a4e036af52000669286647b5d70d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000be487835f4bcca37ab8ee38b85b97ebba2c44cc6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1c7041d8dbe7a4e036af52000669286647b5d70d"]
  is: 913706466795387799416
  says: "and 914 ETH"
  for: [what, notes]
- id: holds-3
  call: "0x45804880de22913dafe09f4980848ece6ecbaf78"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1c7041d8dbe7a4e036af52000669286647b5d70d"]
  is: 187864917628635894325
  says: "and 188 PAXG"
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
related: []
---

## What happens

This Safe obeys one of its three owners, all ECDSA keys. A quantum attacker who derives one of them can take all it holds, above all 1,510,000 USDC, 914 ETH and 188 PAXG. One more key can queue any transaction in its delay module; it runs after 2 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1c7041d8dbe7a4e036af52000669286647b5d70d#readProxyContract) needs one of its three owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x1c7041d8dbe7a4e036af52000669286647b5d70d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x1c7041d8dbe7a4e036af52000669286647b5d70d: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 913.71 ETH + 3 priced tokens = $4,121,355
- Delay module 0xdd040cca: one more key can queue any transaction. It waits 2 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.5M, ETH $1.4M, PAXG $663k, XAUt $543k, ZCHF $177k; $4.3M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out ZCHF ($177k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x96a6d2aa paid in $5k; the owners took out $1k. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xde7f6ac0 ($5.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
