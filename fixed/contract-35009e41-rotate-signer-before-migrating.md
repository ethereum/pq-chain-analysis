---
id: contract-35009e41-rotate-signer-before-migrating
format: 2
title: Game pool's claim signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the permitter account moves to real code; the team can install a new permitter key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x35009e41121ffebaa412e4c257d5634daf8bf0b1#code
  proxy_of: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfab383d576f48d9ab41a2fd6efcbbc47d4f8872a'
value:
  usd: 1857
  basis: held
activity: {}
impact: liveness
action: Install a new permitter key with setPermitter before the current permitter's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  says: the proxy runs implementation 0xc38eb82a
  for:
  - notes
- id: permitter
  storage: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  slot: '0x3'
  is: '0x0000000000000000000000004044a447f4b5f45e9ed29899c2daef9f626143e1'
  says: the stored permitter is 0x4044a447
  for:
  - justification
  - what
- id: permitter-code
  code: '0x4044a447f4b5f45e9ed29899c2daef9f626143e1'
  is: empty
  says: the permitter is a plain account today
  for:
  - what
- id: sel-claim
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 632e4dbe8f
  says: the implementation dispatches the claim 0x2e4dbe8f
  for:
  - what
- id: sel-cancel
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 63c8543019
  says: the implementation dispatches the signed cancel 0xc8543019
  for:
  - what
- id: ecr
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 805260015afa156112335781
  says: the recovery is a staticcall to precompile 1 with all but 1/64 of the gas
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: sel-set
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 6348b103c5
  says: the implementation dispatches setPermitter 0x48b103c5
  for:
  - evidence-1
- id: set-guard
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 630f6266a760e01b8152309581019586523360208701
  says: setPermitter asks the guard haveRights(this pool, caller)
  for:
  - action
  - evidence-1
- id: set-store
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 5b600380546001600160a01b0319166001600160a01b0390921691821790556040519081527ff069e04f63f9c68ae921bee40377c2d6fc3b7e9343d8b722b5aef31a7483b407
  says: setPermitter writes the new address into slot 3 and emits PermitterUpdate(address)
  for:
  - action
  - evidence-1
  - justification
- id: guard-slot
  storage: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  slot: '0x0'
  is: '0x00000000000000000000dcf111a56573ea8fd1bfee790b45bb433017966c0001'
  says: the pool's guard is 0xdcf111a5
  for:
  - notes
- id: set-norights
  call: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  fn: setPermitter(address)()
  args:
  - '0x4044a447f4b5f45e9ed29899c2daef9f626143e1'
  from: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  reverts_with: 'Guard: No rights'
  says: a caller without rights cannot replace the permitter
  for:
  - action
  - evidence-1
- id: guard-owner
  call: '0xdcf111a56573ea8fd1bfee790b45bb433017966c'
  fn: owner()(address)
  is: '0x32cad849f8577aaee74e29c6b88a0cf99048e13c'
  says: the guard's owner is 0x32cad849
  for:
  - notes
- id: owner-code
  code: '0x32cad849f8577aaee74e29c6b88a0cf99048e13c'
  is: empty
  says: the guard's owner is a plain account
  for:
  - notes
- id: owner-nonce
  nonce: '0x32cad849f8577aaee74e29c6b88a0cf99048e13c'
  min: 133
  says: the guard's owner has sent 133 transactions
  for:
  - notes
- id: grant-owner
  call: '0xdcf111a56573ea8fd1bfee790b45bb433017966c'
  data: '0x8a19b4d200000000000000000000000035009e41121ffebaa412e4c257d5634daf8bf0b100000000000000000000000032cad849f8577aaee74e29c6b88a0cf99048e13c'
  from: '0x32cad849f8577aaee74e29c6b88a0cf99048e13c'
  is: 0x
  says: the guard's owner can call addAdmin for this pool
  for:
  - action
  - justification
- id: grant-stranger
  call: '0xdcf111a56573ea8fd1bfee790b45bb433017966c'
  data: '0x8a19b4d200000000000000000000000035009e41121ffebaa412e4c257d5634daf8bf0b100000000000000000000000032cad849f8577aaee74e29c6b88a0cf99048e13c'
  from: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  reverts_with: 'Rights: Admin area'
  says: an account that is not the guard's admin cannot grant rights
  for:
  - action
- id: pa-owner
  call: '0xfab383d576f48d9ab41a2fd6efcbbc47d4f8872a'
  fn: owner()(address)
  is: '0x32cad849f8577aaee74e29c6b88a0cf99048e13c'
  says: the same account owns the proxy admin
  for:
  - notes
- id: c1
  tx: '0x24b5773d5558bb839c94fe5c80ef305ec9c9cd888f819bfd2ee75649f7af5515'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: a signed cancellation sent to this pool succeeded
  for:
  - evidence-2
