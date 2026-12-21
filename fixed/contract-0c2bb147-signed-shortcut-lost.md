---
id: contract-0c2bb147-signed-shortcut-lost
format: 2
title: A trading bot's holder loses its signed order route if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay route breaks, and only if the holder's account takes real code; its direct call still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0c2bb1471eea19dc9f072a9d197922f4ab0cc3c7"
  name:
  project:
  label:
  code: decompiled
  code_url: code/7f6d4c7b55121f54851c95d03a95517ffc19b0fbcb8601ac33678ee4e53b1432.sol
  proxy_of: "0xaad30a8204e9662582a0d28a8e3b27684d0af68e"
  copies: 85
  family: "0x7f6d4c7b55121f54851c95d03a95517ffc19b0fbcb8601ac33678ee4e53b1432"
  upgradeable: "no"
  admin: "0x2599a65afd1c29e075c49e0d3eb27af468d26e46"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call mevBuy or mevSell directly, with no signature, before the holder's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: "0x0c2bb1471eea19dc9f072a9d197922f4ab0cc3c7"
  fn: owner()(address)
  is: "0x2599a65afd1c29e075c49e0d3eb27af468d26e46"
  says: the account's holder
  for:
  - admin
  - justification
  - what
  - whose
- id: owner-code
  code: "0x2599a65afd1c29e075c49e0d3eb27af468d26e46"
  is: empty
  says: the holder has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0x2599a65afd1c29e075c49e0d3eb27af468d26e46"
  is: 5
  says: the holder has sent 5 transactions
  for:
  - notes
- id: mevbuy-fn
  selector: "0xaad30a8204e9662582a0d28a8e3b27684d0af68e"
  fn: mevBuy(address)
  says: the implementation has a mevBuy function
  for:
  - action
  - evidence-2
  - what
- id: holderbuy-fn
  selector: "0xaad30a8204e9662582a0d28a8e3b27684d0af68e"
  fn: holderBuy(address,address,uint256,uint256,bytes)
  says: the implementation has a holderBuy function taking a nonce and a signature
  for:
  - evidence-1
  - what
- id: one-address-slot
  bytecode: "0xaad30a8204e9662582a0d28a8e3b27684d0af68e"
  has: "8da5cb5b"
  says: the only stored address the implementation exposes is the holder, read by this selector
  for:
  - notes
- id: mevbuy-owner-ok
  call: "0x0c2bb1471eea19dc9f072a9d197922f4ab0cc3c7"
  data: "0x2a2926010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2599a65afd1c29e075c49e0d3eb27af468d26e46"
  reverts_with: "0xc2caa2a6"
  says: a call from the holder passes the caller check and reverts only for sending no ETH
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mevbuy-other
  call: "0x0c2bb1471eea19dc9f072a9d197922f4ab0cc3c7"
  data: "0x2a2926010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: another address cannot call mevBuy
  for:
  - evidence-2
- id: holderbuy-nonce
  call: "0x0c2bb1471eea19dc9f072a9d197922f4ab0cc3c7"
  data: "0xad5c5581000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x756688fe"
  says: holderBuy checks a nonce before anything else
  for:
  - evidence-1
  - what
- id: holderbuy-invalid-sig
  call: "0x0c2bb1471eea19dc9f072a9d197922f4ab0cc3c7"
  data: "0xad5c5581000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004186bd21cf25b25d21f468ee0f5e25d8265332484b1fcc40fb1e9118f6c2db59a864540b2d03f7738ab3027d94acebe85d7312ef9b65e30d1b7924e8b22e68209a1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8baa579f"
  says: with the correct nonce, a well-formed but unrelated signature is rejected
  for:
  - evidence-1
  - justification
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holderBuy reaches ecrecover against the stored holder; mevBuy takes the holder's direct call (checked on chain); the action now offers only the direct call."
  claims: "b762919103f8e2976223964a266f83db9fbd2ec3b8ac30d6de09ed25ba9cc93e"
related: []
---

## What happens

This trading bot buys for its holder either when the holder calls mevBuy directly, or when anyone relays a signed order through holderBuy. If the holder's account takes real code, only the signed relay stops; the direct call keeps working.

## Evidence

- [holderBuy](code/7f6d4c7b55121f54851c95d03a95517ffc19b0fbcb8601ac33678ee4e53b1432.sol) takes a nonce and a signature, checks the nonce, and calls the ecrecover precompile; the only stored address in the whole contract is the holder.
- [mevBuy](code/7f6d4c7b55121f54851c95d03a95517ffc19b0fbcb8601ac33678ee4e53b1432.sol) accepts a direct call from the holder (confirmed on chain) and from no one else.

## Reviewer notes

### Mechanism

The clone is a 45-byte EIP-1167 proxy of an unverified implementation (0xaad3...8e), decompiled with a disassembler. mevBuy, mevSell and rescue each require msg.sender to equal the stored holder (slot 0, custom error NotOwner) and call no precompile: none of their checks use a signature at all. holderBuy takes the same kind of action (a buy through the same router) but with no holder-only guard in its own body; it checks a nonce against storage slot 1 (custom error at 0x756688fe, confirmed on chain for a stale nonce) and then reaches the ecrecover precompile (address 1) before reverting with InvalidSignature for a well-formed but unrelated signature (confirmed on chain). The implementation exposes exactly one address-typed storage variable, the holder itself (slot 0, read by the owner() selector); holderBuy compares against that same value, so a correctly signed order from the holder reaches the same buy action mevBuy reaches directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so holderBuy stops recognising the holder's signature; mevBuy, which never calls ecrecover, is unaffected either way.

### Checks

- Header facts: this address alone, at block 26,590,000; 85 addresses run this code, each its own account with its own holder.
- Ruled out: a stored-key notice with no direct call (PQ-17): mevBuy, mevSell and rescue all accept the holder's plain call with no signature, confirmed on chain; the signed route is a lost shortcut, not the only way in.
- Ruled out: an own-key reading (PQ-20): the one address compared on any path is the holder, read through its own getter, not the address the code runs at.
- Ruled out: per-account variance: the caller and nonce checks are part of the shared implementation, identical for every account of this family; only the stored holder address and its nonce differ per account.

### History

- 2026-12-09: scaffolded and judged from a disassembly of the unverified implementation and on-chain calls.
- 2026-12-09: confirmed by parithosh:01a257b2-46d3 (#672); the action no longer offers a holder change, since the decompiled code has no function that writes the holder.
