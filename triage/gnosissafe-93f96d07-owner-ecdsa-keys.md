---
id: gnosissafe-93f96d07-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93f96d0775e3d915228bab5e91f5ef09262847aa#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3107845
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
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "getOwners()(address[])"
  is: ["0x6fbdecf45442977e9b7d15f80613edb596400144", "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee", "0x92df32b7684173727c6b7e1a84da7875dc2ecdef"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x6fbdecf45442977e9b7d15f80613edb596400144"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x92df32b7684173727c6b7e1a84da7875dc2ecdef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "nonce()(uint256)"
  is: 99
  says: "the Safe has run 99 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x93f96d0775e3d915228bab5e91f5ef09262847aa"]
  is: 3031652268971
  says: "the Safe holds 3,031,652 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c1dc8e7bab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828bbf0f69e1039ada5f0f6cf4ee54932136ddbe7e0fda5b5ec253109e300bb5e34f28299521560566213b9ab48d480963714a94be7c9948f70e5a263bcc4ebe071b9faa5bc459b47cce045b363d037c9e276a00a955cda4f94c57563d6f9aa2ee94684aef849872c711b5281ee1d434021b84f90421b2bdd16ac43c632912c096401c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x93f96d0775e3d915228bab5e91f5ef09262847aa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c1dc8e7bab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828bbf0f69e1039ada5f0f6cf4ee54932136ddbe7e0fda5b5ec253109e300bb5e34f28299521560566213b9ab48d480963714a94be7c9948f70e5a263bcc4ebe071b9faa5bc459b47cce045b363d037c9e276a00a955cda4f94c57563d6f9aa2ee94684aef849872c711b5281ee1d434021b84f90421b2bdd16ac43c632912c096401c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002c1dc8e7bab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828bbf0f69e1039ada5f0f6cf4ee54932136ddbe7e0fda5b5ec253109e300bb5e34f28299521560566213b9ab48d480963714a94be7c9948f70e5a263bcc4ebe071b9faa5bc459b47cce045b363d037c9e276a00a955cda4f94c57563d6f9aa2ee94684aef849872c711b5281ee1d434021b84f90421b2bdd16ac43c632912c096401c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x93f96d0775e3d915228bab5e91f5ef09262847aa":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006fbdecf45442977e9b7d15f80613edb596400144000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006fbdecf45442977e9b7d15f80613edb596400144000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xdca6ab9508d28c0eb7b120b8252041edcb56753f"
  fn: "getOwners()(address[])"
  is: ["0x6fbdecf45442977e9b7d15f80613edb596400144", "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee", "0x92df32b7684173727c6b7e1a84da7875dc2ecdef"]
  says: "Safe 0xdca6ab95 has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xdca6ab9508d28c0eb7b120b8252041edcb56753f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: morpho-1
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0xe84f2c6ed972bc94a2ec2c63ff3d0f9cf1b60ca91abaad32ec3bda7e1b782933", "0x93f96d0775e3d915228bab5e91f5ef09262847aa"]
  is: [0, 82263210219304709906836378234, 10000000000000000000]
  says: "its collateral there is 10.00 tBTC, against a loan of 82,641 RPL"
  for: [what, notes]
- id: morpho-1-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args: ["0xe84f2c6ed972bc94a2ec2c63ff3d0f9cf1b60ca91abaad32ec3bda7e1b782933"]
  is: [100331133387815898941797, 99922119629271059287266945275, 82642167312023341128063, 82264110219304709906836378234, 1793063891, 0]
  says: "that market's totals, in RPL"
  for: [what, notes]
- id: morpho-1-run
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  data: "0x8720316d000000000000000000000000d33526068d116ce69f19a9ee46f0bd304f21a51f00000000000000000000000018084fba666a33d37592fa2633fd49a74dd93a880000000000000000000000004f15aaafadf8820b16e21de6c5d8f5d7eb6e920d000000000000000000000000870ac11d48b15db9a138cf899d20f13f79ba00bc0000000000000000000000000000000000000000000000000aaf96eb9d0d00000000000000000000000000000000000000000000000000006124fee993bc000000000000000000000000000093f96d0775e3d915228bab5e91f5ef09262847aa0000000000000000000000009999999999999999999999999999999999999999"
  from: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  is: "0x"
  says: "a call from the Safe sends 7.00 tBTC of it to a stranger while the loan stays open"
  for: [notes]
- id: fund-owner
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "getOwners()(address[])"
  is: ["0x93f96d0775e3d915228bab5e91f5ef09262847aa"]
  says: "this Safe is the only owner of Safe 0xcb39fdd0"
  for: [what, notes]
- id: fund-need
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "which needs one approval"
  for: [what, notes]
- id: fund-safe
  call: "0xccae58287955fb468f8a7c8b345a976cf6e12e6e"
  fn: "safe()(address)"
  is: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  says: "the fund CCM Hedged ETH names that Safe as the keeper of its money"
  for: [what, notes]
- id: fund-account
  call: "0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"
  fn: "addressToAccountIndex(address)(uint48)"
  args: ["0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"]
  is: 769651
  says: "that Safe has an account on Lighter"
  for: [what, notes]
- id: fund-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/run.txt"
  says: "the run on a fork: what two keys of this Safe do with that account"
  for: [what, notes]
- id: fund-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/README.md"
  says: "where the fund's money went and who paid in"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-dca6ab95-owner-keys, safeproxy-cb39fdd0-safe-owner-ecdsa-keys]
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two takes all it holds, above all 3,031,652 USDC, and 7 of its 10 tBTC on Morpho. Two Safes fall with it: one has the same owners, and one, owned by this Safe alone, keeps a fund's money on Lighter, an exchange.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x93f96d0775e3d915228bab5e91f5ef09262847aa#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x93f96d0775e3d915228bab5e91f5ef09262847aa) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $3,107,845, of it $4 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $3.03M, WETH $77k. `value.usd` doesn't count mUSD $150k, RPL $26k. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- On Morpho, which that reading and `value.usd` leave out, the Safe also has 10.00 tBTC as collateral against 82,641 RPL borrowed, 7.00 tBTC of which can be taken out while the loan stays open (morpho-1). The forged keys can take these too.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xdca6ab95 (gnosissafe-dca6ab95-owner-keys).
- This Safe is the only owner of Safe 0xcb39fdd0 (safeproxy-cb39fdd0-safe-owner-ecdsa-keys), which keeps the ETH of the fund CCM Hedged ETH at Lighter; the fund last reported 4,967 ETH. That money is on neither card's `value.usd`.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xdca6ab95, a wallet contract tied to the owners, paid in $33.6M; where that came from isn't read, so it doesn't count as theirs. One former owner counts as owner. But $2.4M of that had reached the owner within the week before from 0x25854e2a, so it counts as passing through. What is left is under 1% of what came in. The rest came from other accounts, the most newly minted tokens ($38.3M) and 0xdca6ab95 ($33.6M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).
- 2027-01-02: the Safe it owns, which keeps a fund's money, added (#7481).
