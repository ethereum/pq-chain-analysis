---
id: contract-7a984235-signer-quorum
format: 2
title: "NEAR head relay accepts block producers' quantum-forgeable signatures"
status: candidate
severity: LOW
justification: "Forged producer signatures pass a false NEAR head; nothing is shown to read it, and there is no upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4678
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Point any contract that reads these heads to a light client that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  has: "6001600160a01b031660018280519060200120601b"
  says: "the code derives an address from a public key hash, then calls precompile 0x01 (ecrecover) on the message hash with v adjusted by 27"
  for:
  - what
- id: "chalstr"
  bytecode: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  has: "43616e2774206368616c6c656e67652076616c6964207369676e6174757265"
  says: "challenge reverts with \"Can't challenge valid signature\" when the signature verifies"
  for:
  - what
  - evidence-2
- id: "lock"
  call: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  fn: "lockEthAmount()(uint256)"
  is: "3000000000000000000"
  says: "a relayer locks 3 ETH"
  for:
  - what
  - evidence-2
- id: "addblock"
  selector: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  fn: "addLightClientBlock(bytes)"
  says: "anyone with a 3 ETH balance can submit a new head"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "deposit"
  selector: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  fn: "deposit()"
  says: "anyone can deposit the 3 ETH lock"
  for:
  - evidence-2
- id: "nsig"
  storage: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  slot: "0x8"
  is: "0x000000000000000000000000000000000000000000000000000000000000003a"
  says: "the last head stores 58 producer signatures"
  for:
  - what
  - evidence-1
- id: "lastvalid"
  storage: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  slot: "0x20"
  is: "0x00000000000000000000000000000000000000000000000000000000600b4a27"
  says: "the last head's challenge window ended at 1611352615 (January 2021)"
  for:
  - evidence-1
  - justification
- id: "verifier"
  storage: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  slot: "0x4"
  is: "0x00000000000000000000000088f975d5a1153ea92af66e7c4292576a329c04b6"
  says: "ed25519 signatures go to the verifier at 0x88f975d5"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"]
  is: "3000000000000000000"
  says: "the contract holds 3 ETH"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-7a984235-rotate-signer-before-migrating
---

## What happens

This contract records block heads of the NEAR chain that a relayer submits against a 3 ETH lock. A wrong producer signature lets a challenger take that lock. A quantum attacker who forges the producers' signatures can record a false head that no challenge removes.

## Evidence

- [Storage](https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code) holds 58 producer signatures of the last head, stored in January 2021.
- Anyone can [add a head](https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code) after locking 3 ETH; a challenge fails when the signature verifies.

## Reviewer notes

### Mechanism

From the decompiled code and the bytecode. addLightClientBlock stores the next producers' signatures without checking them. challenge(address,uint256) checks one stored signature while the window is open: an ed25519 one through the verifier in slot 4, a secp256k1 one with ecrecover. It takes the relayer's lock only when the check fails. Forged signatures of either kind survive it. No relayer has submitted a head since January 2021. Rated LOW (exposure rubric): nothing shows that a contract in use reads its heads, and it holds only a relayer's own lock.

### Checks

- eth_getCode at block 26,700,000: 10,652 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x7a984235ee85d776eafaa1b0a09ce760748dd4a6: not verified
- value at block 26,700,000: 3.00 ETH + 1 priced token = $4,678
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
