---
id: contract-910cd31c-rotate-signer-before-migrating
format: 2
title: Shido bridge-outs stop if the fee oracle's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the fee oracle's account moves to real code; the owner can name a new oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  code: decompiled
  code_url: code/0xf4543c86822293e08f8a6e041ac383637466d52fce1e2a5d9b420b6ac1ab2b7d.sol
  proxy_of: '0xe18cde865efab787c01e0c2ebdba2bd176164a0f'
  copies: 13
  family: fe5a12cb656ad4f4588d06a97ab11400
  upgradeable: 'yes'
  admin: '0xbf75541f72631b64ad812fb4834bb5a7716f6770'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 378
impact: liveness
action: Name a new fee oracle key with configFee from the owner account before the current oracle's account moves
  to real code.
evidence_level: bytecode
checks:
- id: badsig
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  data: '0x777609ff0000000000000000000000000e173bfd28ef21bc460718bcd9b610b7fcd7f041000000000000000000000000000000000000000000000000000000004000002000000000000000000000000072a55e7b8e26ee53490313d4ad0d8d16ce64754d00000000000000000000000000000000000000000003b0a76a661537e326000000000000000000000000000000000000000000000000000000000000000927c00000000000000000000000000000000000000000000002e9914ee6037fa8e00000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000418f9ba557931d2ace19ffcede11650a859d2b4f0780544111d4d9cd0fbd6e12576dec0ce1be7906061c03f9543c8cb4e730f6ed504284a08ed5e2e26e70515e571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x72a55e7b8e26ee53490313d4ad0d8d16ce64754d'
  reverts_with: 'ShidoBridge: invalid signature'
  says: crossBack with a later deadline than its signature covers recovers another signer and reverts with invalid
    signature
  for:
  - evidence-1
  - justification
  - what
- id: oracle
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  fn: feeOracle()(address)
  is: '0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  says: the fee oracle key the signature must recover to
  for:
  - evidence-2
  - justification
  - what
- id: oracle-slot
  storage: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  slot: 11
  is: '0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  says: the fee oracle sits in slot 11, which configFee writes in the decompiled code
  for:
  - what
- id: oracle-code
  code: '0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  is: empty
  says: the fee oracle account has no code
  for:
  - evidence-2
- id: oracle-nonce
  nonce: '0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  is: 0
  says: the fee oracle account has sent no transaction
  for:
  - notes
- id: tx
  tx: '0x743f6bbd329deb5ede19b9ded1bd6355acd9e7a65a68c670fd01d92b07126e10'
  to: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  ok: true
  says: a signed crossBack to this address succeeded
  for:
  - evidence-1
  - what
- id: logs
  logs: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  topic: '0x1e374c0c31cae653a45e8fcb86aa5a976ad44ce6b88abdce4efd068b5817860b'
  from: 26429000
  to: 26430999
  count: 1
  has: 72a55e7b8e26ee53490313d4ad0d8d16ce64754d
  says: one CrossBack event in blocks 26,429,000 to 26,430,999, the bridge-out of block 26,429,794
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xe18cde865efab787c01e0c2ebdba2bd176164a0f'
  has: 1626ba7e
  absent: true
  says: the implementation code never asks a signer through ERC-1271
  for:
  - what
- id: sel-cfg
  selector: '0xe18cde865efab787c01e0c2ebdba2bd176164a0f'
  fn: configFee(address,address)
  says: the implementation has configFee, which sets the fee recipient and the fee oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cfg-owner
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  data: '0x6b449506000000000000000000000000494f5d0ef9d433aad42ea6b6a0536b12ce1976f600000000000000000000000018e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  from: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  is: 0x
  says: the owner can call configFee
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cfg-other
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  data: '0x6b449506000000000000000000000000494f5d0ef9d433aad42ea6b6a0536b12ce1976f600000000000000000000000018e822bb42f90beb1b8feaee0b3ee1321ca1e5a6'
  from: '0x72a55e7b8e26ee53490313d4ad0d8d16ce64754d'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  fn: owner()(address)
  is: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  says: the owner that can call configFee
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is a key account with an EIP-7702 delegation
  for:
  - notes
