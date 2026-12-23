---
id: contract-7c864e32-fixed-signer
format: 2
title: Hashrate rewards wait 90 days once two keeper keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two of three fixed keepers' accounts take real code; claimants cannot make them vouch and must wait 90 days.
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
action: Deploy a distributor whose keepers a function can replace, before two of the keepers' accounts take real code.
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
- id: real-call
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  data: '0xebf9c6df000000000000000000000000000000000000000000000000000000000000002000000000000000000000000049a4bcdd0c9cdbb72861711a81e88fafc39a54730000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000006aa35148d9728f0bb0ee824f0469e48ae498058d55f9ce01550a3689f87665aba25e776000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041a92b32b15a681be75cfb67bfb0dbe768d201619847ac27538c2e09e9362783ce24371a7f90a94a49970b604c518be2165ca5a67519ea6a9d7fbd90158d9e44a61c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a4513d879abaf7ae7992e65802a383603978549a0a6c6a50f63b2cae042fbe5864843e059d103bdf0673760b0017f0859efda05e6ce03fdc510da30c3f675e9b1b000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x49a4bcdd0c9cdbb72861711a81e88fafc39a5473'
  at: 25950664
  is: '0x'
  says: a real claim passes in the block before it was sent
  for:
  - what
  - evidence-1
- id: first-signature
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  data: '0xebf9c6df000000000000000000000000000000000000000000000000000000000000002000000000000000000000000049a4bcdd0c9cdbb72861711a81e88fafc39a54730000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000006aa35148d9728f0bb0ee824f0469e48ae498058d55f9ce01550a3689f87665aba25e776000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041a92b32b15a681be75cfb67bfb0dbe768d201619847ac27538c2e09e9362783ce14371a7f90a94a49970b604c518be2165ca5a67519ea6a9d7fbd90158d9e44a61c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a4513d879abaf7ae7992e65802a383603978549a0a6c6a50f63b2cae042fbe5864843e059d103bdf0673760b0017f0859efda05e6ce03fdc510da30c3f675e9b1b000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x49a4bcdd0c9cdbb72861711a81e88fafc39a5473'
  at: 25950664
  reverts_with: '0x42c8b573'
  says: the same claim with one digit of the first keeper signature changed is refused
  for:
  - what
  - evidence-1
  - justification
- id: second-signature
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  data: '0xebf9c6df000000000000000000000000000000000000000000000000000000000000002000000000000000000000000049a4bcdd0c9cdbb72861711a81e88fafc39a54730000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000006aa35148d9728f0bb0ee824f0469e48ae498058d55f9ce01550a3689f87665aba25e776000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041a92b32b15a681be75cfb67bfb0dbe768d201619847ac27538c2e09e9362783ce24371a7f90a94a49970b604c518be2165ca5a67519ea6a9d7fbd90158d9e44a61c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a4513d879abaf7ae7992e65802a383603978549a0a6c6a50f63b2cae042fbe5814843e059d103bdf0673760b0017f0859efda05e6ce03fdc510da30c3f675e9b1b000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x49a4bcdd0c9cdbb72861711a81e88fafc39a5473'
  at: 25950664
  reverts_with: '0x42c8b573'
  says: the same claim with one digit of the second keeper signature changed is refused
  for:
  - what
  - evidence-1
  - justification
- id: exit
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  data: '0x36b3fdc00000000000000000000000000000000000000000000000000000000000000003'
  from: "0x1111111111111111111111111111111111111122"
  is: '0x'
  says: at the block anyone can close rig 3 without a signature; it pays the rewards to the rig's owner
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: exit-shut
  call: "0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e"
  data: '0x36b3fdc00000000000000000000000000000000000000000000000000000000000000003'
  from: "0x1111111111111111111111111111111111111122"
  at: 26400000
  reverts_with: '0xb11904dc'
  says: the same call was refused less than 90 days after the last keeper heartbeat
  for:
  - what
  - justification
  - notes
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two fixed keepers of three sign each voucher; the claimant sends it and can't make them vouch. forceDeactivate pays the rewards out 90 days later, so nothing is locked."
  claims: "ecf94dbebfac26f7d20cecc0197757bdeb40e576e68f5cb104ca0c44516e7de2"
related: []
---

## What happens

Rig owners claim hashrate rewards in WBTC with a voucher two of three keepers sign; the keepers are fixed in the code. If two of those accounts take real code, claims fail and claimants cannot make them vouch. After 90 days without a keeper, anyone can close a rig, which pays its owner.

## Evidence

- [The claim](https://etherscan.io/tx/0x4f1fe14e2db4f516539938237a1bb9a817837cee2f4f1ae497adc45d4756ee7f) carries two keeper signatures; with one digit of either changed it is refused. No function replaces a keeper.
- The [first keeper](https://etherscan.io/address/0xeB7737900ED804ce1631F5307F270a69d1054E7f) and the other two have no code at the block.
- The [reward vault](https://etherscan.io/address/0x2c633bb51766f7e34baeFCe89bb40713AbECFb21) holds 14,934 WBTC units. The last keeper sign of life is over 90 days old, so closing a rig without a voucher works now.

## Reviewer notes

### Mechanism

The claim (0xebf9c6df) takes a voucher with two signatures, binds it to the caller, a 24-hour interval and a deadline, marks it used, and requires two different keepers among keeper0, keeper1 and keeper2, constants in the code; the vault then pays the claimant. Activation (0xa9339df4) takes the same two signatures. Two keepers also sign the heartbeat (0xcddfeb83), which stores the time and a Merkle root.

Two exits need no voucher. A claim by Merkle proof needs the root in slot 0x11, which is empty and is written only by the heartbeat. forceDeactivate(uint256), open to anyone 90 days after the last heartbeat, closes a rig and has the vault pay its accrued WBTC to the rig's stored owner. So keepers that no longer vouch stop claims and activations for 90 days, and then the rewards come out: liveness. Claimants send the calls and cannot make the keepers vouch: third-party.

### Checks

- eth_getCode at block 26,680,000: 11,531 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x7c864e327769ee5fee3cb548b182bfaf1ac2ce3e: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The keeper constants are in the compare routine (the bytecode check); the fallback root is empty at the block.
- The real claim, run one block earlier, passes, also with keeper2 replaced in the code, and is refused with keeper0 or keeper1 replaced: those two signed it.
- Rig 3 belongs to 0xd8b3d2c942d872c75c42f9be9448873475d7ec54. With a stand-in at the vault, forceDeactivate(3) asks it to pay 6,219 WBTC units to that address.
- The vault (0x2c633bb5) pays only when the distributor calls it, and its distributor is set once: the deployer's second call is refused. So nobody can empty it another way.
- Ruled out: ERC-1271 (no 1626ba7e); a setter (no keeper-management selector, no proxy).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
- 2026-12-23: confirmed for task #4723. Corrected: a voucher needs two of the three keepers, not one, and forceDeactivate is an exit without a voucher. The vault's code is read: only the distributor can move its WBTC.
