---
id: contract-537dfc2d-rotate-signer-before-migrating
format: 2
title: Settlement contract's withdrawals stop if an administrator key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an administrator moves its account to real code; the credential manager can store new keys first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x537dfc2d44f045db5a5a6d20073467d176a17a4a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x537dfc2d44f045db5a5a6d20073467d176a17a4a#code
  proxy_of: "0xa73adf342374c8d913ba644d7d082a628773b7bf"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Store new administrator keys with setGovernanceSnapshot before an administrator's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a73adf342374c8d913ba644d7d082a628773b7bf'
  says: the EIP-1967 slot names the logic 0xa73adf34
  for:
  - what
- id: admin-0
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: administrators(uint256)(address)
  args:
  - 0
  is: '0x0ceE7433bB4b9ecc4929328bBB4D955639ba8BB8'
  says: the first stored administrator key is 0x0cee7433
  for:
  - what
  - evidence-1
- id: admin-1
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: administrators(uint256)(address)
  args:
  - 1
  is: '0xbe3B0916f6d95A765801961ff87dE312FdEaE149'
  says: the second stored administrator key is 0xbe3b0916
  for:
  - what
  - evidence-1
- id: admin-0-code
  code: '0x0cee7433bb4b9ecc4929328bbb4d955639ba8bb8'
  is: empty
  says: the first administrator's account has no code today
  for:
  - justification
- id: admin-1-code
  code: '0xbe3b0916f6d95a765801961ff87de312fdeae149'
  is: empty
  says: the second administrator's account has no code today
  for:
  - justification
- id: quorum
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: withdrawalQuorum()(uint16)
  is: 2
  says: a withdrawal needs two administrator signatures
  for:
  - what
  - evidence-1
  - notes
- id: plain-recover
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: 5f526020604060805f60015afa50
  says: the recovery the withdrawal and settlement paths use is a bare ecrecover call, with no code-size test
  for:
  - what
  - evidence-1
  - notes
- id: withdraw-sig
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x51c84123000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000ffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x8baa579f'
  at: 26590000
  says: a withdrawal with two made-up signatures passes every earlier guard and is refused as InvalidSignature
  for:
  - what
  - evidence-1
  - notes
- id: governance-1271
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: 873b1561592e5750936064938a80948a9b9c9460209b9a9998630b135d3f60e11b8a
  says: the governance checker tests the signer's code size and sends a signer with code to ERC-1271 (selector built by a shift)
  for:
  - notes
- id: entry-0-operator
  storage: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  slot: '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a8'
  is: '0x0000000000000000000000004319530784947b96f95f78e20a25d66729da39ce'
  at: 26590000
  says: the first word of the first stored pair is the governance key 0x43195307
  for:
  - notes
- id: entry-0-admin
  storage: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  slot: '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2a9'
  is: '0x0000000000000000000000000cee7433bb4b9ecc4929328bbb4d955639ba8bb8'
  at: 26590000
  says: its second word is the administrator key the withdrawal path compares with
  for:
  - notes
- id: manager
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: credentialManager()(address)
  is: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  says: the contract names credential manager 0x5108fcbd
  for:
  - evidence-2
  - action
- id: snapshot-manager
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x34c414ba000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001d800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004319530784947b96f95f78e20a25d66729da39ce0000000000000000000000000cee7433bb4b9ecc4929328bbb4d955639ba8bb8000000000000000000000000ed3e8c32551fee5fa2f0b535889e9460327830ae000000000000000000000000be3b0916f6d95a765801961ff87de312fdeae1490000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de2ae72a89008acf0f0919d0df40bb080af64b5f'
  from: '0x5108fcbdd62b56d6b383ed9145b9594c0539d23e'
  is: 0x
  at: 26590000
  says: the credential manager's setGovernanceSnapshot call, here with the current key set, succeeds at the block
  for:
  - what
  - justification
  - action
  - evidence-2
- id: snapshot-other
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x34c414ba000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001d800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000020000000000000000000000004319530784947b96f95f78e20a25d66729da39ce0000000000000000000000000cee7433bb4b9ecc4929328bbb4d955639ba8bb8000000000000000000000000ed3e8c32551fee5fa2f0b535889e9460327830ae000000000000000000000000be3b0916f6d95a765801961ff87de312fdeae1490000000000000000000000000000000000000000000000000000000000000001000000000000000000000000de2ae72a89008acf0f0919d0df40bb080af64b5f'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x26b672e5'
  at: 26590000
  says: the same call from any other address is refused
  for:
  - evidence-2
- id: upgrade-latch
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: 5f5160206159ed5f395f51905f5280546001600160a01b0319166001600160a01b03929092169182179055
  says: executeUpgrade stores the new logic into the upgrade-authority slot, the one place the code writes it
  for:
  - notes
- id: upgrade-needs-op
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x0f60e0140000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0xbbf86c27'
  at: 26590000
  says: executeUpgrade with an operation id that was never scheduled is refused
  for:
  - notes
