---
id: contract-4f7bda55-rotate-signer-before-migrating
format: 2
title: Token vault's signing key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop only if the signing key's account takes real code; the vault's admin can set a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  code: bytecode
  code_url: https://etherscan.io/address/0x4f7bda55fe429c2de625b843e77d9bb8d450fad7#code
  proxy_of: '0x5f343440c9435d329167785d8ef065bd782887e1'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Set a new authority key through the timelocked admin before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 81015b838052039060015afa15610316576000516001600160a01b
  says: the vault calls the ecrecover precompile (address 1) forwarding all gas and requires a non-zero result
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 603354909190611313906001600160a01b03166103da56
  says: the recovered signer is compared with the authority stored in slot 0x33
  for:
  - evidence-1
  - justification
  - what
- id: payout-gate
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 603c5460ff8160a01c166109ef5760ff60a01b1916600160a01b17603c556034546001600160a01b03163303610a9057
  says: the signed payout function reverts unless the caller is the executor stored in slot 0x34
  for:
  - what
- id: claim-dispatch
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 63a2df519f1461019b57
  says: selector 0xa2df519f dispatches to 0x019b, which jumps to the self-claim handler at 0x0979
  for:
  - what
- id: claim-self
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 602435600435338061158d56
  says: the self-claim handler passes msg.sender twice (as recipient and caller) into the claim routine at 0x158d,
    with no executor check
  for:
  - what
- id: claim-shared
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 5b50506112fb906040
  says: the claim routine joins the same digest, ecrecover and authority comparison as the executor payout (0x12fb)
  for:
  - what
- id: claim-registry
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 63b9494cc7
  says: the claim routine asks an eligibility registry (stored in slot 0x3c) through 0xb9494cc7
  for:
  - what
- id: setter-gate
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 60325460443592906001600160a01b039060843590606435908316330361028057
  says: function 0xbe411d3e reverts unless the caller is the upgradeAdmin stored in slot 0x32
  for:
  - action
  - evidence-3
  - justification
- id: setter-store
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 6033541617603355610c118660018060a01b0316
  says: function 0xbe411d3e writes a new authority into slot 0x33
  for:
  - action
  - evidence-3
  - justification
- id: sweep-gate
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 6032549091602435916001600160a01b0390811633036104d657603c54
  says: sweepTo reverts unless the caller is the upgradeAdmin, then transfers the token without a signature
  for:
  - evidence-3
- id: no1271
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x5f343440c9435d329167785d8ef065bd782887e1'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - what
- id: authority
  storage: '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  slot: '0x33'
  is: '0x00000000000000000000000063edf3888f29906f250225c26da3ebfd57d5b860'
  says: the authority key is 0x63edf388
  for:
  - evidence-1
  - what
- id: executor
  storage: '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  slot: '0x34'
  is: '0x0000000000000000000000004ae6b2bf63e4f9b651160b40bdc23de3e18ffb7f'
  says: the executor is 0x4ae6b2bf
  for:
  - evidence-2
  - what
- id: admin
  storage: '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  slot: '0x32'
  is: '0x0000000000000000000000002cb9f0fd770b50931f0a4cd463113bba39331acb'
  says: the upgradeAdmin is the timelock 0x2cb9f0fd
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0x63edf3888f29906f250225c26da3ebfd57d5b860'
  is: empty
  says: the authority key's account holds no code at the block
  for:
  - what
- id: ttg
  storage: '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  slot: '0x31'
  is: '0x000000000000000000000000d9965802ff0a9dab5d0e13392da797cd6d13ee51'
  says: the token the vault pays out is 0xd9965802
  for:
  - what
- id: ttg-name
  call: '0xd9965802ff0a9dab5d0e13392da797cd6d13ee51'
  fn: name()(string)
  is: TravelTrust Governance
  says: the token is TravelTrust Governance
  for:
  - what
- id: ttg-held
  call: '0xd9965802ff0a9dab5d0e13392da797cd6d13ee51'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  is: '249999150000000000000000000000'
  says: the vault holds TTG at the block
  for:
  - what
- id: payout
  tx: '0xbd9a944ada2c2ef10f931fdc4c233f8c9e1b26ea370479210c91b25707e1f195'
  to: '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  ok: true
  says: a signed payout (0xa748ae06) by the executor succeeded
  for:
  - evidence-2
  - what
