---
id: contract-6d367e9d-signed-shortcut-lost
format: 2
title: A contract records a grant signed by an account's own key
status: candidate
severity: INFORMATIONAL
justification: The account's own signature grants its sender for one transaction; a direct call grants it until a date it sets.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code
  proxy_of: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  copies: 1
  family: "0x3628f947ef36e7c23fef764332410a56abff02dfa88d82c5cb2e8fe9190d5c39"
  upgradeable: "yes"
  admin: "0x5fdbec90d8b00a4b83e2fc0cccddcd1e2a1b34e2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Grant directly once the account takes real code; the signed path stops working.
evidence_level: bytecode
checks:
- id: eip712
  bytecode: "0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what]
- id: signed-grant
  call: "0x00000000000000000000000000000000c1841f01"
  data: "0x6b195f6d0000000000000000000000000773ef7a800bbbabfc50a913c06e9c0175751fd6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041f77a67515a5a7d5e9b22d3735de60ef3b187515cfccfd55b1bece3d0d8db86f97b66a87acd62e338c09b495a9cc1ae25ed16bc86761bba19a65388f75e3729de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x00000000000000000000000000000000c1841f01": {code: "0x365f5f375f5f365f5f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65af115605d57639610005460e01b5f526004356004523060245260205f60445f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65afa15605d5760205ff35b5f5ffd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a stub sender makes the signed call, then the read 0x96100054 on the account and itself says true
  for: [what, evidence-1, justification]
- id: signed-grant-transient
  call: "0x00000000000000000000000000000000c1841f01"
  data: "0x6b195f6d0000000000000000000000000773ef7a800bbbabfc50a913c06e9c0175751fd6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041f77a67515a5a7d5e9b22d3735de60ef3b187515cfccfd55b1bece3d0d8db86f97b66a87acd62e338c09b495a9cc1ae25ed16bc86761bba19a65388f75e3729de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x00000000000000000000000000000000c1841f01": {code: "0x365f5f375f5f365f5f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65af115605d5763e9afae0060e01b5f526004356004523060245260205f60445f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65afa15605d5760205ff35b5f5ffd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the same run through the read 0xe9afae00 also says true, so the grant is the transient one
  for: [what, justification]
- id: no-grant-unsigned
  call: "0x00000000000000000000000000000000c1841f01"
  data: "0x6b195f6d0000000000000000000000000773ef7a800bbbabfc50a913c06e9c0175751fd6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041f77a67515a5a7d5e9b22d3735de60ef3b187515cfccfd55b1bece3d0d8db86f97b66a87acd62e338c09b495a9cc1ae25ed16bc86761bba19a65388f75e3729de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x00000000000000000000000000000000c1841f01": {code: "0x63e9afae0060e01b5f526004356004523060245260205f60445f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65afa1560395760205ff35b5f5ffd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: without the signed call the read 0xe9afae00 on the same account and stub sender says false
  for: [what]
- id: signed-twice-reverts
  call: "0x00000000000000000000000000000000c1841f01"
  data: "0x6b195f6d0000000000000000000000000773ef7a800bbbabfc50a913c06e9c0175751fd6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041f77a67515a5a7d5e9b22d3735de60ef3b187515cfccfd55b1bece3d0d8db86f97b66a87acd62e338c09b495a9cc1ae25ed16bc86761bba19a65388f75e3729de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x00000000000000000000000000000000c1841f01": {code: "0x365f5f375f5f365f5f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65af115604957365f5f375f5f365f5f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65af115604957005b5f5ffd"}}
  reverts: true
  says: the stub sender repeats the same signed call in one transaction and the second reverts
  for: [what]
- id: signed-wrong-sender
  call: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  data: "0x6b195f6d0000000000000000000000000773ef7a800bbbabfc50a913c06e9c0175751fd6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041f77a67515a5a7d5e9b22d3735de60ef3b187515cfccfd55b1bece3d0d8db86f97b66a87acd62e338c09b495a9cc1ae25ed16bc86761bba19a65388f75e3729de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x280b8bd4"
  says: the same signature from another sender reverts with an error naming the account and the address recovered
  for: [what]
- id: signed-wrong-nonce
  call: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  data: "0x6b195f6d0000000000000000000000000773ef7a800bbbabfc50a913c06e9c0175751fd6000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041f77a67515a5a7d5e9b22d3735de60ef3b187515cfccfd55b1bece3d0d8db86f97b66a87acd62e338c09b495a9cc1ae25ed16bc86761bba19a65388f75e3729de1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000c1841f01"
  reverts_with: "0x634d7842"
  says: a signed call with a counter of 7 reverts with an error naming the account, counter 0 and 7
  for: [what]
- id: direct-grant
  call: "0x00000000000000000000000000000000c1841f01"
  data: "0x00000000"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x00000000000000000000000000000000c1841f01": {code: "0x7f83f27aa40000000000000000000000000773ef7a800bbbabfc50a913c06e9c016000527f75751fd6000000000000000000000000000000000000000000000000000000006020527f713fb300000000000000000000000000000000000000000000000000000000006040525f5f60445f5f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65af11560ec57639610005460e01b5f527300000000000000000000000000000000c1841f01600452730773ef7a800bbbabfc50a913c06e9c0175751fd660245260205f60445f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65afa1560ec5760205ff35b5f5ffd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the stub sender, as the account, calls 0x83f27aa4 and the read 0x96100054 then says true for its grantee
  for: [what, evidence-1, action, justification]
- id: direct-grant-stored
  call: "0x00000000000000000000000000000000c1841f01"
  data: "0x00000000"
  from: "0x2222222222222222222222222222222222222222"
  override: {"0x00000000000000000000000000000000c1841f01": {code: "0x7f83f27aa40000000000000000000000000773ef7a800bbbabfc50a913c06e9c016000527f75751fd6000000000000000000000000000000000000000000000000000000006020527f713fb300000000000000000000000000000000000000000000000000000000006040525f5f60445f5f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65af11560ec5763e9afae0060e01b5f527300000000000000000000000000000000c1841f01600452730773ef7a800bbbabfc50a913c06e9c0175751fd660245260205f60445f736d367e9d7e160a38dd593d1d41eb3c9d4f8930a65afa1560ec5760205ff35b5f5ffd"}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the same run through 0xe9afae00 says false, so the direct grant is stored and not transient
  for: [what, justification]
- id: direct-used
  tx: "0x1b3dffe3a7d66b65376b9110a94b01868e38e375a59cd929c71b612241b9cf00"
  to: "0x6d367e9d7e160a38dd593d1d41eb3c9d4f8930a6"
  ok: true
  says: an account (0x77969475) granted 0x19f84d30 directly with 0x83f27aa4, no signature, and the transaction succeeded
  for: [notes]
- id: handler-impl
  storage: "0x5a86e46958a1db4eb00c19b7ce0fd7ea3801c960"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000ae0dfd3f09ba4088a2507f2b36c86c6a33320652"
  says: the module's handler runs the code at 0xae0dfd3f
  for: [what, notes]
- id: handler-reads-grant
  bytecode: "0xae0dfd3f09ba4088a2507f2b36c86c6a33320652"
  has: "604051632584001560e21b8152"
  says: the handler's code writes the selector 0x96100054 (0x25840015 shifted left by 2) for a call, the read that reports either grant
  for: [what, notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews: []
related: []
---

## What happens

An account's own signature gives the sender a grant on that account for one transaction and raises its counter. The module's handler accepts that grant or a stored one, which the account makes by a direct call with an end date. Real code at the account costs it only the signed way.

## Evidence

- The [bytecode](https://etherscan.io/address/0xb245bfe0e8d4675cc16dd081b8b2a56dd55332f1#code) requires the account itself as signer; the contract then reports the sender as granted.

## Reviewer notes

### Mechanism

The implementation 0xb245bfe0's 0x6b195f6d takes (account, counter, signature). It builds an EIP-712 digest from the counter, the account and msg.sender (so a signature made for one sender fails from another), recovers it (ecrecover at pc 0x2427) and requires it to equal the account (SUB at pc 0xf33). It then raises the account's counter, writes a transient flag keyed by (account, msg.sender) at pc 0xf82 and emits an event. The flag is reported by 0xe9afae00(account, grantee) and by 0x96100054(account, grantee), which also reports a stored record with an expiry.

Direct twin: 0x83f27aa4, read as (grantee, expiry): called by the account itself it stores that record for the grantee; nothing is signed. Expiry 1 reverts; 1797000000 and 1900000000 (after the block's timestamp) pass. 0xa0b45033 writes a record under the same key and reverts in every call tried. The only transient writes in the code are at pc 0xf82 (the signed call) and pc 0x1366 (0x41f1a17a, under a different key).

### Checks

- The checks run the stub sender at 0x...c1841f01 (code given by `override`), so state set earlier in the transaction is read back. The signature is a throwaway key's, made for that sender.
- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The module's handler 0x5a86e469 runs 0xae0dfd3f (handler-impl), whose code calls 0x96100054 with the selector written in shifted form (handler-reads-grant), so a signed and a direct grant count the same there.
- Not read: 0x1a635e24, 0x3fd864eb, 0x7b23b694, 0x830e0dcf, 0x4063b606. The permit setters 0xa540bd66 and 0x41f1a17a are keyed by (id, address) and write other keys. The earlier note that the setters are the twins keyed by CALLER is dropped.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the owner, the sibling compare and the recovery path at the block; the permitTransient flow's expected address is the narrowed read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime matched; compare target and guard traced; question narrowed.
- 2026-12-11: rebased on #1563's reading.
- 2026-12-11: #1841: 0x6b195f6d is not only a counter bump: it also sets a same-transaction grant for (account, sender); the direct twin is 0x83f27aa4, not the permit setters. Traced on a local fork; checks added.
- 2026-12-13: #1974 (parithosh:01a257b2-46d3): read the module's callers in the study's traces: the direct grant was used once (direct-used), the signed entry and the grant getters never; the question is now one only the team can answer.
- 2026-12-31: #6948: justification rewritten to the grant checks.
- 2026-12-31: #6948 (parithosh:01a257b2-46d3, 8254484386): the handler reads 0x96100054; question dropped, direct grant reworded as lasting to its end date.
