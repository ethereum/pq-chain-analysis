---
id: contract-d6ebd21c-signer-quorum
format: 2
title: "Bridge releases custody on six of eight guardians' forgeable signatures"
status: confirmed
severity: CRITICAL
justification: "Six forged keys release everything; the guardians can sign the funds out to a new bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd6ebd21c3df90c9175ebdc8d6b377a9361604892#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe49bd2571a549e8797be649229f62891fe300d0e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the bridge paused, and reopen under a contract that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "release"
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: "631347399b"
  says: "the dispatcher has release(bytes)"
  for: [what]
- id: "recover"
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: "6020604051602081039080840390855afa15"
  says: "the signature loop calls ecrecover"
  for: [what, evidence-1, justification, action]
- id: "guardian-compare"
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: "5b87826000015160ff168151811061254b5761254b612d63565b60200260200101516001600160a01b0316816001600160a01b03161461258c57"
  says: "each recovered address must equal the guardian at the signature's index"
  for: [what, evidence-1, justification]
- id: "set-upgrade"
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: "5081516002805463ffffffff60a81b1916600160a81b63ffffffff90931692830217905560208301"
  says: "the guardian set index is written in one place, the guardian-signed set upgrade"
  for: [what, action, evidence-2, notes]
- id: "index"
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  fn: "currentGuardianSetIndex()(uint32)"
  is: 1
  says: "guardian set 1 is current"
  for: [evidence-2, notes]
- id: "guardians"
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  data: "0xfb3ac7a10000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000029851d77b4b5b095cd10f85ad76ee917dcf0f0ac000000000000000000000000ba56d1cec76b461b7aeb04a559350962070b5f7f000000000000000000000000c0a9fc250cfe2ae8ebfb6704777e6be4fbe3e3740000000000000000000000006f7196e8448415f667b32cf162e8689f98e6a9870000000000000000000000004dc932582668dbfeb24c03b22701f7e93ad533200000000000000000000000006d63947627cac07bb863d36e015a714099a57359000000000000000000000000849f4e9e2420e115fa6e6715f53279af0a679c3900000000000000000000000098fffdec75284d77433404c1c0fc9f90abb58a9c"
  says: "guardian set 1 has eight keys and no expiry"
  for: [what, evidence-2, justification]
- id: "paused"
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for: [notes]
- id: "unpause"
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  data: "0x3f4ba83a"
  from: "0xe49bd2571a549e8797be649229f62891fe300d0e"
  is: "0x"
  says: "the admin can end the pause by a direct call"
  for: [notes]
- id: "unpause-no"
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  data: "0x3f4ba83a"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x7bfa4b9f"
  says: "another account's unpause reverts with the admin-gate error"
  for: [notes]
- id: "custody"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"]
  is: 10000
  says: "the 0.01 USDT left in custody at the block, after the sample release paid its 8,991,000 USDT out"
  for: [what, notes]
- id: "admin-live"
  nonce: "0xe49bd2571a549e8797be649229f62891fe300d0e"
  min: 1
  says: "the admin account has sent transactions"
  for: [notes]
- id: "sample"
  tx: "0xbb9e23602c29ecf9c8d3f1947af9d104cd2180d090a16f8d8206087ec6c853e7"
  to: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  ok: true
  says: "a relayer that is not a guardian released tokens with a guardian-signed message"
  for: [what, evidence-3, notes, justification, action]
- id: "no-proxy"
  storage: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the implementation slot is empty: this code is not behind a proxy"
  for: [justification, notes]
- id: "no-upgrade"
  selector: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgrade function, so the ECDSA check stays"
  for: [justification, action, notes]
- id: "g1"
  nonce: "0x29851d77b4b5b095cd10f85ad76ee917dcf0f0ac"
  is: 0
  says: "the first guardian has sent no transaction from its account"
  for: [notes]
- id: "g2"
  nonce: "0xba56d1cec76b461b7aeb04a559350962070b5f7f"
  is: 0
  says: "neither has the second"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the real release moved 8,991,000 USDT to the recipient its message names, the six-of-eight ecrecover comparison is in the bytecode, and only the live admin's unpause passes"
  claims: "b1aaafcfd476ed676bdad0564e6d8704ea0203c423ea8ca4f710a6a38b10475f"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout or release path is checked at the block, and the rating now follows R1/R2 (the owner, 2026-12-25): the forgeable signers paying the pool out is not a fix, and the fix the card names is the contract's own administration"
  claims: "0ad96d7da122514c157341f4d62270aaaba47909ec73572a37a8b048aa690c06"
related:
- contract-d6ebd21c-fixed-signer
---

## What happens

This bridge takes tokens into custody and releases them when six of its own eight guardians sign a message with ECDSA. Anyone sends it. A quantum attacker who derives six keys can release everything in custody and install its own guardians.

## Evidence

- [Unverified code](https://etherscan.io/address/0xd6ebd21c3df90c9175ebdc8d6b377a9361604892#code): release recovers each signature with ecrecover and compares it with the guardian at its index.
- [submitGuardianSetUpgrade](https://etherscan.io/address/0xd6ebd21c3df90c9175ebdc8d6b377a9361604892#code) replaces the guardians on six of their own signatures; no other function writes the set.
- A [relayer's release](https://etherscan.io/tx/0xbb9e23602c29ecf9c8d3f1947af9d104cd2180d090a16f8d8206087ec6c853e7) paid out on a guardian-signed message in September 2026.

## Reviewer notes

### Mechanism

Unverified code. release(bytes) parses a message, recovers each signature with ecrecover, compares it with the guardian at its index and needs n*2/3+1 of them, six of eight, before paying out of custody. submitGuardianSetUpgrade installs a new set on the same signatures and is the only writer of the set. The admin (0xe49bd257, live) can pause, unpause and set tokens, and only the admin's unpause passes; the bridge is paused at the block. It is not a proxy and has no upgrade function, so no call changes the ECDSA check. The last release was in block 26,061,448 (26 September 2026), a day after the guardians last changed their set; none of the eight guardian accounts has sent a transaction. Rated CRITICAL (exposure rubric): six forged keys release custody, the code cannot change (no upgrade function), and by R1/R2 (the owner, 2026-12-25) neither the forgeable signers paying the pool out nor the admin’s pause, which only closes the bridge, is a fix.

### Checks

- eth_getCode at block 26,700,000: 12,147 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xe49bd2571a549e8797be649229f62891fe300d0e
- Sourcify and Etherscan for 0xd6ebd21c3df90c9175ebdc8d6b377a9361604892: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0 (0.01 USDT in custody, read by the custody check)
- Ruled out: the pause protecting later deposits: the admin can end it by a direct call, and no other account's unpause passes.
- Ruled out: a balance-move replay of the release at the block: it reverts while the pause stands, and with the pause cleared by a state diff a guard the code keeps after the pause still refuses the replayed message, so the payout proof is the real release 0xbb9e2360 (8,991,000 USDT to the recipient its message names) beside the bytecode's six-of-eight ecrecover comparison.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rated CRITICAL in the first draft, MEDIUM since the lead's ruling on live signers on #5187 (step 3): six of eight guardians can sign the funds out.
- 2026-12-25: confirmed by a second reader: the admin's unpause gate, the custody balance and the admin's liveness read at the block; CRITICAL: R1/R2 (the owner, 2026-12-25) — the forgeable signers paying the pool out and the admin’s pause are not a fix, and the code cannot change.
- 2026-12-25: rated by R1/R2, the owner, 2026-12-25.