- id: owner-nonce
  nonce: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  min: 150
  says: the owner account has sent at least 150 transactions
  for:
  - notes
- id: admin-owner
  call: '0xbf75541f72631b64ad812fb4834bb5a7716f6770'
  fn: owner()(address)
  is: '0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6'
  says: the same owner controls the proxy admin
  for:
  - notes
- id: paused
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: native
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  fn: isTokenAllowed(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: native ETH is not an allowed token for crossTo
  for:
  - notes
- id: chain
  call: '0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b'
  fn: localChainId()(uint256)
  is: 2147483708
  says: this bridge's own chain id is not the Shido chain's
  for:
  - notes
- id: cfg-writes-oracle
  bytecode: '0xe18cde865efab787c01e0c2ebdba2bd176164a0f'
  has: 600b541617600b557f0ece17eb3c7956200bc16430b1b4e21294c171c44e83c74aff3d681f39e9381a
  says: configFee masks and stores an address into slot 11 and then emits ConfigFee(address,address)
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-910cd31c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action, justification, what-2: the card claims configFee replaces the oracle but none of its
    checks shows it (selector, a non-reverting call, and the slot value do not); add the bytecode check cfg-writes-oracle
    (configFee stores its second argument into slot 11 and emits ConfigFee), then the card holds (the card was edited
    after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated to INFORMATIONAL (PQ-17) candidate on bytecode: Shido bridge-out needs a fee quote signed
    by one oracle key that the owner can replace with configFee. Refuter''s one objection (configFee writing the
    oracle was unchecked) was fixed with the refuter''s check.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d876cf4b333c4428f4bb11b73022539b8dc03680b817c22ad7f238c7453a56fd"
related: []
---

## What happens

This bridge, not paused, sends wrapped tokens back to the Shido chain with a fee quote that one fee oracle key signs; a bridge-out went through in block 26,429,794. If that key's account takes real code, bridge-outs revert until the owner names a new key; an EIP-7702 delegation keeps working.

## Evidence

- A [bridge-out](https://etherscan.io/tx/0x743f6bbd329deb5ede19b9ded1bd6355acd9e7a65a68c670fd01d92b07126e10) succeeded in block 26,429,794; a call whose signature does not match reverts with "invalid signature".
- The [fee oracle](https://etherscan.io/address/0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6) has no code; only the [owner](https://etherscan.io/address/0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6) can call configFee.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xe18cde865efab787c01e0c2ebdba2bd176164a0f (code hash matches the dossier). crossBack (0x777609ff) checks the deadline, then recovers an eth-signed hash of (token, fee, toChainId, recipient, deadline) with ecrecover and requires it to equal feeOracle (slot 11, 0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6), reverting with 'ShidoBridge: invalid signature' otherwise; it then takes the user's wrapped tokens, pays the fee to feeTo, burns the rest and dispatches a message to the Shido chain. One key signs every bridge-out. Under EIP-8151 a fee oracle with real code recovers to nothing and every crossBack reverts. configFee (0x6b449506) is owner-only (OwnableUnauthorizedAccount otherwise) and, in the decompiled code, writes feeTo and feeOracle (slots 10 and 11). The owner 0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6 is an account with an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b and has sent 150 transactions; it also owns the ProxyAdmin 0xbf75541f72631b64ad812fb4834bb5a7716f6770, so it can upgrade too. The oracle key has sent no transaction (nonce 0): it only signs quotes.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: the implementation code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: the verified ShidoBridge.sol shown with the proxy is not the running code: the implementation has strings and rules it lacks (crossBack here accepts toChainId 1073741856, the Shido chain), so no source line is cited.
- Ruled out: crossTo (0x1075d47f), the other signed function, checks the same key; at this block it refuses native ETH (isTokenAllowed(0x0000000000000000000000000000000000000000) is false), and the decompiled code requires a Shido source chain, while localChainId here is 2147483708.
- Ruled out: a rated effect with nobody migrating: no replay of this address is recorded and the recovery is not given a fixed gas amount in the decompiled code; not settled by a replay.
- Ruled out: other addresses run this code (for example the proxy 0x46dd9a78ba0a5ec9e45a90ccaf16b65768ef0fb3); their keys and state are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
