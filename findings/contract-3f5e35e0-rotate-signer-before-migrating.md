---
id: contract-3f5e35e0-rotate-signer-before-migrating
format: 2
title: Signed fee payouts stop if the admin account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the admin account takes real code; the admin can rotate the key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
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
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  fn: admin()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer whose signatures count is the stored admin
  for: [what, evidence-2]
- id: recover
  bytecode: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  has: 5260019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on the signed claim's path
  for: [what, evidence-1]
- id: admin-guard
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  fn: setAdmin(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x5c427cd9"
  says: only the admin may call setAdmin; another caller gets UnauthorizedCaller
  for: [what, justification, evidence-2]
- id: admin-rotates
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  data: "0x704b6c02000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: "0x"
  says: the admin's own direct call to setAdmin succeeds, so the admin can hand the key over without a signature
  for: [what, justification, action, evidence-2]
- id: payout-other-key
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  data: "0x7e96d31d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x5c427cd9"
  says: a signed single payout (current nonce, open deadline) signed by another key reverts UnauthorizedCaller after recovery
  for: [what, evidence-1]
- id: split-other-key
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  data: "0xe9a8dd200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000002710000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x5c427cd9"
  says: a signed split payout (shares summing to 10,000) signed by another key reverts UnauthorizedCaller after recovery
  for: [what, evidence-1]
- id: payout-nonce
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  fn: nonce()(uint256)
  is: 0
  says: the one-time nonce both signed payouts consume is 0, so no signed payout has run on this copy
  for: [notes]
- id: hub
  call: "0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624"
  fn: hub()(address)
  is: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  says: this copy's hub
  for: [evidence-2]
- id: admin-account
  code: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: empty
  says: the admin account has no code today
  for: [justification]
- id: admin-nonce
  nonce: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: 18
  says: the admin has sent transactions, so it is presumed live
  for: [notes]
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
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signed payouts recover against the stored admin (other keys revert UnauthorizedCaller), the admin can call setAdmin directly, and it has no direct payout"
  claims: "bec987d75fa9f01684ba142a68e5faf83628a83285b828b759fc83b342f517e4"
related: []
---



## What happens

This unverified fee vault pays out its pending fees, to one recipient or split among several, on a message
signed by its stored `admin`, recovered with ECDSA; `setAdmin` hands the key to another account. If the
admin account takes real code, both signed payouts stop until the admin replaces itself.

## Evidence

- [The decompiled code](code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol) recovers an ECDSA signer and compares it with the stored `admin`,
  behind a deadline and a one-time nonce; a signature by another key is refused.
- [setAdmin](https://etherscan.io/address/0x3f5e35e0a7f7149a8cadd593df493bf2fa21e624#readContract) writes `admin`
  and answers only to the admin (UnauthorizedCaller otherwise); this copy's hub is 0x955aaeff225689b877fa69ca873dfdf40d60c6dd.

## Reviewer notes

### Mechanism

Read from the bytecode (the decompile loses the tails and marks 0xe9a8dd20 as view). Two signed functions take
a struct with a deadline, the one-time `nonce` (slot 4) and a 65-byte signature (v 27 or 28, 0/1 normalised):
0x7e96d31d (token, recipient, amount) pays an amount of a token's pending fees (slot 2) to the recipient;
0xe9a8dd20 (token, recipients with shares summing to 10,000) pays all of a token's pending fees by those shares.
Both build an EIP-712 digest, recover with the ecrecover precompile, require a non-zero signer equal to `admin`
(slot 0, read at 0x0c1a) or revert UnauthorizedCaller, then raise the nonce and pay ETH or the token.
setAdmin (0x704b6c02) is admin-gated and writes slot 0; setHub is admin-gated. The hub alone records fees
(0x58b1a261) and pays out one recorded fee (0xaecb8086), without a signature; the admin has no direct payout,
so this is not a signed shortcut with a twin (PQ-17, not PQ-19).

### Checks

- Header facts at block 26,590,000; row 278 of the post-snapshot rows (#465, task #534), family `0x0c4f1328`
  (rows 275-278 run the same code).
- The admin 0x039a8df2 is one account for all four copies, without code and with transactions (nonce 18 at the
  block), so it is presumed live; it is also the signer of the filed hubs 0x955aaeff (row 266) and 0xb89f4288
  (row 641 of #604). This copy's hub is 0x955aaeff, whose card is filed.
- Both signed payouts, called with the current nonce, an open deadline and a signature by another key, revert
  UnauthorizedCaller; a stale nonce reverts InvalidNonce first. The nonce is 0 at the block: no signed payout
  has run here. The admin's own setAdmin call succeeds in eth_call.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): two signed payouts, not one, read from the
  bytecode with what they pay; dropped the wrong SLOAD offset (0x0187 is the nonce getter); new title; added checks.
