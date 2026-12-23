---
id: contract-7c864e32-fixed-signer
format: 2
title: Hashrate rewards cannot be claimed once the three keeper keys take real code
status: candidate
severity: INFORMATIONAL
justification: Works until the keepers' accounts take real code; they are fixed in the code and claimants cannot make them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Pay out the accrued rewards, or deploy a distributor whose keepers a function can replace, before the keepers' accounts take real code.
evidence_level: bytecode
checks:
- id: keepers-in-code
  bytecode: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  has: 6001600160a01b039081167f000000000000000000000000eb7737900ed804ce1631f5307f270a69d1054e7f82168114918215612b4a575b8215612b2257505090565b7f000000000000000000000000762224718b6b4893eb0c5ec21755983656ec1f321614
  says: the keeper check compares an address with keeper constants written into the runtime code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: keeper0
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  fn: keeper0()(address)
  is: "0xeB7737900ED804ce1631F5307F270a69d1054E7f"
  says: the first keeper
  for:
  - evidence-2
- id: keeper0-code
  code: "0xeb7737900ed804ce1631f5307f270a69d1054e7f"
  is: empty
  says: the first keeper has no code
  for:
  - evidence-2
- id: keeper1-code
  code: "0x8d98931a43c2357a202fd65469b817f492eece6f"
  is: empty
  says: the second keeper has no code
  for:
  - evidence-2
- id: keeper2-code
  code: "0x762224718b6b4893eb0c5ec21755983656ec1f32"
  is: empty
  says: the third keeper has no code
  for:
  - evidence-2
- id: root
  storage: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  slot: "0x11"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the fallback Merkle root is empty, so no claim passes without a keeper voucher
  for:
  - what
  - notes
- id: mode
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  fn: fallbackMode()(uint8)
  is: "2"
  says: the last keeper heartbeat is more than 90 days old
  for:
  - notes
- id: vault-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args:
  - "0x2c633bb51766f7e34baefce89bb40713abecfb21"
  is: "14934"
  says: the reward vault holds 14,934 WBTC units
  for:
  - evidence-3
- id: vault
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  fn: vault()(address)
  is: "0x2c633bb51766f7e34baeFCe89bb40713AbECFb21"
  says: the reward vault
  for:
  - evidence-3
- id: no1271
  bytecode: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: claim
  tx: "0x4f1fe14e2db4f516539938237a1bb9a817837cee2f4f1ae497adc45d4756ee7f"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a claimant, not a keeper, claimed WBTC through the delegation manager
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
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

This distributor pays hashrate rewards in WBTC from its vault when a claimant submits a voucher signed by one of three keeper keys, written into its code. If those keys' accounts take real code, claims fail: claimants cannot make them vouch, and the voucher-free fallback is empty.

## Evidence

- [The keeper check](https://etherscan.io/address/0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e#code) compares the voucher's signer with three constants in the code; there is no setter and no proxy.
- The [first keeper](https://etherscan.io/address/0xeB7737900ED804ce1631F5307F270a69d1054E7f) and the other two have no code at the block.
- The [reward vault](https://etherscan.io/address/0x2c633bb51766f7e34baeFCe89bb40713AbECFb21) holds 14,934 WBTC units.

## Reviewer notes

### Mechanism

The claim (0xebf9c6df) requires the claimant as caller, a 24-hour interval and a deadline, marks the voucher used, recovers its signer and requires it to be one of keeper0, keeper1 and keeper2, immutables in the code; the vault then pays the claimant. A fallback claim needs no voucher but a Merkle proof against the root in slot 0x11, which is empty and is written only by a keeper-signed heartbeat. Claimants send the calls and cannot make the keepers vouch: third-party.

### Checks

- eth_getCode at block 26,680,000: 11,531 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The keeper constants are in the compare routine (the bytecode check); the fallback root is empty at the block.
- Ruled out: ERC-1271 (no 1626ba7e); a setter (no keeper-management selector, no proxy).

### Questions

- Whether one keeper's voucher is enough, and who can withdraw from the vault: the vault's own code was not read, so the rewards may not be locked.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
