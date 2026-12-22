---
id: contract-3804cd61-own-signature-only-exit
format: 2
title: Fills that pay user deposits stop when a signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the fill then fails and the payer cannot vouch
  for the other signers.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  code: bytecode
  code_url: https://etherscan.io/address/0x3804cd61b234a32a460c15395959d51788fd9bfd#code
  proxy_of: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd547313a2f5203ab05e98878b696171966660734'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have pending fills paid out before a signer's account takes real code; a wallet that vouches keeps its own
  signature working.
evidence_level: bytecode
checks:
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches; an EIP-7702
    delegation recovers
  for:
  - action
  - justification
  - what
- id: sel-fill
  bytecode: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  has: 6304cf862f
  says: the implementation dispatches the fill selector 0x04cf862f
  for:
  - what
- id: sel-deposit
  bytecode: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  has: 6342ef5fbb
  says: the implementation dispatches depositNative(bytes32)
  for:
  - what
- id: native-topic
  bytecode: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  has: 9d4ff7c3f5d72210260658d002d442267505d150ea808b9f829aba3047d94485
  says: the implementation emits NativeDeposited(bytes32,address,uint256)
  for:
  - what
- id: sel-isalloc
  bytecode: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  has: 634dedf20e
  says: the implementation exposes isAllocator(address), which reads the low byte of the slot-2 mapping keyed by
    the address
  for:
  - what
- id: allgas
  bytecode: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  has: 60015afa
  says: the single signature-recovery site pushes precompile 1 and GAS before STATICCALL, forwarding all remaining
    gas
  for:
  - evidence-3
  - what
- id: no1271
  selector: '0x913cd3881d3d37f7fa94ba078901c5519181eff3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-3
- id: fill-tx
  tx: '0x046b5c15da8bc24cd243220b9da295b86a9f2aee5be763b863613ca1de53b356'
  to: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  ok: true
  says: a real fill call to the contract succeeded
  for:
  - evidence-2
  - whose
- id: fill-log
  logs: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  topic: '0x5ebf302889b8261c0e3e121aae2394ea0ac6df7f67c9402cb282ff67a09262ac'
  from: 26253000
  to: 26255000
  has: 578bfc263143ef53fa1e2f7ee86bd17918f26578
  says: the fill's event names the id and fill hash and its data records the payer twice with the amount paid
  for:
  - evidence-2
  - whose
- id: fill-flag
  storage: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  slot: '0x232b2eb375d226d92bc84699dced19ffb6a33c1b58c5c3678cf6cb7045aef40d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the filled flag for the deposit id the fill spent is set at the block
  for:
  - evidence-2
- id: replay-ok
  call: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  data: '0x04cf862f0101000000000000000101a16782e228677bd73d76d61ea50f74c5d327fedd60000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f26578000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f26578dc1b13baf4c4599d9a3e5c49a3c88f76ad410d3290a1262c983d02e7147e1fcc00000000000000000000000000000000000000000000000000011e79190674730000000000000000000000004ae46a509f6b1d9056937ba4500cb143933d2dc800000000000000000000000000000000000000000000000000000000000bfe2b000000000000000000000000000000000000000000000000000000006adb09d1508a3d606e0a77b97c09cac2aaa81913e290a9fb5f94312583b8a4e6427b3779764ab6d9f48b5a5dccb7e007587cbb0530c25c3152ab81416b3209a511f16f7c2056c57e1edaabd5aee13a7abb1e11aa483c722b9a6ec58527030e5ba6542c64a760b3bbe441fe438491db8f35d633d5fd4ddb14394577a226f1df719feb125f3a82df690116c9d82df8e1b221c4df08c11f367df0471b8e5777a78bd765391c76e33d1d921c3e556e758bbf8aa62c8cd47c48402c843c647db30b847c808c671a3c729175c6f38d96cc1de5d514a53a02cb438f9b61313f56a02564d416f9ec'
  from: '0x1580f6E62A22187d0d5adba8ace273bc5521dfA5'
  at: 26253622
  is: 0x
  says: the real fill's exact calldata succeeds at the block before the real fill, from an unrelated address
  for:
  - evidence-1
