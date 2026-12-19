---
id: contract-955aaeff-rotate-signer-before-migrating
format: 2
title: Subscription vault's user actions stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x955aaeff225689b877fa69ca873dfdf40d60c6dd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1]
- id: signed-other-key
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x69ea07de00000000000000000000000000000000000000000000000000000000000000600000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000418ed98c3b3bd98f6268d19bfa2bf835873edca4a472803dc557373fdab62960053938b23d0a80281f093aa79b5ea8d5d077111faef0f09bc0c499cfff725f4fc01b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x8baa579f"
  says: a 0x69ea07de call signed by another key is refused
  for: [what, evidence-1]
- id: signer
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  fn: "signer()(address)"
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer is 0x039a...9647
  for: [evidence-2]
- id: signer-code
  code: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter-other
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: setSigner is refused to an outside caller
  for: [evidence-2]
- id: setter-owner
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xa1f92fd81077332721074ad71381ff1d0c3304f8"
  is: "0x"
  says: and accepted from the owner 0xa1f9...04f8
  for: [justification, action, evidence-2]
- id: no-1271
  bytecode: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: code-size
  code: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  is: "contract"
  bytes: 17475
  says: this vault's code is 17,475 bytes
  for: [notes]
- id: sibling-size
  code: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  is: "contract"
  bytes: 17475
  says: as is the code of the confirmed vault 0xb89f4288
  for: [notes]
- id: owner-only-0c293a04
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x0c293a04000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x0c293a04 is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-17ecfbdf
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x17ecfbdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x17ecfbdf is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-1c2d9f4d
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x1c2d9f4d000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x1c2d9f4d is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-325d8c32
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x325d8c32000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x325d8c32 is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-337781f5
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x337781f5000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x337781f5 is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-38852521
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x388525210000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x38852521 is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-8a50a0ad
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x8a50a0ad0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x8a50a0ad is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-09e281b0
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x09e281b00000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0x09e281b0 is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-a24b7c1e
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0xa24b7c1e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0xa24b7c1e is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-ae1325ff
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0xae1325ff0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0xae1325ff (setSubscriptionPeriod) is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-d07e5dfd
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0xd07e5dfd000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0xd07e5dfd is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-e383d89d
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0xe383d89d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0xe383d89d is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-f38c8ce7
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0xf38c8ce7000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: 0xf38c8ce7 (setPaymentAssetAddress) is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-f3fef3a3
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0xf3fef3a3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: withdraw (0xf3fef3a3) is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-8456cb59
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x8456cb59"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: pause is refused to a user (Unauthorized)
  for: [notes]
- id: owner-only-3f4ba83a
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  data: "0x3f4ba83a"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x82b42900"
  says: unpause is refused to a user (Unauthorized)
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x69ea07de signed by another key reverts InvalidSignature, signer 0x039a has no code, setSigner (0x6c19e783) refused to outsiders and accepted from owner 0xa1f9; other user functions owner-only"
  claims: "b2fa74b07526fcbca1f794fe9007c2c9c4be2c943be51b95f4ca81bb57711a1e"
related: []
---

## What happens

This unverified subscription vault lets a user act on its own position only with a signature from the contract's
signer key, recovered with ECDSA. If that key's account takes real code, those actions stop until the owner sets
another signer with setSigner.

## Evidence

- [The code](https://etherscan.io/address/0x955aaeff225689b877fa69ca873dfdf40d60c6dd#code) calls the ecrecover precompile and
  refuses a 0x69ea07de call signed by another key (InvalidSignature).
- [The contract](https://etherscan.io/address/0x955aaeff225689b877fa69ca873dfdf40d60c6dd#readContract) names its signer, a plain key, which the owner alone can replace.

## Reviewer notes

### Mechanism

The code is unverified and has the same functions, signer and owner design as the filed
`contract-b89f4288-rotate-signer-before-migrating`, with other constants. 0x69ea07de takes the user's address, which
must be the caller, and a signature; signed by another key it reverts InvalidSignature, so the recovered address is
compared with the stored signer. setSigner is the owner's. Under EIP-8151 a signer whose account has real code is not
recovered.

### Checks

- Header facts at block 26,590,000; row 266 of the post-snapshot rows (#465, task #534), family `0x074090b1`.
- The signer is the plain key `0x039a8df2` (nonce 18), the same signer as `contract-b89f4288`; the owner has an EIP-7702
  delegation. The vault holds nothing.
- Compared byte by byte at the block, the code is that of `contract-b89f4288` (same size) except one 32-byte constant
  used twice. There the signed 0x69ea07de pulls USDC from the user, and only the owner's withdraw pays out.
- The seven signed functions (0x6017f0c2, 0x69ea07de, 0x827d1725, 0xb0c0cc40, 0xc37a159d, 0xc639e015, 0xc98ecaba)
  are the only state-changing functions open to a user: every other one refuses a user (Unauthorized), apart from the
  standard ownership handover. No user action stays open without the signer, and the owner's functions do not replace
  them. Not checked: what each signed function does beyond that; the rating does not depend on it.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the signed functions are the vault's only user actions; none stays open without the signer.
