---
id: contract-97d5621b-signer-quorum
format: 2
title: "Paused lock bridge would pay its coins out on two forgeable keys"
status: candidate
severity: MEDIUM
justification: "Once unpaused, two forged keys release 1% of each coin a day; the admin can hand control to another check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724900
contract:
  address: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x97d5621b50c8deb52cd4e188df008951e93d9df1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the admin role to a contract with a post-quantum check that sets fresh signers for one release at a time."
evidence_level: executed
checks:
- id: "release"
  selector: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  fn: "release(address,address,uint256,bytes32,bytes,bytes)"
  says: "the code has the function that pays out"
  for: ["what", "evidence-1", "notes"]
- id: "attester"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  fn: "attester()(address)"
  is: "0xcae58c3e556557fe1c64bc082f9c011e60488f34"
  says: "the first signer"
  for: ["what", "evidence-1", "notes"]
- id: "cosigner"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  fn: "cosigner()(address)"
  is: "0x094b6cdd90d9bd859d21e26cc274d76c8d2b8d0e"
  says: "the second signer"
  for: ["what", "evidence-1", "notes"]
- id: "admin-now"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  fn: "admin()(address)"
  is: "0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6"
  says: "the admin at the block"
  for: ["evidence-3", "justification", "action", "admin"]
- id: "admin-plain"
  code: "0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6"
  is: "empty"
  says: "the admin is a plain account"
  for: ["notes"]
- id: "set-signers"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  data: "0x91130aea000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000008ac0785b2524509700be4fef6459d816f54a80fb"
  from: "0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6"
  is: "0x"
  says: "the admin can replace both signers"
  for: ["evidence-3", "justification", "action"]
- id: "set-signers-other"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  data: "0x91130aea000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000008ac0785b2524509700be4fef6459d816f54a80fb"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "nobody else can"
  for: ["evidence-3", "justification"]
- id: "hand-over"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  data: "0x75829def000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6"
  is: "0x"
  says: "the admin can hand its role on"
  for: ["justification", "action", "notes"]
- id: "cap"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  fn: "defaultDailyCap()(uint256)"
  is: 10000000000000
  says: "the daily cap for a coin: 10,000,000 with 6 decimals"
  for: ["evidence-2", "justification", "notes"]
- id: "paused"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused"
  for: ["what", "evidence-2", "justification"]
- id: "unpause"
  call: "0x97d5621b50c8deb52cd4e188df008951e93d9df1"
  data: "0x3f4ba83a"
  from: "0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6"
  is: "0x"
  says: "the admin can end the pause"
  for: ["what", "evidence-2"]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md"
  says: "the record of the fork run: unpaused and with a coin, a forged release pays the daily cap, and a new admin contract ends that"
  for: ["what", "justification", "action", "evidence-2", "evidence-3", "notes"]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-8ac0785b-signer-quorum]
---

## What happens

This bridge is paused and has no coins yet. Once it runs, it releases coins to any caller who shows two ECDSA signatures, by its attester and its cosigner. A quantum attacker who derives both keys could then take 1% of every coin each day.

## Evidence

- [release](https://etherscan.io/address/0x97d5621b50c8deb52cd4e188df008951e93d9df1#code) is open to any caller and needs two ECDSA signatures, one by the attester and one by the cosigner; a wrong signer is refused.
- Only the pause holds this back, and [the admin](https://etherscan.io/address/0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6) can end it. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md) a forged release then paid out a new coin's daily cap, 1% of its supply.
- [The admin](https://etherscan.io/address/0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6) sets both signers. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md) a new admin contract set two fresh ones for one release; forged releases were refused.

## Reviewer notes

### Mechanism

Unverified code, the same as 0x8ac0785b apart from fixed values. release(token, to, amount, ref, attesterSig, cosignerSig) checks releaseDigest(token, to, amount, ref) against slot 6 (attester) and slot 7 (cosigner) and counts the amount against a daily cap per token. createToken, open to the launcher only, mints a coin's whole supply here. The fork run ended the pause and created one coin first.

Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26). A new contract with its own check can take over as admin. It removes every signer in use, and in one transaction it sets two fresh ones, makes one release and removes them. It never calls the fresh keys' accounts, so swapping their delegated code gains nothing. The admin is a plain account, so it has to hand over before its key can be forged. Rated by design, not by what it holds.

### Checks

- eth_getCode at block 26,724,900: 12,252 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,724,900: 0xe76a6c967b4aa6af290adef2c2edd4eac7084aa6
- Sourcify and Etherscan for 0x97d5621b50c8deb52cd4e188df008951e93d9df1: not verified
- value at block 26,724,900: 0.00 ETH + 0 priced tokens = $0
- Paused, and depositCount is 0. No call to it since block 26,640,000 (XATU), so it may have been replaced by 0x8ac0785b; nothing on chain says so, and the admin can still open it.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724900.