- id: tl-target
  call: '0x2cb9f0fd770b50931f0a4cd463113bba39331acb'
  fn: allowedExecutionTarget(address)(bool)
  args:
  - '0x4f7bda55fe429c2de625b843e77d9bb8d450fad7'
  is: 'true'
  says: the timelock may call this vault
  for:
  - action
  - evidence-3
- id: tl-delay
  call: '0x2cb9f0fd770b50931f0a4cd463113bba39331acb'
  fn: delay()(uint256)
  is: '43200'
  says: the timelock's delay is 12 hours
  for:
  - action
  - evidence-3
- id: tl-execute
  selector: '0x2cb9f0fd770b50931f0a4cd463113bba39331acb'
  fn: execute(bytes32)
  says: the timelock has an execute function
  for:
  - action
  - evidence-3
- id: tl-admin
  call: '0x2cb9f0fd770b50931f0a4cd463113bba39331acb'
  fn: admin()(address)
  is: '0xee05e6bcc658d3f3900cc1cacebe9eef8dbb40b1'
  says: the timelock's admin is 0xee05e6bc
  for:
  - action
- id: tl-admin-live
  nonce: '0xee05e6bcc658d3f3900cc1cacebe9eef8dbb40b1'
  min: 106
  says: the timelock's admin is an account that has sent transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f7bda55, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: the TTG vault pays out, sent by its executor
    or claimed by the recipient, only on one stored authority key''s ECDSA signature, and the 12-hour timelock admin
    can replace that key with 0xbe411d3e. The first refuter showed what-1 missed the recipient''s own claim; the
    author added it with bytecode checks, a second refuter agrees and verify_card accepted the corrected card.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: ecrecover result compared with stored authority (slot 0x33), no ERC-1271; setter 0xbe411d3e gated on timelock admin; payout tx sent by executor with 0xa748ae06"
  claims: "60e3255a624d0576099a4ce83dbd0c4c87091ebc16faae229eb0c2f9a96b7d5b"
related: []
---

## What happens

This vault pays out its TravelTrust Governance (TTG) tokens to a recipient, sent by its executor or claimed by the recipient, when signed by one stored authority key, checked with ECDSA. If that key's account takes real code, payouts stop; an EIP-7702 delegation keeps working.

## Evidence

- [The vault's code](https://etherscan.io/address/0x4f7bda55fe429c2de625b843e77d9bb8d450fad7#code) recovers the signer with ECDSA and requires it to equal the stored authority key.
- [A signed payout](https://etherscan.io/tx/0xbd9a944ada2c2ef10f931fdc4c233f8c9e1b26ea370479210c91b25707e1f195) sent by the executor succeeded.
- The [upgrade admin](https://etherscan.io/address/0x2cb9f0fd770b50931f0a4cd463113bba39331acb), a timelock with a 12-hour delay, can set a new authority key and can sweep the tokens without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code (version() reads ActivityAutoExtractUpgradeableVault.V1). Function 0xa748ae06 requires the caller to be the executor (slot 0x34), then checks the pause flag, a deadline, a used-intent mapping (slot 0x3a) and a spending cap (slot 0x36 against spentWei), builds an EIP-712 digest with the chain id and this address, recovers it with the ecrecover precompile (all gas forwarded, 65-byte signatures only), and reverts unless the result equals the authority (slot 0x33). It then transfers TTG (slot 0x31) to the recipient. There is no ERC-1271 path. Function 0xbe411d3e, callable only by upgradeAdmin (slot 0x32), rewrites authority, executor and the limits in slots 0x36, 0x38 and 0x39. sweepTo, also gated on upgradeAdmin, transfers TTG out without a signature. upgradeAdmin is a timelock contract whose admin() is an EOA with 106 transactions; its delay is 43,200 seconds and it lists this vault as an allowed execution target; its execute function makes a CALL to the stored target. At the block the vault is not paused, holds 249,999,150,000 TTG (unpriced) and has paid out 12,000 TTG.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only, the row's old claim: a function (0xbe411d3e) replaces the authority key without an upgrade, so the root issue is rotate-signer-before-migrating.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: an unset or already-migrated key: the authority holds no code and has sent no transaction at the block.
- Ruled out: a closed path: paused() is false at the block and a signed payout succeeded in the 90 days before it.
- Ruled out: a fault usable today: payouts need both the executor as caller and the authority's signature; the setter and sweep need the timelock.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
