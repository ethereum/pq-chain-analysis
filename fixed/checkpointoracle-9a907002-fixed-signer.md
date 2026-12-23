---
id: checkpointoracle-9a907002-fixed-signer
format: 2
title: Checkpoint oracle stops updating if its fixed admins move to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until admins move to real code; nothing can replace them, so the oracle would stop taking checkpoints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  name: CheckpointOracle
  code: verified
  code_url: https://etherscan.io/address/0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep at least two admin accounts free of real code, or deploy a new oracle, before admins move their accounts
  to real code.
evidence_level: source
checks:
- id: caller
  source: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  file: CheckpointOracle.sol
  line: 62
  has: require(admins[msg.sender]);
  says: only an admin can submit a checkpoint
  for:
  - what
- id: ecdsa
  source: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  file: CheckpointOracle.sol
  lines:
  - 107
  - 108
  has: address signer = ecrecover(signedHash, v[idx], r[idx], s[idx]); require(admins[signer]);
  says: each signature is recovered with ecrecover and must come from an admin
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  file: CheckpointOracle.sol
  lines:
  - 114
  - 118
  has: if (idx+1 >= threshold){ hash = _hash;
  says: the checkpoint is stored once threshold signatures pass
  for:
  - action
  - evidence-1
  - what
- id: threshold-slot
  storage: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  slot: 7
  is: 2
  says: the threshold is two signatures
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  file: CheckpointOracle.sol
  lines:
  - 19
  - 23
  has: constructor(address[] memory _adminlist, uint _sectionSize, uint _processConfirms, uint _threshold) public
    { for (uint i = 0; i < _adminlist.length; i++) { admins[_adminlist[i]] = true;
  says: the admins are set in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admins
  call: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  fn: GetAllAdmin()(address[])
  is:
  - '0x1b2c260efc720be89101890e4db589b44e950527'
  - '0x78d1ad571a1a09d60d9bbf25894b44e4c8859595'
  - '0x286834935f4a8cfb4ff4c77d5770c2775ae2b0e7'
  - '0xb86e2b0ab5a4b1373e40c51a7c712c70ba2f9f8e'
  - '0xb86e2b0ab5a4b1373e40c51a7c712c70ba2f9f8e'
  says: the admin list holds four distinct addresses, one listed twice
  for:
  - action
  - what
- id: admin1-code
  code: '0x1b2c260efc720be89101890e4db589b44e950527'
  is: empty
  says: this admin has no code
  for:
  - action
- id: admin2-code
  code: '0x78d1ad571a1a09d60d9bbf25894b44e4c8859595'
  is: empty
  says: this admin has no code
  for:
  - action
- id: admin3-code
  code: '0x286834935f4a8cfb4ff4c77d5770c2775ae2b0e7'
  is: empty
  says: this admin has no code
  for:
  - action
- id: admin4-code
  code: '0xb86e2b0ab5a4b1373e40c51a7c712c70ba2f9f8e'
  is: empty
  says: this admin has no code
  for:
  - action
- id: latest
  call: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  fn: GetLatestCheckpoint()(uint64,bytes32,uint256)
  is:
  - 396
  - '0x55ba99d96d03a295aed3783937154b6f7f0b38e16ed945fa04a8315761985b73'
  - 13016616
  says: the latest checkpoint is section 396, stored at block 13,016,616
  for:
  - what
- id: no-proxy
  storage: '0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9a907002, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17, INFORMATIONAL): go-ethereum CheckpointOracle, not a wallet; admins
    set only in the constructor; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims settled by checks and source: SetCheckpoint recovers admin signatures (lines 62,107-108), threshold 2 (slot 7), admins only in ctor (19-23), no proxy \u2014 PQ-17 fixed-signer fits."
  claims: "e335dd1b47f1034f8f205ec906f52350980ce3daf9bda81b020e8826faa9f84c"
related: []
---

## What happens

This oracle stores a checkpoint when an admin submits ECDSA signatures from two of its four admins. Admins are fixed at deployment. An admin whose account takes real code stops counting; an EIP-7702 delegation keeps working. The last checkpoint was stored at block 13,016,616.

## Evidence

- [SetCheckpoint](https://etherscan.io/address/0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a#code) recovers each signature with ecrecover, requires an admin, and stores the checkpoint at the threshold of two.
- The [constructor](https://etherscan.io/address/0x9a9070028361f7aabeb3f2f2dc07f82c4a98a02a#code) is the only place that sets the admins.

## Reviewer notes

### Mechanism

SetCheckpoint (lines 50-123) requires msg.sender to be an admin (line 62), builds an EIP-191 hash of this address, the section index and the hash (line 99), then recovers each (v, r, s) with ecrecover (line 107), requires the recovered address to be an admin (line 108) and strictly ascending (line 109), and stores the checkpoint once threshold signatures pass (lines 114-118). Threshold (slot 7) is 2. Admins are written only in the constructor (lines 19-23); the source has three functions (GetLatestCheckpoint, SetCheckpoint, GetAllAdmin) and none writes admins. GetAllAdmin lists five entries, of which 0xb86e... appears twice, so four distinct admins; all four have no code at the block. Under EIP-8151 an admin with real code still passes the msg.sender check but its signature recovers nothing, so the oracle needs two admins without real code to sign. The latest checkpoint is section 396 stored at block 13,016,616; sectionSize 32768 and processConfirms 256 still allow new sections, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for admins with code: SetCheckpoint has none (lines 106-120).
- Ruled out: a fixed gas amount: the source calls ecrecover directly with Solidity 0.5, which forwards the available gas.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and the scaffold found no DELEGATECALL or upgrade selector.
- Ruled out: admins that already hold code: all four admin addresses have empty code at the block.
- Ruled out: the old wallet root issue: this is not a wallet but a checkpoint registry with fixed admin signers, so the issue is fixed-signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
