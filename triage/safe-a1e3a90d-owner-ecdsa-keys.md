---
id: safe-a1e3a90d-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 20627
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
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
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  fn: "getOwners()(address[])"
  is: ["0x5c1ffa6f6a3c80b555fe53db686c2c13f82fc173", "0xd34f0795bd6fbfdc0b0639994d4000c026dfae3e", "0x653c5cf419d47c389ed35c33b71841c00846dbe6", "0x1fa9b63bc8a82f8994e54981652f3d7a4443662b", "0x9d6425cd47069f12ee7ff6f8f755c3089ed45b06", "0x4e33d1ccff870eb432db15e84127b20bc6435ed4", "0x58ada224690df390387793af6867f4a6adb2237d", "0xe4cb54cfdfee2db02aac8c0ab462bcfa22025f1b"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5c1ffa6f6a3c80b555fe53db686c2c13f82fc173"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd34f0795bd6fbfdc0b0639994d4000c026dfae3e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x653c5cf419d47c389ed35c33b71841c00846dbe6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x1fa9b63bc8a82f8994e54981652f3d7a4443662b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x9d6425cd47069f12ee7ff6f8f755c3089ed45b06"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x4e33d1ccff870eb432db15e84127b20bc6435ed4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x58ada224690df390387793af6867f4a6adb2237d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xe4cb54cfdfee2db02aac8c0ab462bcfa22025f1b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  fn: "nonce()(uint256)"
  is: 114
  says: "the Safe has run 114 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: guard
  storage: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000001c5b9befc8aa140b6ab4af322544a5ea60106076"
  says: "a transaction guard is set, LockdownTimelock"
  for: [what, notes]
- id: guard-open
  call: "0x1c5b9befc8aa140b6ab4af322544a5ea60106076"
  fn: "getState(address)(uint8,uint64)"
  args: ["0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"]
  is: [1, 0]
  says: "the guard is in its normal state: the Safe is not locked down"
  for: [what, notes]
- id: guard-no-delay
  call: "0x1c5b9befc8aa140b6ab4af322544a5ea60106076"
  fn: "getTimelockDelay(address)(uint256)"
  args: ["0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"]
  is: 0
  says: "the guard sets no delay for this Safe"
  for: [what, notes]
- id: guard-lock-rule
  source: "0x1c5b9befc8aa140b6ab4af322544a5ea60106076"
  file: "src/Lockdown.sol"
  line: 252
  has: "function triggerLockdown(address safe, bytes32 reasonHash, bytes calldata signer, bytes calldata signature)"
  says: "a registered signer can lock the Safe"
  for: [notes]
- id: guard-lock-time
  call: "0x1c5b9befc8aa140b6ab4af322544a5ea60106076"
  fn: "getLockdownDuration(address)(uint64)"
  args: ["0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"]
  is: 172800
  says: "a lock holds for two days"
  for: [notes]
- id: holds
  call: "0x60b1e75ede859e496c281d308bc94b6965ac4847"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"]
  is: 1801362310924982170774046
  says: "the Safe holds 1,801,362 PT-apyUSD-11FEB2027"
  for: [what, evidence-3]
- id: taken
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  data: "0x6a76120200000000000000000000000060b1e75ede859e496c281d308bc94b6965ac48470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017d740bea7fb5a11d6a1e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ea3b70b5276c08b14fb50d586b75ed037efa5cb7595b53ccbc0061ff4095006f74d21b8bee2f490c128a9808bf46e7660f58624b30a6981cf43299367dd5d8011ca94bfb0faa8840add24d918e0351fe42ae7b9d444f8c3a350cff886818082a0331300406295e6450f898031235ca1c0dbce8e89a6acc67fde53a1d9ddc3c6e9f1bbbb1099604e87e79c216084ec7196ae52ea578593b36339904258a2a79a476cc1351f09f7423194eb688044db3b73973186af2dfaf44546f8eebc1ec25feb2791c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the PT-apyUSD-11FEB2027 to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  data: "0x6a76120200000000000000000000000060b1e75ede859e496c281d308bc94b6965ac48470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017d740bea7fb5a11d6a1e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ea3b70b5276c08b14fb50d586b75ed037efa5cb7595b53ccbc0061ff4095006f74d21b8bee2f490c128a9808bf46e7660f58624b30a6981cf43299367dd5d8011ca94bfb0faa8840add24d918e0351fe42ae7b9d444f8c3a350cff886818082a0331300406295e6450f898031235ca1c0dbce8e89a6acc67fde53a1d9ddc3c6e9f1bbbb1099604e87e79c216084ec7196ae52ea578593b36339904258a2a79a476cc1351f09f7423194eb688044db3b73973186af2dfaf44546f8eebc1ec25feb2791c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  data: "0x6a76120200000000000000000000000060b1e75ede859e496c281d308bc94b6965ac48470000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017d740bea7fb5a11d6a1e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ea3b70b5276c08b14fb50d586b75ed037efa5cb7595b53ccbc0061ff4095006f74d21b8bee2f490c128a9808bf46e7660f58624b30a6981cf43299367dd5d8011ca94bfb0faa8840add24d918e0351fe42ae7b9d444f8c3a350cff886818082a0331300406295e6450f898031235ca1c0dbce8e89a6acc67fde53a1d9ddc3c6e9f1bbbb1099604e87e79c216084ec7196ae52ea578593b36339904258a2a79a476cc1351f09f7423194eb688044db3b73973186af2dfaf44546f8eebc1ec25feb2791c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c1ffa6f6a3c80b555fe53db686c2c13f82fc173000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005c1ffa6f6a3c80b555fe53db686c2c13f82fc173000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,801,362 PT-apyUSD-11FEB2027.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [PT-apyUSD-11FEB2027](https://etherscan.io/address/0x60b1e75ede859e496c281d308bc94b6965ac4847?a=0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xa1e3a90d4fe0f4d775d2bf5414114c0b79bafa89: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 2 priced tokens = $20,627
- No module at the block, so no other key set moves the money. A guard is set, LockdownTimelock. It lets the owners' transactions through: it is not locked and sets no delay (guard-open, guard-no-delay), and the simulation runs through it. Whoever holds its one registered lock key can freeze the Safe for two days (guard-lock-rule, guard-lock-time). That can delay a theft, but not once the forged transaction has run.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $21k. `value.usd` doesn't count PT-apyUSD-11FEB2027 $1.70M, PT-USD3-17DEC2026 $576k, PT-reUSD-10DEC2026 $491k. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xbf83db4a, a wallet contract tied to the owners, paid in $11.0M; where that came from isn't read, so it doesn't count as theirs. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xbf83db4a ($11.0M), 0xc7125da0 ($8.7M), 0xcb177d12 ($376k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