- id: cancel-ok
  call: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  data: '0xc854301900000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000fdb9eb0a190944f7904c52606e27986aed04a7010000000000000000000000000000000000000000000000000000000000000f34000000000000000000000000000000000000000000000000000007dba821800000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004191f33e7fc69dcb4af585beaa76fef79e2fe20f4d61469a0e7198458cf34746d27ef97e66352e2f738065602999f17b0414f24e0a189d30dc7990a22761db09bc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  at: 26400791
  is: 0x
  says: the first signed cancellation passes as sent at the block before
  for:
  - evidence-2
  - what
- id: cancel-badsig
  call: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  data: '0xc854301900000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000fdb9eb0a190944f7904c52606e27986aed04a7010000000000000000000000000000000000000000000000000000000000000f34000000000000000000000000000000000000000000000000000007dba821800000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004191f33e7fc69dcb4af585beaa76fef79e2fe20f4d61469a0e7198458cf34746127ef97e66352e2f738065602999f17b0414f24e0a189d30dc7990a22761db09bc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  at: 26400791
  reverts_with: 'GamePool: Invalid signature'
  says: 'the same cancellation with one changed signature nibble reverts: the signature is checked against the permitter'
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35009e41, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pool behind a proxy. Signed claims and cancels pay out only if the permitter key stored
    in slot 3 signed them, checked with plain ecrecover (all gas, no ERC-1271). The permitter 0x4044a447 has no
    code and is live (nonce 3985). setPermitter is gated by the guard. The guard''s owner 0x32cad849, a live account
    that also owns the proxy admin, can grant itself admin rights with addAdmin (a simulated call shows the owner
    can and a stranger cannot). Re-rated LOW -> INFORMATIONAL PQ-17. Not PQ-15: guard admins can cancel claims without
    a signature and recover tokens. Bytecode evidence, so a candidate. whose left empty. The rated sender-gas-limits
    issue on this address is its own card (contract-35009e41-sender-gas-limits), linked as related. The refuter
    agreed. No corrections.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Slot 3 permitter (plain account) is ECDSA-checked in signed cancel/claim with no ERC-1271; replaying the cancel with slot 3 overridden reverts 'Invalid signature'; guarded setPermitter exists."
  claims: "b4382cc4322e4f1052b76386077c9323d305c92797ad795ecd601243cde45030"
related: [contract-35009e41-sender-gas-limits]
---

## What happens

This pool pays a claim, or cancels one, when the permitter key stored in it has signed it, checked with ECDSA. If the permitter's account moves to real code, its signatures stop counting and signed claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [setPermitter](https://etherscan.io/address/0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1#code) replaces the stored permitter; a caller without rights in the pool's guard is refused.
- [A signed cancellation](https://etherscan.io/tx/0x24b5773d5558bb839c94fe5c80ef305ec9c9cd888f819bfd2ee75649f7af5515) passes with its signature and reverts as an invalid signature when one nibble is changed.

## Reviewer notes

### Mechanism

Unverified implementation 0xc38eb82a behind this TransparentUpgradeableProxy, read from bytecode and a decompiler. The claim 0x2e4dbe8f and the signed cancel 0xc8543019 hash the request with the eth_sign prefix, recover the signature with OpenZeppelin ECDSA (staticcall to precompile 1 with all but 1/64 of the gas) and compare the result with the permitter in slot 3 (0x4044a447, an account with no code and 3,985 transactions). setPermitter 0x48b103c5 first asks the guard stored in slot 0 (0xdcf111a5) haveRights(this pool, caller), reverts 'Guard: No rights' otherwise, then writes slot 3 and emits PermitterUpdate. The guard's owner 0x32cad849 (no code, 133 transactions) can call the guard's addAdmin, which a stranger cannot ('Rights: Admin area'); the same account owns the proxy admin 0xfab383d5. Rights holders also cancel claims without a signature (0x9dc5e02f) and withdraw tokens (recover 0xd5ac01ab), so funds are not locked if the permitter migrates: only signed claims and signed cancels stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a permitter with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's bytecode.
- Ruled out: the permitter as unset or already a contract: slot 3 holds 0x4044a447, whose code is empty at the block.
- Ruled out: setter unusable: setPermitter is gated by the guard, whose owner is a live account that can grant admin rights (simulated addAdmin from it returns, from a stranger reverts). That a grant then lets setPermitter pass is read from bytecode, not simulated.
- Ruled out: breaks by itself: the separate filed card contract-35009e41-sender-gas-limits covers signed claims and cancels whose senders' gas limits are too tight under EIP-8151 (a rated issue, not folded in here); the recovery forwards all but 1/64 of the gas, so no fixed gas amount.
- Ruled out: the implementation 0xc38eb82a as the card's address: removed in review as never initialized; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
