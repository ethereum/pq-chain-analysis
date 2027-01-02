---
id: gnosissafe-8d15f649-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d15f64920dda38883b0bb44129c1f660392e167#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2278030
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for: [what, justification]
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for: [evidence-1, notes]
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for: [what, evidence-1, justification]
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for: [action, notes]
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for: [action, notes]
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for: [action, notes]
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for: [notes]
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for: [action, justification, notes]
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for: [action, justification]
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for: [action, justification]
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for: [action, justification]
- id: threshold
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  fn: "getOwners()(address[])"
  is: ["0xaa999db302fc21ce809c96cda8fc57b0a4c79fc1", "0xb2d2ecffa02c1dd585d70ad49f54956dc6d13659", "0x366917c33b5db91c62500c0bc93b31213630bdba", "0xdd037889d4be4997799f0f49d142afdc85c17c22", "0x99ed54e53a9e33b4d17f01137b09d590f84479b5", "0x8b1274e8c78727011a44099eaa262f7b84598f90"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xaa999db302fc21ce809c96cda8fc57b0a4c79fc1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb2d2ecffa02c1dd585d70ad49f54956dc6d13659"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x366917c33b5db91c62500c0bc93b31213630bdba"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdd037889d4be4997799f0f49d142afdc85c17c22"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x99ed54e53a9e33b4d17f01137b09d590f84479b5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x8b1274e8c78727011a44099eaa262f7b84598f90"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  fn: "nonce()(uint256)"
  is: 255
  says: "the Safe has run 255 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x8d15f64920dda38883b0bb44129c1f660392e167"]
  is: 1479734423641324481379
  says: "the Safe holds 1,480 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000503770ba5532876b6300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ec8c119ccc174e9a67757a2271a2cbb9b5de5a27ab1aa2dce5353c1b8cc1d16a7f62dd784cefea32b9b4bec7ddaed69ff37dce25d7f23977670a6d57f8e4e1801ccd7341c4220d75ba632d6b6434ab358e0cc1345bc7bdef7b3786ad8448edefe119a41b5ae8eb203df18a1df40c2f25eebd7940e385be32b288addf32c6cb94f41c639c5677f41c073843e6ca97b1e4e8aa1d5f280632e702d866c4f029e27821744b7ba17c1a6b7959c725e727efa650cae057d7e33225e843730828e7a1dd6d731c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d15f64920dda38883b0bb44129c1f660392e167":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000503770ba5532876b6300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ec8c119ccc174e9a67757a2271a2cbb9b5de5a27ab1aa2dce5353c1b8cc1d16a7f62dd784cefea32b9b4bec7ddaed69ff37dce25d7f23977670a6d57f8e4e1801ccd7341c4220d75ba632d6b6434ab358e0cc1345bc7bdef7b3786ad8448edefe119a41b5ae8eb203df18a1df40c2f25eebd7940e385be32b288addf32c6cb94f41c639c5677f41c073843e6ca97b1e4e8aa1d5f280632e702d866c4f029e27821744b7ba17c1a6b7959c725e727efa650cae057d7e33225e843730828e7a1dd6d731c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000503770ba5532876b6300000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ec8c119ccc174e9a67757a2271a2cbb9b5de5a27ab1aa2dce5353c1b8cc1d16a7f62dd784cefea32b9b4bec7ddaed69ff37dce25d7f23977670a6d57f8e4e1801ccd7341c4220d75ba632d6b6434ab358e0cc1345bc7bdef7b3786ad8448edefe119a41b5ae8eb203df18a1df40c2f25eebd7940e385be32b288addf32c6cb94f41c639c5677f41c073843e6ca97b1e4e8aa1d5f280632e702d866c4f029e27821744b7ba17c1a6b7959c725e727efa650cae057d7e33225e843730828e7a1dd6d731c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8d15f64920dda38883b0bb44129c1f660392e167":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000aa999db302fc21ce809c96cda8fc57b0a4c79fc1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8d15f64920dda38883b0bb44129c1f660392e167"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000aa999db302fc21ce809c96cda8fc57b0a4c79fc1000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x8104a13c2923b364bbe30584f7f7a07151940c8a"
  fn: "getOwners()(address[])"
  is: ["0xaa999db302fc21ce809c96cda8fc57b0a4c79fc1", "0xb2d2ecffa02c1dd585d70ad49f54956dc6d13659", "0x366917c33b5db91c62500c0bc93b31213630bdba", "0xdd037889d4be4997799f0f49d142afdc85c17c22", "0x99ed54e53a9e33b4d17f01137b09d590f84479b5", "0x8b1274e8c78727011a44099eaa262f7b84598f90"]
  says: "Safe 0x8104a13c has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x8104a13c2923b364bbe30584f7f7a07151940c8a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-2
  call: "0x974eb9874efe47338d468551da109f53d979459d"
  fn: "getOwners()(address[])"
  is: ["0xaa999db302fc21ce809c96cda8fc57b0a4c79fc1", "0xb2d2ecffa02c1dd585d70ad49f54956dc6d13659", "0x366917c33b5db91c62500c0bc93b31213630bdba", "0xdd037889d4be4997799f0f49d142afdc85c17c22", "0x99ed54e53a9e33b4d17f01137b09d590f84479b5", "0x8b1274e8c78727011a44099eaa262f7b84598f90"]
  says: "Safe 0x974eb987 has six of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x974eb9874efe47338d468551da109f53d979459d"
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
related: [safe-8104a13c-owner-ecdsa-keys, gnosissafe-974eb987-staked-eth-owner-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,480 ETH. Three of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8d15f64920dda38883b0bb44129c1f660392e167#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x8d15f64920dda38883b0bb44129c1f660392e167) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8d15f64920dda38883b0bb44129c1f660392e167: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,740,000: 1,479.73 ETH + 1 priced token = $2,278,030
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $2.28M.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x8104a13c (safe-8104a13c-owner-ecdsa-keys), $4.1M; 0x974eb987 (gnosissafe-974eb987-staked-eth-owner-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xa29e9639 ($52.6M), 0xc333e80e ($27.6M), 0x3fa51a8f ($23.1M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
