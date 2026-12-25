---
id: contract-910cd31c-signer-key
format: 2
title: "Shido bridge sets its fee on one oracle key's forgeable signature"
status: confirmed
severity: LOW
justification: "Forging the quote only lowers the caller's own fee; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf4543c86822293e08f8a6e041ac383637466d52fce1e2a5d9b420b6ac1ab2b7d.sol
  proxy_of: "0xe18cde865efab787c01e0c2ebdba2bd176164a0f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbf75541f72631b64ad812fb4834bb5a7716f6770"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the bridge to check its fee quotes with a post-quantum signature."
evidence_level: bytecode
checks:
- id: "badsig"
  call: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  data: "0x777609ff0000000000000000000000000e173bfd28ef21bc460718bcd9b610b7fcd7f041000000000000000000000000000000000000000000000000000000004000002000000000000000000000000072a55e7b8e26ee53490313d4ad0d8d16ce64754d00000000000000000000000000000000000000000003b0a76a661537e326000000000000000000000000000000000000000000000000000000000000000927c00000000000000000000000000000000000000000000002e9914ee6037fa8e00000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000418f9ba557931d2ace19ffcede11650a859d2b4f0780544111d4d9cd0fbd6e12576dec0ce1be7906061c03f9543c8cb4e730f6ed504284a08ed5e2e26e70515e571c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x72a55e7b8e26ee53490313d4ad0d8d16ce64754d"
  reverts_with: "ShidoBridge: invalid signature"
  says: "crossBack with a later deadline than its signature covers recovers another signer and reverts with invalid signature"
  for: [evidence-1, what, justification, action, notes]
- id: "oracle"
  call: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  fn: "feeOracle()(address)"
  is: "0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6"
  says: "the fee oracle key the signature must recover to"
  for: [evidence-2, what, notes]
- id: "oracle-slot"
  storage: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  slot: 11
  is: "0x18e822bb42f90beb1b8feaee0b3ee1321ca1e5a6"
  says: "the fee oracle sits in slot 11, which configFee writes in the decompiled code"
  for: [what, notes]
- id: "sel-cfg"
  selector: "0xe18cde865efab787c01e0c2ebdba2bd176164a0f"
  fn: "configFee(address,address)"
  says: "the implementation has configFee, which sets the fee recipient and the fee oracle"
  for: [evidence-2, what, notes]
- id: "cfg-owner"
  call: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  data: "0x6b449506000000000000000000000000494f5d0ef9d433aad42ea6b6a0536b12ce1976f600000000000000000000000018e822bb42f90beb1b8feaee0b3ee1321ca1e5a6"
  from: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  is: "0x"
  says: "the owner can call configFee"
  for: [evidence-2, what, notes]
- id: "cfg-other"
  call: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  data: "0x6b449506000000000000000000000000494f5d0ef9d433aad42ea6b6a0536b12ce1976f600000000000000000000000018e822bb42f90beb1b8feaee0b3ee1321ca1e5a6"
  from: "0x72a55e7b8e26ee53490313d4ad0d8d16ce64754d"
  reverts_with: "0x118cdaa7"
  says: "any other caller is refused as not the owner"
  for: [evidence-2, what, notes]
- id: "owner"
  call: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  fn: "owner()(address)"
  is: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  says: "the owner that can call configFee"
  for: [evidence-2, what, notes]
- id: "cfg-writes-oracle"
  bytecode: "0xe18cde865efab787c01e0c2ebdba2bd176164a0f"
  has: "600b541617600b557f0ece17eb3c7956200bc16430b1b4e21294c171c44e83c74aff3d681f39e9381a"
  says: "configFee masks and stores an address into slot 11 and then emits ConfigFee(address,address)"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000bf75541f72631b64ad812fb4834bb5a7716f6770"
  says: "the proxy's admin contract is 0xbf75…6770"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0xbf75541f72631b64ad812fb4834bb5a7716f6770"
  fn: "owner()(address)"
  is: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  says: "the admin contract's owner is 0x494f…76f6"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0xbf75541f72631b64ad812fb4834bb5a7716f6770"
  data: "0x9623609d000000000000000000000000910cd31c1622160cd84ad67ffd7d16e6f09feb3b000000000000000000000000e18cde865efab787c01e0c2ebdba2bd176164a0f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x494f…76f6 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xbf75541f72631b64ad812fb4834bb5a7716f6770"
  data: "0x9623609d000000000000000000000000910cd31c1622160cd84ad67ffd7d16e6f09feb3b000000000000000000000000e18cde865efab787c01e0c2ebdba2bd176164a0f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: shido bridge sets its fee on one oracle key's forgeable signature."
  claims: "4c332abb16679dee953469d1afce603116aafb2a6776ce8391922666e5d77adb"
related:
- contract-910cd31c-rotate-signer-before-migrating
---

## What happens

This bridge takes a caller's own wrapped tokens back to Shido for a fee that one oracle key signed with ECDSA. A quantum attacker who derives that key can sign itself a fee near zero. Other people's tokens aren't exposed.

## Evidence

- The [signed bridge-out](https://etherscan.io/address/0xe18cde865efab787c01e0c2ebdba2bd176164a0f#code) recovers the fee quote's signer with ecrecover and requires the stored fee oracle.
- Only the [owner](https://etherscan.io/address/0x494f5d0ef9d433aad42ea6b6a0536b12ce1976f6) can store another oracle, who still signs with ECDSA.

## Reviewer notes

### Mechanism

Unverified code. crossBack (0x777609ff) checks the deadline, recovers an eth-signed hash of (token, fee, chain, recipient, deadline) with ecrecover, requires feeOracle (slot 11), and takes the fee and the tokens from the caller. configFee and the proxy admin are the owner's. The signed path is live: feeOracle is set in slot 11. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 806 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe18cde865efab787c01e0c2ebdba2bd176164a0f
- EIP-1967 admin slot at block 26,700,000: 0xbf75541f72631b64ad812fb4834bb5a7716f6770
- Sourcify for 0x910cd31c1622160cd84ad67ffd7d16e6f09feb3b: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0xe18cde865efab787c01e0c2ebdba2bd176164a0f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's tokens: they come from the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
