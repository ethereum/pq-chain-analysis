---
id: contract-75a695f1-rotate-signer-before-migrating
format: 2
title: Signed transfers stop if the relayer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the relayer's account moves to real code; the configuration controller can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  code: bytecode
  code_url: https://etherscan.io/address/0x75a695f13e59ddd19a327c8af98d5a6e379a8105#code
  proxy_of: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  copies: 1
  upgradeable: 'yes'
  admin: '0x351bb53a32b1558e848f66872ef50d9177bfc8c7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new relayer with setRelayer from the configuration controller before the current relayer's account
  moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ccb815805453d7828cc887e3ccef17522c7bbac'
  says: the proxy runs implementation 0x3ccb8158
  for:
  - what
- id: entry
  bytecode: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  has: 61192f836135b7565b600060a060025490
  says: function 0xa377e0e0 calls the signature check at 0x35b7, then reads the order counter
  for:
  - what
- id: ecrecover
  bytecode: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  has: 60006001828660c0015187608001518860a001516040516000815260200160405260405161366f949392919061539d565b6020604051602081039080840390855afa158015
  says: the check calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: signer0
  bytecode: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561370d57
  says: 'a zero recovered address is rejected (''signer: address 0'')'
  for:
  - evidence-1
  - what
- id: relayer-cmp
  bytecode: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461379d57
  says: the recovered address must equal the relayer in storage slot 5, else 'invalid signature'
  for:
  - evidence-1
  - what
- id: relayer
  call: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  fn: relayer()(address)
  is: '0xf17e57c326b07d45818f7af7d626f3e22e5b9d6a'
  says: the stored relayer key
  for:
  - justification
  - what
- id: relayer-eoa
  code: '0xf17e57c326b07d45818f7af7d626f3e22e5b9d6a'
  is: empty
  says: the relayer account has no code today
  for:
  - justification
- id: setter-guard
  bytecode: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  has: 5b600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146110cf57
  says: setRelayer requires the caller to be the configuration controller in slot 7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  bytecode: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  has: 80600560006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setRelayer writes the new key into slot 5
  for:
  - action
  - what
- id: setter-call
  call: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  data: '0x6548e9bc0000000000000000000000000000000000000000000000000000000000001234'
  from: '0xfcc6af8a8221148a7eca4cc7eb4b4d8c924d9818'
  is: 0x
  says: a setRelayer call from the configuration controller succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  call: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  data: '0x6548e9bc0000000000000000000000000000000000000000000000000000000000001234'
  from: '0xb7ae92ebce0aa46bd8a542726816f820a9ebd0e3'
  reverts_with: No permission
  says: the owner cannot call setRelayer
  for:
  - evidence-2
- id: controller
  call: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  fn: configurationController()(address)
  is: '0xfcc6af8a8221148a7eca4cc7eb4b4d8c924d9818'
  says: the configuration controller at the block
  for:
  - action
  - evidence-2
- id: controller-eoa
  code: '0xfcc6af8a8221148a7eca4cc7eb4b4d8c924d9818'
  is: empty
  says: the configuration controller is an account without code
  for:
  - evidence-2
- id: controller-live
  nonce: '0xfcc6af8a8221148a7eca4cc7eb4b4d8c924d9818'
  min: 14
  says: the configuration controller has sent transactions
  for:
  - notes
- id: no1271
  selector: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: no1271-legacy
  selector: '0x3ccb815805453d7828cc887e3ccef17522c7bbac'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - notes
- id: release-guard
  call: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  data: '0xfdba2f0c0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf17e57c326b07d45818f7af7d626f3e22e5b9d6a'
  reverts_with: No permission
  says: 'the release function refuses the relayer: it is not signature-gated'
  for:
  - notes
- id: cc-setter
  call: '0x75a695f13e59ddd19a327c8af98d5a6e379a8105'
  data: '0x3f5635780000000000000000000000000000000000000000000000000000000000001234'
  from: '0xb7ae92ebce0aa46bd8a542726816f820a9ebd0e3'
  is: 0x
  says: the owner can replace the configuration controller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-75a695f1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (bytecode only): proxy''s signed requests need the relayer in slot
    5; the configuration controller can setRelayer. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the code or the node at the block; the signer check, the fix path and the rating hold."
  claims: "84ebc4cb58228f0e0e0781bb31b837ccad5710fe1dd37085f8553cf2b2c9995c"
related: []
---

## What happens

The proxy's signed transfer function accepts a request only if its ECDSA signature recovers to the stored relayer. If the relayer's account moves to real code, recovery returns nothing and these requests revert; an EIP-7702 delegation keeps working. The configuration controller can replace it.

## Evidence

- The [implementation code](https://etherscan.io/address/0x3ccb815805453d7828cc887e3ccef17522c7bbac#code) recovers the signer with ECDSA, rejects a zero result and requires it to equal the stored relayer.
- [setRelayer](https://etherscan.io/address/0x75a695f13e59ddd19a327c8af98d5a6e379a8105) accepts a call from the configuration controller, an account without code, and refuses the owner.

## Reviewer notes

### Mechanism

The proxy delegates to 0x3ccb8158 (EIP-1967 slot). Function 0xa377e0e0 (payable, body at 0x15ea) first asks the blocked list in slot 8 isBlocked(msg.sender), then checks the amount against the fee, a deadline against block.timestamp ('expired fee'), the pair ('invalid pair', 'the pair is disable') and a minimum amount. At 0x192b it calls the check at 0x35b7: it hashes the packed request (216 bytes) under the 'Ethereum Signed Message' prefix, calls the ecrecover precompile with all remaining gas (0x367f GAS STATICCALL), reverts 'signer: address 0' on a zero result and 'invalid signature' unless the result equals slot 5 (relayer). Then it increments the order counter in slot 2 and takes the tokens (transferFrom, burn or WETH deposit). setRelayer (0x6548e9bc, body 0x103f) requires msg.sender == slot 7 (configurationController), a non-zero new key different from the current one, and writes slot 5. setConfigurationController is owner-only. The release function 0xfdba2f0c takes no signature: only the configuration controller may call it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a relayer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the implementation code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL at 0x367f), so the new price alone breaks nothing.
- Ruled out: the lead that setRelayer is owner-only: a call from the owner reverts 'No permission'; the configuration controller is the one that can call it.
- Ruled out: a signature on the release side: 0xfdba2f0c refuses the relayer and any other caller with 'No permission'; only the configuration controller passes that guard.

### Questions

- Which pairs are enabled at block 26,438,999? Only the pair-setting logs show it; if none is enabled, the signed transfer function is dormant and the card should say so.
- Who holds the relayer key 0xf17e57c326b07d45818f7af7d626f3e22e5b9d6a (nonce 0, it only signs)? The team or a separate relayer service?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
