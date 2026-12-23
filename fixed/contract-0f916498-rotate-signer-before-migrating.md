---
id: contract-0f916498-rotate-signer-before-migrating
format: 2
title: Signed fee payouts stop if the admin's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; the admin can rotate the key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0f916498844069999cfe093266992b7df34de016"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x039a8df29012d218396695830fe2875ee8a09647"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin set a fresh admin before its account takes real code.
evidence_level: bytecode
checks:
- id: admin-stored
  call: "0x0f916498844069999cfe093266992b7df34de016"
  fn: admin()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer whose signatures count is the stored admin
  for: [what, evidence-2]
- id: recover
  bytecode: "0x0f916498844069999cfe093266992b7df34de016"
  has: 5260019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on the signed payout path
  for: [what, evidence-1]
- id: admin-compare
  bytecode: "0x0f916498844069999cfe093266992b7df34de016"
  has: 5f549091506001600160a01b03808316911614610c4857604051635c427cd9
  says: the recovered signer is compared with slot 0, the admin, and a mismatch reverts UnauthorizedCaller
  for: [what, evidence-1, notes]
- id: withdraw-other-key
  call: "0x0f916498844069999cfe093266992b7df34de016"
  data: "0x7e96d31d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x5c427cd9"
  says: a payout of 0x7e96d31d with the current nonce, an open deadline and another key's signature reverts UnauthorizedCaller
  for: [what, evidence-1, notes]
- id: split-other-key
  call: "0x0f916498844069999cfe093266992b7df34de016"
  data: "0xe9a8dd200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x5c427cd9"
  says: a split payout of 0xe9a8dd20 signed by another key reverts UnauthorizedCaller, so it is signed by the admin too
  for: [what, notes]
- id: no-1271
  bytecode: "0x0f916498844069999cfe093266992b7df34de016"
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e appears nowhere in the code
  for: [notes]
- id: no-1271-legacy
  bytecode: "0x0f916498844069999cfe093266992b7df34de016"
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b appears nowhere in the code
  for: [notes]
- id: hub
  call: "0x0f916498844069999cfe093266992b7df34de016"
  fn: hub()(address)
  is: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  says: this copy's hub
  for: [evidence-2]
- id: hub-signer
  call: "0xb89f42886c76609ac17f103f81ce9eb49985c62f"
  fn: signer()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the hub's signer is the same account as this contract's admin
  for: [notes]
- id: copy-0dcd7dfb-admin
  storage: "0x0dcd7dfb98e39d335010243b68f5b0db868a3798"
  slot: 0
  is: "0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647"
  says: another copy of this code stores the same admin
  for: [notes]
- id: copy-1cffa026-admin
  storage: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  slot: 0
  is: "0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647"
  says: another copy of this code stores the same admin
  for: [notes]
- id: copy-3f5e35e0-admin
  storage: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  slot: 0
  is: "0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647"
  says: another copy of this code stores the same admin
  for: [notes]
- id: admin-nonce
  nonce: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: 18
  says: the admin account has sent 18 transactions
  for: [notes]
- id: admin-guard
  call: "0x0f916498844069999cfe093266992b7df34de016"
  fn: setAdmin(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x5c427cd9"
  says: the admin is replaceable, by setAdmin, and only the admin may call it (UnauthorizedCaller)
  for: [what, justification, action]
- id: admin-account
  code: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: empty
  says: the admin account has no code today
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signed payouts revert UnauthorizedCaller for another key; admin (slot 0) is changed only by admin-gated setAdmin; no ERC-1271; same code as 0x0dcd7dfb, own address"
  claims: "523cd82f69e7b0d34890caadc73de94616878e3ea01ef640eac1041441da6ee5"
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: same code as 0x0dcd7dfb: payouts compare the recovered signer with admin (slot 0); setAdmin, the only slot-0 write, succeeds from the admin and reverts UnauthorizedCaller for others"
  claims: "5d6739546f7509de69c7b076d5fb3333c1fcec9309732fd7842fa84e95ea9ee8"
related: []
---

## What happens

This unverified fee vault pays out the fees its hub deposits only on a message signed by its stored `admin`,
recovered with ECDSA; anyone may submit it. If the admin's account takes real code, both signed payouts stop until
the admin names a new key with setAdmin.

## Evidence

- [The decompiled code](code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol) recovers an
  ECDSA signer and compares it with the stored `admin`, behind a deadline and a one-time nonce.
- [setAdmin](https://etherscan.io/address/0x0f916498844069999cfe093266992b7df34de016#readContract) writes `admin` and answers only to the admin
  (UnauthorizedCaller otherwise); this copy's hub is 0xb89f42886c76609ac17f103f81ce9eb49985c62f.

## Reviewer notes

### Mechanism

Read from the bytecode at the block; the heimdall 0.9.2 decompile loses the tails. Two functions take an EIP-712
message with a deadline and the contract's nonce (slot 4), require a 65-byte signature with v 27 or 28 (v below 27
is raised by 27), recover with the ecrecover precompile, revert InvalidSignature on a zero result and compare the
result with `admin` (slot 0, UnauthorizedCaller). 0x7e96d31d then sends an amount of one token's pending fees (ETH
when the token is zero) to a named recipient; 0xe9a8dd20 pays out a token's whole pending fees, split among
recipients by basis points that sum to 10,000. Neither checks the caller. setAdmin (0x704b6c02) is the only write to
slot 0 and is admin-gated, as is setHub. The hub alone calls 0x58b1a261 (a fee deposit, added to the token's pending
fees) and 0xaecb8086 (returns a recorded deposit), without signatures.

### Checks

- Header facts at block 26,590,000; family `0x0c4f1328`. The post-snapshot rows (#465, task #534) list four
  addresses with this code: 0x0dcd7dfb, 0x0f916498, 0x1cffa026 and 0x3f5e35e0; all four store the admin 0x039a8df2
  in slot 0.
- Both signed functions, called with the current nonce, an open deadline and a throwaway key's signature, revert
  UnauthorizedCaller, so the guards before the comparison pass and only the admin's signature counts.
- Ruled out: an ERC-1271 path (neither selector in the code), DELEGATECALL, any other write to slot 0.
- The admin 0x039a8df2 has no code and has sent 18 transactions, so it is presumed live. It is also the signer of this
  copy's hub, the filed vault 0xb89f4288, and of the filed vault 0x955aaeff.
- If the admin migrates unprepared, setAdmin still answers to its address, so a rotation restores the payouts:
  nothing is locked.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): title, What happens, first Evidence bullet and
  Reviewer notes corrected (two signed payout functions, not one; v 27 or 28, not only 27; the payouts read from the
  bytecode; the cited SLOAD at 0x0187 reads the nonce, not the admin); the missing History heading added; checks
  added for the admin comparison, both signed paths, no ERC-1271, the hub and the admin's nonce.