- id: no-events
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  fn: eventCount()(uint256)
  is: 0
  says: the contract's event counter reads zero at the block
  for:
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6652
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
- id: proxy-runtime
  bytecode: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  has: 363d3d373d3d363d7f360894a13ba1a3210667c828492db98dca3e2076cc3735
  says: the proxy's runtime is a fixed 61-byte stub that loads the EIP-1967 slot by constant, with no admin path
  for:
  - notes
- id: upgrade-sel
  bytecode: '0xa73adf342374c8d913ba644d7d082a628773b7bf'
  has: 4f1ef286
  says: the implementation carries an upgradeToAndCall path
  for:
  - notes
- id: upgrade-refused
  call: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  data: '0x4f1ef286000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xc8ab00cf'
  at: 26590000
  says: upgradeToAndCall from an unrelated address reverts UpgradeNotAuthorized at the block
  for:
  - notes
- id: upgrade-authority
  storage: '0x537dfc2d44f045db5a5a6d20073467d176a17a4a'
  slot: '0xf867a70a81c0f09f508977aa8d8ac970d4d33d3b31856687e67d983417688a05'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26590000
  says: the upgrade-authority slot reads zero at the block, so upgradeToAndCall alone refuses every target
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2ac77-4389-76f1-ab01-8fcd73a909a8"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a263b9-afa0-74db-b38b-7e89187341e5, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers with a bare ecrecover against the two administrator keys (quorum 2) and passes every earlier guard at the block; the credential manager's snapshot call succeeds."
  claims: "4091a4bba1c6b40821f96bd31915da21fa3040d4becde731dad5454de0013db7"
related: []
---

## What happens

This settlement contract pays withdrawals only on ECDSA signatures of its two administrator keys, with no ERC-1271 path. The path is live at the block. If an administrator's account takes real code, withdrawals stop until the credential manager stores new keys.

## Evidence

- The [logic](https://etherscan.io/address/0xa73adf342374c8d913ba644d7d082a628773b7bf#code) recovers withdrawal signatures with a bare ecrecover and needs both administrator keys, 0x0cee7433 and 0xbe3b0916.
- Only the credential manager 0x5108fcbd can store a new key set on the [contract](https://etherscan.io/address/0x537dfc2d44f045db5a5a6d20073467d176a17a4a#code); others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xa73adf34. Slot 10 holds two pairs of keys: the first word of each (0x43195307, 0xed3e8c32) is a governance key, the second (0x0cee7433, 0xbe3b0916) is what administrators(uint256) returns. The logic has two signature checkers. withdraw (0x51c84123) checks its quorum, deadline and per-account nonce, then recovers each signature with a bare ecrecover (0x50da) and counts distinct results found among the second words (0x436d) against withdrawalQuorum (2); executeAtomicSettlement and executeBatchSettlements recover one signature per settlement the same way, for callers in a settler map. The governance calls (the entries that take signer and signature lists) go through another checker (0x58c4): it compares the first words or the security council list (0xde2ae72a), and it sends a signer that has code to ERC-1271 instead of ecrecover, so those calls survive a signer's migration if its code answers.

setGovernanceSnapshot (0x34c414ba) rewrites both lists and the thresholds; it takes only the credential manager in slot 1. The proxy's runtime is a fixed 61-byte stub. upgradeToAndCall refuses every caller while the upgrade-authority slot (starts f867a70a) is zero; that slot is written only inside executeUpgrade, which stores the new logic there and clears it in the same call, and runs only an operation recorded earlier. Under EIP-8151 an administrator key whose account has real code is not recovered.

### Checks

- EIP-1967 implementation slot at block 26,590,000: 0xa73adf342374c8d913ba644d7d082a628773b7bf; neither is verified on Sourcify or Blockscout.
- Runtime code of the logic read at the block and disassembled: the callers of 0x50da are withdraw and the settlement helper; the only caller of 0x58c4 is the governance group check; the authority slot has one store of a new value (in executeUpgrade) and two clears.
- getGovernanceSnapshot and slots 9 and 10 at the block: committee threshold 2, council threshold 1, withdrawal quorum 2; both administrator accounts have no code.
- Probes at the block: withdraw with two made-up signatures reverts InvalidSignature, so the quorum, deadline and nonce guards pass; setGovernanceSnapshot with the current set succeeds from the credential manager and reverts 0x26b672e5 from another address.
- No signed call was found to trace. The plain selector 0x1626ba7e is absent; the logic builds it by a shift. Function names are those a signature database gives for the selectors.

### History

- 2026-12-09: scaffolded and judged from bytecode (task #558, row 193).
- 2026-12-10: parithosh:01a25f3a (GLM) read the upgrade path (task #1146): upgradeToAndCall is gated on an authority slot that reads zero, so it reverts for every caller probed.
- 2026-12-11: reading for #1733: the governance calls have an ERC-1271 path; the ECDSA-only check is on withdrawals and settlements, against the administrator keys. Card rewritten; the three questions settled.
