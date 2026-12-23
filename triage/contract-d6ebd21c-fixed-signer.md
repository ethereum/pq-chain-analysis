---
id: contract-d6ebd21c-fixed-signer
format: 2
title: Bridge releases stop if its fixed guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Six of eight guardians must sign each release; relayers cannot make migrated guardians vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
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
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Move the guardian set to keys that stay plain accounts, or to a post-quantum scheme, with a guardian upgrade before they migrate.
evidence_level: bytecode
checks:
- id: release
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: 631347399b
  says: the dispatcher has release(bytes)
  for:
  - what
- id: recover
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: 6020604051602081039080840390855afa15
  says: the signature loop calls ecrecover
  for:
  - what
  - evidence-1
- id: guardian-compare
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: 5b87826000015160ff168151811061254b5761254b612d63565b60200260200101516001600160a01b0316816001600160a01b03161461258c57
  says: each recovered address must equal the guardian at the signature's index
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: 6003612782836002612c0b565b61278c9190612c22565b6109ce906001612c57565b
  says: the quorum is two thirds of the guardians plus one
  for:
  - justification
  - notes
- id: no1271
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
  - justification
- id: set-upgrade
  bytecode: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  has: 5081516002805463ffffffff60a81b1916600160a81b63ffffffff90931692830217905560208301
  says: the guardian set index is written in one place, the guardian-signed set upgrade
  for:
  - what
  - action
  - evidence-2
  - notes
- id: index
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  fn: currentGuardianSetIndex()(uint32)
  is: 1
  says: guardian set 1 is current
  for:
  - evidence-2
  - notes
- id: guardians
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  data: "0xfb3ac7a10000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000029851d77b4b5b095cd10f85ad76ee917dcf0f0ac000000000000000000000000ba56d1cec76b461b7aeb04a559350962070b5f7f000000000000000000000000c0a9fc250cfe2ae8ebfb6704777e6be4fbe3e3740000000000000000000000006f7196e8448415f667b32cf162e8689f98e6a9870000000000000000000000004dc932582668dbfeb24c03b22701f7e93ad533200000000000000000000000006d63947627cac07bb863d36e015a714099a57359000000000000000000000000849f4e9e2420e115fa6e6715f53279af0a679c3900000000000000000000000098fffdec75284d77433404c1c0fc9f90abb58a9c"
  says: guardian set 1 has eight keys and no expiry
  for:
  - what
  - evidence-2
  - justification
- id: paused
  call: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  fn: paused()(bool)
  is: true
  says: the bridge is paused at the block
  for:
  - evidence-3
  - notes
- id: fees
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  is: "10000"
  says: the bridge holds 0.01 USDT
  for:
  - evidence-3
  - notes
- id: sample
  tx: "0xbb9e23602c29ecf9c8d3f1947af9d104cd2180d090a16f8d8206087ec6c853e7"
  to: "0xd6ebd21c3df90c9175ebdc8d6b377a9361604892"
  ok: true
  says: a relayer that is not a guardian released tokens with a guardian-signed message
  for:
  - what
  - evidence-1
  - notes
- id: g1-empty
  code: "0x29851d77b4b5b095cd10f85ad76ee917dcf0f0ac"
  is: empty
  says: the first guardian has no code at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code that has not vouched, and only the signer's own code can vouch
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge releases tokens on Ethereum when a relayer shows a message signed by 6 of its 8 guardians, recovered with ecrecover. Guardians whose accounts take real code stop counting; with three gone, releases stop until the guardians sign a new set, and relayers cannot make them vouch.

## Evidence

- [The release check](https://etherscan.io/address/0xd6ebd21c3df90c9175ebdc8d6b377a9361604892#code) requires each recovered address to equal the guardian at its index; there is no ERC-1271 path.
- [The guardian set](https://etherscan.io/address/0xd6ebd21c3df90c9175ebdc8d6b377a9361604892#code) changes only through a set upgrade signed by the current guardians; the admin cannot change it.
- The [bridge](https://etherscan.io/address/0xd6ebd21c3df90c9175ebdc8d6b377a9361604892) is paused at the block and holds 0.01 USDT in fees.

## Reviewer notes

### Mechanism

A Wormhole-style lock and release bridge (unverified, 12,147 bytes, no proxy). lock (0x6dc1b4a4) takes tokens into custody; release(bytes) (0x1347399b) parses a signed message, checks guardian index order and low s, recovers each signature with ecrecover, compares it with keys[index], and needs n*2/3+1 signatures (6 of 8 for set 1) before paying out of custody. Guardian sets live in a mapping at slot 3; the index in bits 168 to 199 of slot 2 is written only by submitGuardianSetUpgrade (0x93c4f8d3), which runs the same verifier. setPauser, pause and unpause write other bits of slot 2; the admin functions write other slots. Relayers send release, not the guardians. A guardian whose account takes real code recovers to nothing; only its own code could vouch, which a relayer cannot run first: unfixed third-party. Before that, the guardians can sign an upgrade to new keys: a remedy by the signers themselves, so INFORMATIONAL, liveness.

### Checks


- eth_getCode at block 26,680,000: 12,147 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,680,000: 0xe49bd2571a549e8797be649229f62891fe300d0e
- Sourcify and Routescan for 0xd6ebd21c3df90c9175ebdc8d6b377a9361604892: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $0
- Static reachability with stack tracking from every dispatcher entry: only submitGuardianSetUpgrade writes slot 3 or the index bits of slot 2.
- custody(USDT) is 0 and the USDT held is all accrued fees, so nothing is held for users today; the stake is liveness.
- Admin and pauser 0xe49bd257 can pause and unpause, not change guardians.
- Ruled out: ERC-1271 (no 1626ba7e); an admin setter of the guardians (none reaches slot 3).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: filed for task #4674 on the lead's ruling for fixed validator sets: the set changes only by its own signatures.
