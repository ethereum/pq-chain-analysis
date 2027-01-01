---
id: gnosissafe-3036c6eb-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3036c6eb847dafbf2f24fff18f4085db74ee574a#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2782243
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
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  fn: "getOwners()(address[])"
  is: ["0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5", "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a", "0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  fn: "nonce()(uint256)"
  is: 0
  says: "the Safe has run no transaction yet"
  for: [notes]
- id: no-modules
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3036c6eb847dafbf2f24fff18f4085db74ee574a"]
  is: 2785000020000
  says: "the Safe holds 2,785,000 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002886eefd820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f754411e16e79327d687593114be36f9abc60eec850917953d1b947d9821dd7679956e2dce8fbd479a605a8f561e657b8a8a7c21e9f016e88be4dffb1885e6ac1baa47aa064f383c68e274d6a02de320c6699bc06950ee25fe23f28105e598e2137d5515f742d85b4f6fd08e3d290d5b4802c1824b3f4f0c325949bab3e746c6a71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3036c6eb847dafbf2f24fff18f4085db74ee574a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002886eefd820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f754411e16e79327d687593114be36f9abc60eec850917953d1b947d9821dd7679956e2dce8fbd479a605a8f561e657b8a8a7c21e9f016e88be4dffb1885e6ac1baa47aa064f383c68e274d6a02de320c6699bc06950ee25fe23f28105e598e2137d5515f742d85b4f6fd08e3d290d5b4802c1824b3f4f0c325949bab3e746c6a71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002886eefd820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f754411e16e79327d687593114be36f9abc60eec850917953d1b947d9821dd7679956e2dce8fbd479a605a8f561e657b8a8a7c21e9f016e88be4dffb1885e6ac1baa47aa064f383c68e274d6a02de320c6699bc06950ee25fe23f28105e598e2137d5515f742d85b4f6fd08e3d290d5b4802c1824b3f4f0c325949bab3e746c6a71b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3036c6eb847dafbf2f24fff18f4085db74ee574a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1f2d386379f1ecc36ec1bc8ceb593632418cc39000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3036c6eb847dafbf2f24fff18f4085db74ee574a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1f2d386379f1ecc36ec1bc8ceb593632418cc39000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "getOwners()(address[])"
  is: ["0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e", "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"]
  says: "Safe 0x7785ddce has four of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x7785ddcece9e3c7d86279cd5e79e4e155f8eb816"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-2
  call: "0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51"
  fn: "getOwners()(address[])"
  is: ["0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e", "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a", "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"]
  says: "Safe 0xfe80804d has four of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xfe80804d2e3ab78a13ce90f45b2803cf9bbd1f51"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-3
  call: "0x506bf5765f67eb3a5b8ab1419853cb87171509ff"
  fn: "getOwners()(address[])"
  is: ["0x7df25ed19086f00e0539c7c9a2a6234e0689905e", "0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"]
  says: "Safe 0x506bf576 has two of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x506bf5765f67eb3a5b8ab1419853cb87171509ff"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-4
  call: "0x32dba582119a46e3a132d69a47c4cfa6af79c551"
  fn: "getOwners()(address[])"
  is: ["0xa1f2d386379f1ecc36ec1bc8ceb593632418cc39", "0xe46bb4f87278af83b16213ea3c3d2cd5e7d49b8e", "0x0ab731aae038cd15ae25c78a6c6d74fa32533e6a", "0x615f13df6bac22fcd5089ef1a9beedb78fc617b5"]
  says: "Safe 0x32dba582 has four of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x32dba582119a46e3a132d69a47c4cfa6af79c551"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-7785ddce-owner-ecdsa-keys, gnosissafe-fe80804d-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 2,785,000 USDT. Two of the same keys also open four more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3036c6eb847dafbf2f24fff18f4085db74ee574a#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x3036c6eb847dafbf2f24fff18f4085db74ee574a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x3036c6eb847dafbf2f24fff18f4085db74ee574a: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $2,782,243
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDT $2.78M.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x7785ddce (gnosissafe-7785ddce-owner-ecdsa-keys); 0xfe80804d (gnosissafe-fe80804d-owner-ecdsa-keys); 0x506bf576, $2.0M; 0x32dba582, $1.4M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xfe80804d, a wallet contract tied to the owners, paid in $2.6M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xfe80804d ($2.6M), 0x12e5179d ($200k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
