---
id: contract-8ac0785b-signer-quorum
format: 2
title: "Lock bridge pays its coins out on two forgeable keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys release 1% of each coin every day; the admin can hand control to a contract with another check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-27
block: 26724900
contract:
  address: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8ac0785b2524509700be4fef6459d816f54a80fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4"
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
  selector: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  fn: "release(address,address,uint256,bytes32,bytes,bytes)"
  says: "the code has the function that pays out"
  for: ["what", "evidence-1", "notes"]
- id: "attester"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  fn: "attester()(address)"
  is: "0xe45711f0839bfa4e2b899507e4bb6299b1c9b0ed"
  says: "the first signer"
  for: ["what", "evidence-1", "notes"]
- id: "cosigner"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  fn: "cosigner()(address)"
  is: "0xac4fee1b418e5b75d6a3708e998c8455c51f60de"
  says: "the second signer"
  for: ["what", "evidence-1", "notes"]
- id: "admin-now"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  fn: "admin()(address)"
  is: "0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4"
  says: "the admin at the block"
  for: ["evidence-3", "justification", "action", "admin"]
- id: "admin-plain"
  code: "0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4"
  is: "empty"
  says: "the admin is a plain account"
  for: ["notes"]
- id: "set-signers"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  data: "0x91130aea000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000097d5621b50c8deb52cd4e188df008951e93d9df1"
  from: "0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4"
  is: "0x"
  says: "the admin can replace both signers"
  for: ["evidence-3", "justification", "action"]
- id: "set-signers-other"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  data: "0x91130aea000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000097d5621b50c8deb52cd4e188df008951e93d9df1"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: "nobody else can"
  for: ["evidence-3", "justification"]
- id: "hand-over"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  data: "0x75829def000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4"
  is: "0x"
  says: "the admin can hand its role on"
  for: ["justification", "action", "notes"]
- id: "cap"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  fn: "defaultDailyCap()(uint256)"
  is: 10000000000000
  says: "the daily cap for a coin: 10,000,000 with 6 decimals"
  for: ["evidence-2", "justification", "notes"]
- id: "open"
  call: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: ["what"]
- id: "coin-held"
  call: "0x47df8296335186038205a1fcc312ab2d80476f58"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8ac0785b2524509700be4fef6459d816f54a80fb"]
  is: 1000000000000000
  says: "the bridge holds the whole supply of OneCoin"
  for: ["what", "evidence-2", "whose"]
- id: "coin-supply"
  call: "0x47df8296335186038205a1fcc312ab2d80476f58"
  fn: "totalSupply()(uint256)"
  is: 1000000000000000
  says: "the supply of OneCoin is one billion"
  for: ["what", "evidence-2"]
- id: "coins"
  logs: "0x8ac0785b2524509700be4fef6459d816f54a80fb"
  topic: "0xf61043aa3b0b2949eb1b2bbc582d228b229b6245ee326da814041e5ed2c08752"
  from: 26661000
  to: 26661200
  count: 11
  says: "the bridge created 11 coins"
  for: ["what", "evidence-2"]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md"
  says: "the record of the fork run: a forged release pays the daily cap, and a new admin contract ends that"
  for: ["what", "justification", "action", "evidence-2", "evidence-3", "notes"]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-97d5621b-signer-quorum]
---

## What happens

This bridge holds the whole supply of 11 coins and releases them to any caller who shows two ECDSA signatures, by its attester and its cosigner. A quantum attacker who derives both keys takes 1% of every coin each day, and nothing backs what holders have on the other side.

## Evidence

- [release](https://etherscan.io/address/0x8ac0785b2524509700be4fef6459d816f54a80fb#code) is open to any caller and needs two ECDSA signatures, one by the attester and one by the cosigner; a wrong signer is refused.
- [OneCoin](https://etherscan.io/address/0x47df8296335186038205a1fcc312ab2d80476f58) sits here in full, one billion coins. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md) two test keys as signers released 10,000,000 of them, the day's cap, to a stranger.
- [The admin](https://etherscan.io/address/0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4) sets both signers. In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/d5a1ddcb033aec54044be87197793350dda56e07/new-bridges/README.md) a new admin contract set two fresh ones for one release; forged releases were refused.

## Reviewer notes

### Mechanism

Unverified code, read by its selectors and by running it. release(token, to, amount, ref, attesterSig, cosignerSig) checks releaseDigest(token, to, amount, ref) against slot 6 (attester) and slot 7 (cosigner), marks ref as released and counts the amount against a daily cap per token. createToken, open to the launcher only, mints a coin's whole supply here. A second release over the cap the same day is refused (0xcc70389d).

Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26). A new contract with its own check can take over as admin. It removes every signer in use, and in one transaction it sets two fresh ones, makes one release and removes them. It never calls the fresh keys' accounts, so swapping their delegated code gains nothing. The admin is a plain account, so it has to hand over before its key can be forged.

### Checks

- eth_getCode at block 26,724,900: 12,252 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,724,900: 0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4
- Sourcify and Etherscan for 0x8ac0785b2524509700be4fef6459d816f54a80fb: not verified
- value at block 26,724,900: 0.00 ETH + 0 priced tokens = $0
- Each of the 11 coins created in blocks 26,661,040 to 26,661,123 is held here in full (balanceOf and totalSupply, one by one). None has a price in tools/tokens.json.
- No deposit was ever made (depositCount is 0).
- Not in the run: any other chain, and what the coins are worth there.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26724900.