- id: flip-payer
  call: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  data: '0x04cf862f0101000000000000000101a16782e228677bd73d76d61ea50f74c5d327fedd60000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f26578dc1b13baf4c4599d9a3e5c49a3c88f76ad410d3290a1262c983d02e7147e1fcc00000000000000000000000000000000000000000000000000011e79190674730000000000000000000000004ae46a509f6b1d9056937ba4500cb143933d2dc800000000000000000000000000000000000000000000000000000000000bfe2b000000000000000000000000000000000000000000000000000000006adb09d1508a3d606e0a77b97c09cac2aaa81913e290a9fb5f94312583b8a4e6427b3779764ab6d9f48b5a5dccb7e007587cbb0530c25c3152ab81416b3209a511f16f7c2056c57e1edaabd5aee13a7abb1e11aa483c722b9a6ec58527030e5ba6542c64a760b3bbe441fe438491db8f35d633d5fd4ddb14394577a226f1df719feb125f3a82df690116c9d82df8e1b221c4df08c11f367df0471b8e5777a78bd765391c76e33d1d921c3e556e758bbf8aa62c8cd47c48402c843c647db30b847c808c671a3c729175c6f38d96cc1de5d514a53a02cb438f9b61313f56a02564d416f9ec'
  from: '0x1580f6E62A22187d0d5adba8ace273bc5521dfA5'
  at: 26253622
  reverts_with: '0xdab410d7'
  says: naming a different payer reverts with the fill's signature error
  for:
  - evidence-1
  - justification
  - what
- id: flip-amount
  call: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  data: '0x04cf862f0101000000000000000101a16782e228677bd73d76d61ea50f74c5d327fedd60000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f26578000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f26578dc1b13baf4c4599d9a3e5c49a3c88f76ad410d3290a1262c983d02e7147e1fcc00000000000000000000000000000000000000000000000000011e79190674740000000000000000000000004ae46a509f6b1d9056937ba4500cb143933d2dc800000000000000000000000000000000000000000000000000000000000bfe2b000000000000000000000000000000000000000000000000000000006adb09d1508a3d606e0a77b97c09cac2aaa81913e290a9fb5f94312583b8a4e6427b3779764ab6d9f48b5a5dccb7e007587cbb0530c25c3152ab81416b3209a511f16f7c2056c57e1edaabd5aee13a7abb1e11aa483c722b9a6ec58527030e5ba6542c64a760b3bbe441fe438491db8f35d633d5fd4ddb14394577a226f1df719feb125f3a82df690116c9d82df8e1b221c4df08c11f367df0471b8e5777a78bd765391c76e33d1d921c3e556e758bbf8aa62c8cd47c48402c843c647db30b847c808c671a3c729175c6f38d96cc1de5d514a53a02cb438f9b61313f56a02564d416f9ec'
  from: '0x1580f6E62A22187d0d5adba8ace273bc5521dfA5'
  at: 26253622
  reverts_with: '0xdab410d7'
  says: changing the amount by one wei reverts with the same signature error
  for:
  - evidence-1
- id: withdraw-gated
  call: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  data: '0x300275b80101000000000000000101a16782e228677bd73d76d61ea50f74c5d327fedd60000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f265780000000000000000000000000000000000000000000000000000000000000001'
  from: '0x578bfc263143ef53fa1e2f7ee86bd17918f26578'
  reverts_with: '0xfde2d82c0101000000000000000101a16782e228677bd73d76d61ea50f74c5d327fedd60000000000000000000000000578bfc263143ef53fa1e2f7ee86bd17918f26578'
  says: the direct withdrawal path for the same deposit id refuses the payer with the registry authorization error
    carrying the id and the caller
  for:
  - action
- id: registry
  call: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  fn: payerRegistry()(address)
  is: '0x3121cd7A9ED50EDdf769beDD72C13A38747E41A2'
  says: payerRegistry() returns the registry the fill checks against
  for:
  - what
- id: reg-role
  bytecode: '0x09349f494d92068303b92607e7ccd99c6646ae43'
  has: 636b1d17a9
  says: the registry's implementation dispatches the 0x6b1d17a9 check the fill calls with a value and an address
  for:
  - what
- id: bot-eoa
  code: '0x1580f6e62a22187d0d5adba8ace273bc5521dfa5'
  is: empty
  says: the sender of the real fill has no code at the block
  for:
  - evidence-2
