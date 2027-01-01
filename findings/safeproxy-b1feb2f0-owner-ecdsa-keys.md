---
id: safeproxy-b1feb2f0-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb1feb2f07356cb9e440ce83988d88a36e5e85912#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2081021
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the delay module, or give it post-quantum members; then swap the owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  fn: "getOwners()(address[])"
  is: ["0xb98c482dc3d89efa75eb23fa90beea475ffee026"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb98c482dc3d89efa75eb23fa90beea475ffee026"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xfa84d7b42764c879253561f4fdddfd392837d21f"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  code: "0xfa84d7b42764c879253561f4fdddfd392837d21f"
  is: empty
  says: "0xfa84d7b4 has no code: a plain key"
  for: [what, action, notes]
- id: delay-wait
  call: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-rule
  source: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  file: Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "after the wait anyone can have it run by the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  file: Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  fn: "owner()(address)"
  is: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  fn: "target()(address)"
  is: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xfa84d7b42764c879253561f4fdddfd392837d21f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xfa84d7b4 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0xcd0c090028405c8b4c7ab2a312f91089b65c0a32"
  data: "0x468721a7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cd0c090028405c8b4c7ab2a312f91089b65c0a32"
  from: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xb1feb2f07356cb9e440ce83988d88a36e5e85912"]
  is: 681500000000000000000
  says: "the Safe holds 682 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000024f1b65f421cb600000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041244671edfd6a61c88ed1f12079ed448bb7f5e92236737bc67e3aa7d65dccc7276b89b83e611d1c9f4a8f605b99abb04362ce330d1e9ce3f92f48ec9061e2a4ca1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb1feb2f07356cb9e440ce83988d88a36e5e85912":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000024f1b65f421cb600000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041244671edfd6a61c88ed1f12079ed448bb7f5e92236737bc67e3aa7d65dccc7276b89b83e611d1c9f4a8f605b99abb04362ce330d1e9ce3f92f48ec9061e2a4ca1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b98c482dc3d89efa75eb23fa90beea475ffee026000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb1feb2f07356cb9e440ce83988d88a36e5e85912"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b98c482dc3d89efa75eb23fa90beea475ffee026000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe 1.5.0; Delay module: member queues, 28-day cooldown, 14-day expiry, only this Safe can veto, so the forged owner key holds the veto; payer 0x102cd2e4 funded the owner's gas: operator."
  claims: "9721917f79f3cf563674ca238cc869aed95d0198d4e936e074f8a6978d5d238f"
related: []
---

## What happens

This Safe obeys its one owner, an ECDSA key. A quantum attacker who derives that key can take all it holds, above all 682 ETH. One more key can queue any transaction in its delay module; it runs after 28 days unless the owner stops it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb1feb2f07356cb9e440ce83988d88a36e5e85912#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [ETH](https://etherscan.io/address/0xb1feb2f07356cb9e440ce83988d88a36e5e85912) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xb1feb2f07356cb9e440ce83988d88a36e5e85912: verified, name SafeProxy
- value at block 26,740,000: 681.50 ETH + 1 priced token = $2,081,021
- Delay module 0xcd0c0900: one more key can queue any transaction. It waits 28 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $1.05M, USDC $1.03M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x102cd2e4 paid in $2.9M, and gave an owner most of its ETH before that owner ran the Safe. One former owner counts as owner. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
