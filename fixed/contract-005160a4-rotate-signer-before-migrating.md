---
id: contract-005160a4-rotate-signer-before-migrating
format: 2
title: Vault deposit signer to replace before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the deposit signer's account takes real code; the owner, a live account, can replace it first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x005160a4c8fe85065e88a3f8285557e41581ac5c#code
  proxy_of: "0x42c3fc87e3b65bc75b94c4177af376cf231518a2"
  copies: 2034
  family: "0x73439a24571a323caaf2526e60de83b94e0ee83a00f642e6572c67b05a16d684"
  upgradeable: "no"
  admin: "0xaea901026c52335aa86ab4d73bf8f538c0f8a5ac"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call setSigner with a new key, or turn the signature requirement off, before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: plain-deposit
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  data: "0x781229fc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000c0ffe"
  reverts_with: "VaultV2: Signature required for deposit"
  says: a deposit without the signer's signature is refused
  for: [what, evidence-1]
- id: signed-deposit
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  data: "0x9eff2d7e00000000000000000000000000000000000000000000000000000000000c0ffe00000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000c0ffe"
  reverts_with: "VaultV2: Invalid signature: signer mismatch"
  says: a signed deposit whose recovered signer is not the stored signer is refused
  for: [what, evidence-1]
- id: ecrecover-call
  bytecode: "0x42c3fc87e3b65bc75b94c4177af376cf231518a2"
  has: "60015afa"
  says: the code calls ecrecover (address 1) with all remaining gas
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x42c3fc87e3b65bc75b94c4177af376cf231518a2"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
- id: signature-required
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  fn: signatureRequired()(bool)
  is: "true"
  says: deposits need a signature here
  for: [what]
- id: signer
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  fn: signer()(address)
  is: "0xb3a8ddf16203931a93b2d143f6e4e26629c5a875"
  says: the deposit signer is 0xb3a8...a875
  for: [what, evidence-2]
- id: signer-code
  code: "0xb3a8ddf16203931a93b2d143f6e4e26629c5a875"
  is: empty
  says: the signer has no code
  for: [justification]
- id: owner
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  fn: owner()(address)
  is: "0xaea901026c52335aa86ab4d73bf8f538c0f8a5ac"
  says: the owner is 0xaea9...a5ac
  for: [evidence-2, justification]
- id: owner-live
  nonce: "0xaea901026c52335aa86ab4d73bf8f538c0f8a5ac"
  min: 90000
  says: the owner is a live account that has sent over 90,000 transactions
  for: [justification]
- id: set-signer-owner
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0xaea901026c52335aa86ab4d73bf8f538c0f8a5ac"
  is: "0x"
  says: the owner can replace the signer (setSigner)
  for: [action, evidence-2, justification]
- id: set-signer-other
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: nobody else can
  for: [notes]
- id: signature-off-owner
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  data: "0x99ffbe5f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xaea901026c52335aa86ab4d73bf8f538c0f8a5ac"
  is: "0x"
  says: the owner can also turn the signature requirement off
  for: [action]
- id: open
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  fn: depositDeadline()(uint256)
  is: "1796968800"
  says: the deposit period ends after the block (block time 1,796,787,563), so the vault is open for deposits
  for: [notes]
- id: no-deposits
  call: "0x005160a4c8fe85065e88a3f8285557e41581ac5c"
  fn: depositTotal()(uint256)
  is: "0"
  says: nothing has been deposited yet
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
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
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: signed deposits recover with ecrecover against the stored signer; the signer and owner have no code and setSigner is owner-only."
  claims: "445f50f6acf8ee6d875cabe7b4e92b90d667ec4d7e5b61c836c79326567790ad"
related: []
---

## What happens

This vault takes deposits only with a signature from the signer it keeps in storage, recovered with ECDSA. If that
signer's account takes real code, its signatures stop counting and deposits stop until the owner sets a new signer or
turns the requirement off; an EIP-7702 delegation keeps working.

## Evidence

- [The vault](https://etherscan.io/address/0x005160a4c8fe85065e88a3f8285557e41581ac5c#code) refuses a deposit without a signature, and a signed deposit whose
  recovered signer is not its stored signer.
- [The vault](https://etherscan.io/address/0x005160a4c8fe85065e88a3f8285557e41581ac5c#readContract) names its signer and its owner; only the owner can replace
  the signer.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of `0x42c3fc87` (unverified; its revert strings name it VaultV2: a deposit period,
an expiry, withdrawals after it, a Pyth price). With signatureRequired() true, the plain deposit
(deposit(address,uint256,uint256,bytes[])) reverts, and the signed deposit (selector 0x9eff2d7e) recovers the
signature with OpenZeppelin's ECDSA (ecrecover with all remaining gas) and compares it with the signer in storage slot
0x18 (signer()). setSigner (0x6c19e783) and the switch for the requirement (0x99ffbe5f) are owner-only. A
control-flow reading of the bytecode finds the ecrecover call reachable from the signed deposit alone, so withdrawals
do not need the signer.

### Checks

- Header facts at block 26,590,000; 2,034 addresses created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465). None holds anything or has a deposit; all have the same owner and require signatures;
  270 are still open for deposits. This is the first open one.
- The signer `0xb3a8ddf1` has no code and nonce 0; the owner `0xaea90102` has no code.
- Ruled out: a locked balance: no deposit needs the signer to come out.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and calls (task #529, family 2 of the post-snapshot rows).
