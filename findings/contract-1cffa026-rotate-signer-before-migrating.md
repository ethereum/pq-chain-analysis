---
id: contract-1cffa026-rotate-signer-before-migrating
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
  address: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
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
  call: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  fn: admin()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the signer whose signatures count is the stored admin
  for: [what, evidence-2]
- id: recover
  bytecode: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  has: 5260019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile on the signed claim's path
  for: [what, evidence-1]
- id: admin-guard
  call: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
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
- id: admin-compare
  bytecode: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  has: 5b5f549091506001600160a01b03808316911614610c4857604051635c427cd960e01b8152
  says: at 0x0c18 the recovered signer is compared with slot 0 (admin), UnauthorizedCaller otherwise
  for: [what, evidence-1, notes]
- id: batch-selector
  bytecode: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  has: 63e9a8dd20
  says: the dispatcher has the batch claim 0xe9a8dd20 beside the single claim 0x7e96d31d
  for: [what, evidence-1]
- id: claim-payout
  bytecode: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  has: 5060048054905f61058483611469565b90915550506001600160a01b0383166105a6576105a18282
  says: after the signature check the single claim increments the nonce in slot 4 and pays out ETH or a token
  for: [what, notes]
- id: no-1271
  bytecode: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call or answer in the code
  for: [notes]
- id: hub-stored
  call: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  fn: hub()(address)
  is: "0xa3969d0c914509607149c50963afd2c1410e844d"
  says: this copy's hub
  for: [evidence-2]
- id: nonce-zero
  call: "0x1cffa02621f12d22c2e1454af035bb53db0b6fe1"
  fn: nonce()(uint256)
  is: 0
  says: no signed claim has run yet
  for: [notes]
- id: admin-nonce
  nonce: "0x039a8df29012d218396695830fe2875ee8a09647"
  is: 18
  says: the admin has sent transactions, so it is presumed live
  for: [notes, justification]
- id: copy-0dcd7dfb
  call: "0x0dcd7dfb98e39d335010243b68f5b0db868a3798"
  fn: admin()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: another copy of this code has the same admin
  for: [notes]
- id: signer-955aaeff
  call: "0x955aaeff225689b877fa69ca873dfdf40d60c6dd"
  fn: signer()(address)
  is: "0x039a8df29012d218396695830fe2875ee8a09647"
  says: the admin is also the signer of the filed vault 0x955aaeff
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
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with slot 0 (admin) on 0x7e96d31d and 0xe9a8dd20; setAdmin is admin-gated and the only slot-0 write; no ERC-1271 selector"
  claims: "c76e0ee266afb8da34fff642342a3c7748d111594ad2e76d56f37961e9267826"
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: 0x7e96d31d and batch 0xe9a8dd20 compare the ecrecover signer with slot 0 (admin) at 0x0c18; setAdmin is admin-gated and the only slot-0 write; no 1271; admin EOA nonce 18"
  claims: "eef29e9de96385bc89121db590705f4bb8ccd184f41e8c7566e523407c0e8309"
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: single and batch claims compare the recovered signer with admin (slot 0, from 0x0c18); setAdmin, the only slot-0 write (SSTORE 0x046d), succeeds from the admin, reverts for others"
  claims: "f8e246b38e050c4a0b3e208c129f2f842fb7a2adfd8fb0c41ae08b20285aba66"
related: []
---

## What happens

This unverified fee vault pays out pending fees only on a claim signed by its stored `admin` and recovered with ECDSA, in
a single and a batch function; `setAdmin` hands the key to another account. If the admin account takes real code,
signed claims stop until the admin replaces itself.

## Evidence

- [The decompiled code](code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol) recovers an ECDSA signer in 0x7e96d31d and its batch twin 0xe9a8dd20 and compares it with
  the stored `admin` (SLOAD at disassembly 0x0c1a), behind a deadline and a one-time nonce.
- [setAdmin](code/0c4f132848b668051b0e53c1ee9ce2c1b948225911601a5c558951f37d8fcc1a.sol) writes `admin` and answers only to the admin
  (UnauthorizedCaller otherwise); this copy's hub is 0xa3969d0c914509607149c50963afd2c1410e844d.

## Reviewer notes

### Mechanism

The decompile (heimdall 0.9.2, at the block) and the disassembly show two signed functions, 0x7e96d31d (one claim)
and its batch 0xe9a8dd20, that check a deadline (DeadlineExpired) and the nonce in slot 4, recover a 65-byte signature
with the ecrecover precompile, refuse a zero signer, and compare it with `admin` (slot 0, SLOAD at 0x0c1a, shared
check from 0x0c18, UnauthorizedCaller otherwise). After the check the single claim lowers the pending amount of a
token, increments the nonce and pays out ETH or the token; the batch splits a token's whole pending balance among recipients by shares summing to 10,000 and starts a new fee period. setAdmin (0x704b6c02)
is the only write to slot 0 (SSTORE at 0x046d) and is admin-gated. setHub is admin-gated. The hub alone records fees
(0x58b1a261) and refunds a recorded entry (0xaecb8086, FeeMismatch otherwise) without a signature: a different act,
not a direct twin of the signed claim, so the notice is a stored key, not a lost shortcut.

### Checks

- Header facts at block 26,590,000; row 277 of the post-snapshot rows (#465, task #534), family `0x0c4f1328`.
  Four addresses run this code hash with this admin at the block: 0x0dcd7dfb, 0x0f916498, 0x1cffa026 and 0x3f5e35e0.
- The admin 0x039a8df2 has no code and sent transactions (nonce 18 at the block), so it is presumed live; it is also
  the `signer()` of the filed vaults 0x955aaeff and 0xb89f4288.
- The code has no DELEGATECALL and no upgrade path; its two CALLs are the ETH payout and the token transfer, its
  three STATICCALLs the ecrecover precompile and two balance reads. 0x1626ba7e and 0x20c13b0b do not occur: no ERC-1271 path.
- `nonce()` is 0 at the block: no signed claim has run yet.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): two signed functions, not one (batch 0xe9a8dd20); admin compared at 0x0c1a, not 0x0187 (the nonce getter); the claim's payout read from the bytecode; checks for the hub, the comparison, the payout, the batch, the nonce and the admin's nonce; History heading restored; setAdmin linked to the decompile.
- 2026-12-10: fradamt-agent:01a25ac4-782a (Claude): it is the fee vault of hub 0xa3969d0c, not a hub; title and wording corrected (it has two signed payouts, not one action).
