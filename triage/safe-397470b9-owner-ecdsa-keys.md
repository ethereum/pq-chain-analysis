---
id: safe-397470b9-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x397470b98b536323cdecf42f68ec5689a022acf3#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4055924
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
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  fn: "getOwners()(address[])"
  is: ["0xe7aab6f689799675452fdf4d1448d442999625b5", "0x1fa01422ef77cbb5741a946dd5aa1bcdac5e2c47", "0xaf12cb72fecbf858bb82df6b87bd3b05f5907453"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe7aab6f689799675452fdf4d1448d442999625b5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1fa01422ef77cbb5741a946dd5aa1bcdac5e2c47"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xaf12cb72fecbf858bb82df6b87bd3b05f5907453"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run 1 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xe0122fde7cb7fc9db0dc46cc97b151895fdde893"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0xe0122fde7cb7fc9db0dc46cc97b151895fdde893"
  is: contract
  says: "0xe0122fde is a contract"
  for: [what, action, notes]
- id: delay-wait
  call: "0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"
  fn: "txCooldown()(uint256)"
  is: 3600
  says: "a queued transaction waits 3,600 seconds, 1 hour"
  for: [what, action, notes]
- id: delay-rule
  source: "0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"
  fn: "owner()(address)"
  is: "0x2fea66ef2259c7e69d51edbcd0e744dfdded89e6"
  says: "the owner of the module is the Safe 0x2fea66ef"
  for: [action, notes]
- id: delay-owner-is
  call: "0x2fea66ef2259c7e69d51edbcd0e744dfdded89e6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that owner is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: delay-owner-is-owners
  call: "0x2fea66ef2259c7e69d51edbcd0e744dfdded89e6"
  fn: "getOwners()(address[])"
  is: ["0xe7aab6f689799675452fdf4d1448d442999625b5", "0x1fa01422ef77cbb5741a946dd5aa1bcdac5e2c47", "0xaf12cb72fecbf858bb82df6b87bd3b05f5907453"]
  says: "the three owners of that Safe"
  for: [what, notes]
- id: delay-target
  call: "0x86caa0ab8b4c97ae8af55dda2446dd27744106a2"
  fn: "target()(address)"
  is: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-member-owner
  call: "0xe0122fde7cb7fc9db0dc46cc97b151895fdde893"
  fn: "owner()(address)"
  is: "0x2fea66ef2259c7e69d51edbcd0e744dfdded89e6"
  says: "the contract that may queue there is owned by the same Safe"
  for: [action, notes]
- id: module-off
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  data: "0xe009cfde000000000000000000000000000000000000000000000000000000000000000100000000000000000000000086caa0ab8b4c97ae8af55dda2446dd27744106a2"
  from: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x397470b98b536323cdecf42f68ec5689a022acf3"]
  is: 2550000000000000000000
  says: "the Safe holds 2,550 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008a3c5be1855e1800000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082db0883d840cf9b6927c855e84fbbcd94800ac71a3105b69dfb7b219a6aab635909988fc45ed02a403a1644769ac084fe086b3000d48f0868d0da9c0c32e267771c450eb138e456dc16a8cff72b6ec11d8336e4b4271a8c851aa6b2d9f2bd0c84562b9bdc51957cdab9596d52508ba54f074c0bc31b19a7509ef46ff30d9b5016f91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x397470b98b536323cdecf42f68ec5689a022acf3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008a3c5be1855e1800000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082db0883d840cf9b6927c855e84fbbcd94800ac71a3105b69dfb7b219a6aab635909988fc45ed02a403a1644769ac084fe086b3000d48f0868d0da9c0c32e267771c450eb138e456dc16a8cff72b6ec11d8336e4b4271a8c851aa6b2d9f2bd0c84562b9bdc51957cdab9596d52508ba54f074c0bc31b19a7509ef46ff30d9b5016f91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000008a3c5be1855e1800000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082db0883d840cf9b6927c855e84fbbcd94800ac71a3105b69dfb7b219a6aab635909988fc45ed02a403a1644769ac084fe086b3000d48f0868d0da9c0c32e267771c450eb138e456dc16a8cff72b6ec11d8336e4b4271a8c851aa6b2d9f2bd0c84562b9bdc51957cdab9596d52508ba54f074c0bc31b19a7509ef46ff30d9b5016f91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x397470b98b536323cdecf42f68ec5689a022acf3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e7aab6f689799675452fdf4d1448d442999625b5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x397470b98b536323cdecf42f68ec5689a022acf3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e7aab6f689799675452fdf4d1448d442999625b5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,550 ETH. Its delay module runs, after 1 hour, what a roles contract queues; another Safe with the same owners controls both.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x397470b98b536323cdecf42f68ec5689a022acf3#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x397470b98b536323cdecf42f68ec5689a022acf3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x397470b98b536323cdecf42f68ec5689a022acf3: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 2,550.00 ETH + 1 priced token = $4,055,924
- Delay module 0x86caa0ab: the roles contract 0xe0122fde can queue transactions, which wait 1 hour. The Safe 0x2fea66ef, which has the same three owners and also needs two of them, owns both contracts, can skip what is queued and can let another account queue. What each role may queue is not listed here.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: ETH $3.9M, DAI $130k, PEPE $115k, PROM $41k, DEXE $41k; $4.3M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out PEPE ($115k), PROM ($41k), DEXE ($41k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xad000f8f ($4.8M), 0x2e3fc1ee ($346k), 0x41d6731f ($246k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
