---
id: contract-52c2816f-rotate-signer-before-migrating
format: 2
title: Order router refuses its signer's signature once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and an admin can grant the role to a
  new address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x52c2816fb73a7900fb23ed804083d5875f58b0d4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a fresh address and use it before this signer's account takes on real code.
evidence_level: bytecode
checks:
- id: recover-ecdsa
  bytecode: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  has: '0x45434453413a20696e76616c6964207369676e6174757265'
  says: the code recovers signatures with the standard ECDSA recovery and its invalid-signature revert
  for:
  - evidence-1
  - what
- id: recover-call
  bytecode: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  has: '0x60015afa'
  says: the recovery precompile is called with all remaining gas, no fixed amount
  for:
  - notes
- id: role-slot
  bytecode: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  has: '0x9e3e2fcde984ee4e99e4b5a47d0c0dbfc9bb7755c1ead80025fb8d9e629d32c7'
  says: the recovered address is looked up in the stored signer role's member set
  for:
  - evidence-1
  - what
- id: err-auth
  bytecode: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  has: '0x08aa4a4be82aaa89'
  says: a recovered address outside the role reverts the signed call with ERR_AUTH
  for:
  - evidence-1
  - what
- id: signer-role
  call: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  - '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: true
  says: 0xffc6959c... holds the stored signer role
  for:
  - justification
  - what
- id: paused-off
  call: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: paused(address)(bool)
  args:
  - '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: false
  says: the signer is not paused, so the signed path is open
  for:
  - notes
- id: signer-eoa
  code: '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: empty
  says: the signer account holds no code today, so its signature still recovers
  for:
  - notes
- id: role-admin
  call: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: only the default admin role can grant or revoke the signer role
  for:
  - action
  - what
- id: admin-live
  call: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xeb8ede5032974ab82d1f4067bb8597193577cc23'
  is: true
  says: an address other than the deployer holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0xeb8ede5032974ab82d1f4067bb8597193577cc23'
  min: 1
  says: that admin is an active account able to send transactions
  for:
  - notes
- id: grant
  tx: '0x1c5a268ef249b5dd276b2300f891bccce3d8c16894834d7505fb45c4490e1d36'
  to: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  ok: true
  says: the signer role was granted to the address that holds it
  for:
  - notes
- id: handover
  tx: '0xa9a81fa8929978eb1707f8f1797aaf67cef009aaec44a318b497ceafbd1d32db'
  to: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  ok: true
  says: the deployer renounced the default admin role
  for:
  - evidence-2
- id: use
  tx: '0xb2ee5eb8fb0a9218e9c590354b774e267b90c93fd9a60c56adb09e1c6a986f1c'
  to: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  ok: true
  says: an order call through the router, sent by the role holder, in August 2023
  for:
  - evidence-3
- id: lastblock
  call: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: lastBlock(address)(uint256)
  args:
  - '0xffc6959cb311a90c94abc808b4766a656c044479'
  is: 17867595
  says: the router's last-activity record for its signer still points at the August 2023 order block
  for:
  - evidence-3
  - what
- id: exchange
  call: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  data: '0xe829a91b'
  is: '0x000000000000000000000000d97dcd2090439ff0829a9a60080b6b3bf35ffe20'
  says: the stored exchange contract the signed functions forward to
  for:
  - notes
- id: no-1271
  selector: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no ERC-1271 path for signers whose accounts hold code
  for:
  - notes
- id: no-1271-legacy
  selector: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no legacy contract-signature path either
  for:
  - notes
- id: one-grant
  logs: '0x52c2816fb73a7900fb23ed804083d5875f58b0d4'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x7213dcbe3330e61d166a3c868e430fa64c989ee2025c0177f257746fb2588a80'
  from: 17817210
  count: 1
  says: the signer role was granted exactly once since the contract's creation, in the transaction the grant check
    cites
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52c2816f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Order router: the signed cancel recovers an ECDSA signature and requires the recovered address
    to hold a stored signer role that only the default admin can change; the admin is a live account, so the role
    can move. INFORMATIONAL PQ-17 notice, not LOW: nothing breaks unless that signer account takes real code; the
    signed path is open (role granted, holder unpaused) but its last use is August 2023, which the card says. The
    author''s open question about a second role holder was answered by the reader with a whole-life log scan: the
    role was granted exactly once, at block 17,817,214, to the address that holds it; a logs check now backs it.
    Refuter agreed; the question is the only correction.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the signed cancel recovers with the precompile and requires the recovered address to hold the stored signer role, the whole-life log scan shows the role granted exactly once to the holder at the block, and a live default admin can grant it anew"
  claims: "4ae086e01489c347244e7a86c38b5a2932f385414d4dfab9702664cb84b37bf4"
related: []
---

## What happens

The router recovers an ECDSA signature on its signed cancel and requires the recovered address to hold its stored signer role. If that signer's account takes real code, the recovery fails and the path stays down until the role moves to a new address. Its last-use record points to August 2023.

## Evidence

- The [router's code](https://etherscan.io/address/0x52c2816fb73a7900fb23ed804083d5875f58b0d4#code) recovers each signature with ECDSA and rejects any recovered address outside the stored signer role.
- The [admin](https://etherscan.io/tx/0xa9a81fa8929978eb1707f8f1797aaf67cef009aaec44a318b497ceafbd1d32db) that can replace the signer role received it from the deployer, who then renounced it.
- The router's own [last-activity record](https://etherscan.io/address/0x52c2816fb73a7900fb23ed804083d5875f58b0d4) for its signer still points to the August 2023 order call.

## Reviewer notes

### Mechanism

Two entry points gate on a stored signer role (an access-control role whose member set lives in storage). The signed cancel (selector 0xfefe710a) hashes keccak256(abi.encode(address, address, orders)) and recovers it with the standard 65-byte ECDSA recovery (v 27/28), then requires the recovered address to hold role 0x7213dcbe... and not to be paused, reverting "ERR_AUTH" otherwise; it then forwards a cancel to the exchange stored in slot 13 (0xd97dcd20...) and pays from the vault stored in slot 1 (0x49b0d01b...). The order call (selector 0x02f3501a) applies the same role check to an address taken from the order, requires the caller to be unpaused or hold the operator role 0xbdedc6cf..., and forwards to that exchange; it recovers nothing itself. The member set is written only by grantRole and revokeRole, both gated on the default admin role: the deployer 0x0103c45a... granted the signer role to 0xffc6959c... (which also holds the operator role), granted the admin role to 0xeb8ede50..., and renounced it. Under the fork the recovery precompile returns nothing for an account with real code, so a migrated signer's cancel reverts "ERR_AUTH"; granting the role to another address restores a path, but the migrated key itself never recovers here again. The explorer's transaction history shows ten transactions in all: seven role grants, one admin renunciation, two operator settings, and the one order call of August 2023.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the code hands the precompile all remaining gas, so the fixed-gas issue does not apply.
- Ruled out: An ERC-1271 path for signers whose accounts hold code: neither the final nor the legacy magic selector appears in the code.
- Ruled out: The re-checked-signature issue: the signature is checked in the same call that uses it, so nothing is relied on between signature and use.
- Ruled out: A sender-gas issue: no transaction of this contract is in the study's replay record, and its last use is from August 2023.
- Ruled out: A dead path: the signer role is granted, its holder is not paused, and a live admin can change the set, so the signed path is open.
- Ruled out: The order call's own recovery happens in the exchange contract it forwards to, not in this code; this row is about the router's own recovery only.
- Ruled out: A second holder of the signer role: its grant event was emitted exactly once in the contract's life, at block 17,817,214, naming the address that holds it at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