- id: payer-delegation
  code: '0x578bfc263143ef53fa1e2f7ee86bd17918f26578'
  is: delegation
  says: the payer paid in the real fill holds a 23-byte EIP-7702 delegation, which still recovers
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
- id: paused
  call: '0x3804cd61b234a32a460c15395959d51788fd9bfd'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3804cd61, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-16 is Fixed by a vouch; the card carries no unfixed while its own sentences show
    the amended text does not cover it as filed - the fill also needs an allocator''s signature and is sent by a
    bot (evidence-2), so when an allocator''s account takes code the user who loses is neither the sender nor that
    signer: state unfixed: third-party, or file the payer''s-own-signature case in fixed/. (the card was edited
    after this answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A FillPool deposit proxy, unverified code judged from bytecode at the block, with the author''s replay
    and field-flip checks run at block 26253622 just before the recorded fill because the fill''s deadline had passed
    at the pinned block: a fill pays a native-ETH deposit only behind the payer''s own signature, an allocator''s
    signature and a payer-registry check, verified in the same call by code that forwards all gas to the precompile
    with no ERC-1271 fallback. PQ-16, INFORMATIONAL migration notice, impact liveness; the contract held no ETH
    at the block. The refuter''s single objection, that the card carried no unfixed reason while its own sentences
    showed the amended text does not cover it, was resolved by stating unfixed: third-party - the fill also needs
    an allocator signature that the allocator will not vouch for, and a bot sends the fill, so the payer who loses
    is neither the sender nor that signer. Open: which addresses hold the allocator list and the payer-registry
    role, and whether the direct withdrawal serves other deposit ids (it refused the payer for the evidenced one).'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The replay, field-flip and registry checks settle the dual-signature fill; the recorded fill names a code-less sender."
  claims: "f5c505c1e40dab9578cc7cc418642704ddd225da4ef63d9abdf53849042f78b9"
related: []
---

## What happens

The contract takes native-ETH deposits keyed by id and pays one out on a fill; it held no ETH at the block. A fill needs the payer's own signature, an allocator's, and a payer-registry check. A signer's account taking real code stops its signature and the fill; an EIP-7702 delegation still recovers.

## Evidence

- [The contract](https://etherscan.io/address/0x3804cd61b234a32a460c15395959d51788fd9bfd#code) verifies the fill's signatures over its fields; a changed payer or amount reverts with its signature error.
- [This fill](https://etherscan.io/tx/0x046b5c15da8bc24cd243220b9da295b86a9f2aee5be763b863613ca1de53b356) paid 0.505 ETH to the payer from an account with no code and marked the id filled.
- [The contract](https://etherscan.io/address/0x3804cd61b234a32a460c15395959d51788fd9bfd#code) has no ERC-1271 fallback and forwards all gas to the signature precompile.

## Reviewer notes

### Mechanism

The proxy (EIP-1967; admin 0xd547313a2f5203ab05e98878b696171966660734) delegates to 14,540 bytes of unverified code; The dispatcher holds depositNative(bytes32), withdrawNative(bytes32,address,uint256), isAllocator(address) and payerRegistry(). The fill (0x04cf862f; 484 bytes: id, payer, recipient, a word, amount, another address, a value, deadline, then signature material) checks a filled flag on the id (OrderAlreadyFilled), the deadline (0x649b31b) and a marker on the first signature word (0x55a0c9d), then verifies the signatures at its single recovery site (all gas), compares the recovered address with the address named in the call (mismatch 0xdab410d7), requires a recovered address in the allocator mapping isAllocator reads (low byte of keccak(addr,2); 0x3dfc0925), and calls the payer registry with 0x6b1d17a9. It sets the filled flag, emits the fill event (indexed id and fill hash)...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-14: the only recovery site forwards all remaining gas (allgas), so the amended price does not break the path.
- Ruled out: PQ-15 (a signature another party holds and re-checks later): the fill verifies the signatures in the same call that pays out; nothing relied on them earlier.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the code (no1271).
- Ruled out: A signatureless exit for the evidenced deposit: the direct withdrawal path refuses the payer with the registry's authorization error (withdraw-gated); the payer cannot take that deposit back without the signed fill.
- Ruled out: Dormancy: not paused (paused) and fills succeeded within days of the block (fill-log); the path is live. The proxy is upgradeable by its admin contract, so the code itself can change.
- Ruled out: PQ-18 (a sender's gas limit): no failing transaction of this contract is evidenced; the real fill used 149,565 gas.
- Ruled out: Copies: the tool read one address on this code; the card is this address alone.
- Ruled out: The payer in the real fill holds a 23-byte EIP-7702 delegation (payer-delegation) and its sender has no code (bot-eoa); an EIP-7702 delegation still recovers, so the evidenced fill keeps working as they are.
- Ruled out: The amended text not covering the card: the fill also needs an allocator signature that the allocator will not vouch for, and a bot sends the fill, so the payer who loses is neither the sender nor that signer.

### Questions

- Which addresses the allocator mapping lists and which hold the payer-registry role the fill checks: the lists cannot be read from storage without their keys; who holds those keys is not established.
- Whether a function can add or remove allocators or registry signers, and who may call it, was not identified in the unverified code.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
