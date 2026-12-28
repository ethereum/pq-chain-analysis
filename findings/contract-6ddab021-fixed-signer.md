---
id: contract-6ddab021-fixed-signer
format: 2
title: RFQ pool's trades stop once its fixed quoting key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the trade and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  code: decompiled
  code_url: code/0x3e0b76230ec33fb63b82a3db13ffbddab9a2b99e6c8618936b045e3eb9daf879.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x12467a66b68791f4a7ad4e360d37d16f491ce6af'
value:
  usd: 9252349
  whose: operator
  basis: held
activity:
  txs_90d: 108260
impact: liveness
unfixed: third-party
action: Deploy a new pool with a fresh signer, and move the inventory there, before the rfqSigner key's account
  takes real code.
evidence_level: bytecode
checks:
- id: rfq
  call: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  fn: rfqSigner()(address)
  is: '0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b'
  says: the fixed signer address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapsel
  bytecode: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  has: 8063cf6b6faa14
  says: the dispatcher routes selector 0xcf6b6faa, the quote function
  for:
  - what
- id: nosetter1
  selector: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  fn: setRfqSigner(address)
  absent: true
  says: no function sets the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter2
  selector: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  fn: updateRfqSigner(address)
  absent: true
  says: nor under this alternate name
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  has: 60015afa1561308f57
  says: the recovery forwards all remaining gas to the precompile (PUSH1 1, GAS, STATICCALL), not a fixed amount
  for:
  - notes
- id: onlyowner
  bytecode: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  has: 6001600160a01b035f54163303614a0857565b63118cdaa7
  says: the shared owner check compares CALLER with storage slot 0 and reverts otherwise
  for:
  - evidence-3
  - what
  - whose
- id: withdrawowner
  bytecode: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  has: 8063f3fef3a314
  says: the dispatcher routes selector 0xf3fef3a3 (withdraw) into the shared owner-only check
  for:
  - evidence-3
  - what
  - whose
- id: escapeowner
  bytecode: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  has: 8063339c341814
  says: the dispatcher routes selector 0x339c3418 (escape)
  for:
  - whose
- id: depositowner
  bytecode: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  has: 806347e7ef2414
  says: the dispatcher routes selector 0x47e7ef24 (deposit)
  for:
  - whose
- id: owner
  call: '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  fn: owner()(address)
  is: '0x12467a66b68791f4a7ad4e360d37d16f491ce6af'
  says: the pool's owner
  for:
  - notes
- id: ownercode
  code: '0x12467a66b68791f4a7ad4e360d37d16f491ce6af'
  is: contract
  says: the owner is a Gnosis Safe proxy, not an EOA
  for:
  - notes
- id: signercode
  code: '0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b'
  is: empty
  says: the rfqSigner account has no code today
  for:
  - action
- id: signernonce
  nonce: '0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b'
  is: 0
  says: the rfqSigner account has never sent a transaction
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6ddab021daedcfba8c4e12911b906a69da0e6795'
  is: '39622759112282848786'
  says: the pool holds 39.6 ETH
  for:
  - notes
- id: replay-today
  replay: '0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b'
  run: today
  ok: true
  says: the real quote call succeeds today
  for:
  - evidence-2
- id: replay-eip8151
  replay: '0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b'
  run: eip8151
  ok: true
  says: it still succeeds under plain EIP-8151, since rfqSigner has no code
  for:
  - evidence-2
- id: replay-code
  replay: '0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b'
  run: eip8151_signer_code
  ok: false
  says: it fails once rfqSigner's account has real code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b'
  run: eip8151_signer_delegated
  ok: true
  says: it still succeeds when that account only holds an EIP-7702 delegation
  for:
  - what
- id: "who-sends"
  tx: "0x9fa27d7128912f39a09ab5886f076164049de3e74342135e415789ef2425668e"
  to: "0x6ddab021daedcfba8c4e12911b906a69da0e6795"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-6ddab021, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: escape is not owner-only; the 0x4aab check also admits the slot-10 address 0x79f40744...;
    say withdraw is owner-only and escape admits a second role (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified RFQ pool: every quote must be signed by rfqSigner, a constant with no setter (a real
    quote replays today and under EIP-8151 and fails once that key has code); recovery forwards all gas (not PQ-14).
    The owner Safe still withdraws the inventory directly. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter
    objected that escape also accepts the slot-10 address; the reader cut escape from the card and corrected the
    notes.'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only taker trades stop; the pool's inventory is the operator's own and the owner Safe withdraws it directly; the quoting key is a constant, so third-party."
  claims: "b545f5a2344387a76e829619e173f6d32311094f4a444451e21b604f6182c274"
related: []
---

## What happens

Every trade against this pool needs a quote signed by rfqSigner, a key fixed in the code with no setter. Once that key's account takes real code, no quote recovers. Takers cannot make it vouch. The owner can still move the pool's own inventory out directly, without any signature.

## Evidence

- [rfqSigner](https://etherscan.io/address/0x6ddab021daedcfba8c4e12911b906a69da0e6795#code) returns a constant address; no function sets it.
- [A real quote](https://etherscan.io/tx/0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b) passes today and under EIP-8151, but fails once rfqSigner has real code.
- [withdraw](https://etherscan.io/address/0x6ddab021daedcfba8c4e12911b906a69da0e6795#code) checks only that the caller is the owner, an unrelated key.

## Reviewer notes

### Mechanism

The runtime (unverified, read from the decompiler and the bytecode) recovers a signature with the standard ECDSA precompile, forwarding all remaining gas (byte offset 0x5e42: PUSH1 1, GAS, STATICCALL), so EIP-8151's new gas price does not break this call by itself. The quote function (selector 0xcf6b6faa) requires the caller be a registered counterparty (storage_map_f) and then checks an EIP-712 signature against the constant rfqSigner (0x8bd4a0c911e065d747ef522f0c7338afa8a25c3b, returned by the view at selector 0x6b6fa535); no function writes that constant. A real quote transaction (the cited tx, a single call to this address with selector cf6b6faa) replays successfully today and under plain EIP-8151, and fails once rfqSigner's account has real code, while an EIP-7702 delegation at that address still passes. Separately, the pool's owner (0x12467a66b68791f4a7ad4e360d37d16f491ce6af, a Gnosis Safe proxy, not an EOA) can deposit, add tokens and withdraw (0xf3fef3a3) by a direct call that checks only `CALLER == owner` (storage slot 0) through the shared revert at byte offset 0x49f6, with no signature or dependency on rfqSigner, so the owner's own access to the pool's inventory is unaffected by EIP-8151. escape (0x339c3418) also accepts the address in storage slot 10 (refuter's reading), so the card cites only withdraw. Amended text: takers need the key's signature and lose the trade when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed or capped gas to the precompile (PQ-14): the call forwards all remaining gas (GAS opcode immediately before STATICCALL to address 1), the standard pattern, not a literal amount.
- Ruled out: the owner's own key being this card's subject: the owner is a Gnosis Safe proxy (code at 0x12467a66b68791f4a7ad4e360d37d16f491ce6af), whose own signers are a separate finding on that Safe, not on this pool.
- Ruled out: a direct-call shortcut for the signed quote itself (which would make this PQ-19): the swap selector (0xcf6b6faa) has no branch that skips the rfqSigner check for a trusted caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
