---
id: contract-054b3294-signed-shortcut-lost
format: 2
title: Relayed USDC bridging stops for users whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks by itself; a user that moves to real code loses only the relayed path and keeps the
  direct one.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  code: bytecode
  code_url: https://etherscan.io/address/0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 552
impact: liveness
action: Tell users whose accounts move to real code to bridge by calling the CCTP V2 token messenger directly.
evidence_level: bytecode
checks:
- id: precompile
  bytecode: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  has: 805260015afa1561
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  has: 5b6001600160a01b036103fb610b5d565b166001600160a01b03909116036108f757
  says: the recovered address is compared with the first argument and the call reverts when they differ
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: arg0
  bytecode: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  has: 5b6004356001600160a01b0381168103
  says: the value compared is the address in the call's first argument, the user
  for:
  - evidence-1
  - what
  - whose
- id: messenger
  call: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  fn: tokenMessengerV2()(address)
  is: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  says: the contract sends burns to the CCTP V2 token messenger at 0x28b5a0e9
  for:
  - action
  - what
- id: usdc
  call: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the token it moves is USDC
  for:
  - what
- id: direct-proxy
  storage: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x555e272506c06e7e559d57418563742afe363ec8'
  says: the token messenger runs implementation 0x555e2725
  for:
  - action
  - justification
  - what
- id: direct-fn
  selector: '0x555e272506c06e7e559d57418563742afe363ec8'
  fn: depositForBurnWithHook(uint256,uint32,bytes32,address,bytes32,uint256,uint32,bytes)
  says: the token messenger has a public depositForBurnWithHook that a user calls directly
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x9dbf76ca118d90e965a4b1b283762212eef72092db73b33444f43c27c19b0a7c'
  to: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  ok: true
  says: a relayed request to this contract succeeded
  for:
  - evidence-2
- id: usdc-out
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000cf5fd775382f519002cf00ea921613f19e817a7c'
  - '0x000000000000000000000000054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  from: 26406626
  to: 26406626
  min: 1
  says: in that block the signing user's USDC moved to this contract
  for:
  - evidence-2
  - whose
- id: burn
  logs: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  topic: '0x0c8c1cbdc5190613ebd485511d4e2812cfa45eecb79d845893331fedad5130a5'
  topics:
  - '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  from: 26406626
  to: 26406626
  min: 1
  says: in that block the token messenger burned USDC deposited by this contract
  for:
  - evidence-2
  - what
- id: relay-event
  logs: '0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8'
  topic: '0x6d57ed4f82fd019e1c2680b9f80299197aef59fc92520a31f940587230c6fdf6'
  topics:
  - '0x000000000000000000000000cf5fd775382f519002cf00ea921613f19e817a7c'
  - '0x00000000000000000000000054962d5c4716ecb88e161f9d99d1b464d8889527'
  from: 26406626
  to: 26406626
  min: 1
  says: this contract logged the request of user 0xcf5fd775 sent by another account, 0x54962d5c, the relayer
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-054b3294, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''an EIP-7702 delegation keeps working'' overstates; the replay with the signer delegated
    reverts. A delegation passes this contract''s check, but USDC''s receiveWithAuthorization then asks the account''s
    delegate by ERC-1271 (Circle''s SignatureChecker checks code size), so relayed bridging keeps working for a
    delegated user only if its delegate code answers isValidSignature. The card should say that, or drop the delegation
    clause (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified CctpForwarder: a relayer bridges a user''s USDC through CCTP V2 on that user''s ECDSA-signed
    request; a user whose account takes real code loses only this relayed route and can call the token messenger
    directly: moved to signed-shortcut-lost, INFORMATIONAL under PQ-19 (was LOW). Correction after the refuter:
    dropped ''an EIP-7702 delegation keeps working'' (USDC then asks the delegate through ERC-1271); resubmitted
    and accepted.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode at 0x3eb compares the ecrecover result with calldata word 0x04 and jumps to 0x8f7, which reverts 0xebe05229; messenger impl has public depositForBurnWithHook; relay tx logs match"
  claims: "312a6ebfb9b4a60ced148887465764ff8505179055b293c7b237ba3f8dbdbfd6"
related: []
---

## What happens

This contract lets a relayer send a user's USDC to another chain through CCTP V2 when that user signs the request. A user whose account moves to real code can no longer sign it. That user can still bridge by calling the token messenger directly.

## Evidence

- [The bytecode](https://etherscan.io/address/0x054b3294ddd9cb5b24e61d52ef882ea6feca3cf8#code) recovers the request's signer with ecrecover and reverts unless it is the user named in the call.
- [A relayed transaction](https://etherscan.io/tx/0x9dbf76ca118d90e965a4b1b283762212eef72092db73b33444f43c27c19b0a7c) moves the signing user's USDC through this contract into a CCTP V2 burn.

## Reviewer notes

### Mechanism

Function 0xa1124286 (args: user, amount, max fee, destination domain, min finality, recipient, ..., deadline, two signatures) checks the deadline and amounts, builds an EIP-712 hash (typehash 0xd66b6396..., domain CctpForwarder version 1), recovers the first signature with OpenZeppelin ECDSA (precompile 0x01 called with all gas) and compares the result with calldata word 0x04, the user; on mismatch it reverts with 0xebe05229. The second 65-byte signature goes to USDC receiveWithAuthorization (0xef55bec6), which moves the user's USDC to this contract; it then approves the token messenger and calls depositForBurnWithHook (0x779b432d) or depositForBurn (0x8e0250ee). No branch skips the recovery for a caller or asks ERC-1271. The contract holds nothing; the only other external function, rescueToken, is limited to the constant rescuer 0x05406f73...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or caller path: the comparison with the named user is unconditional (bytes at 0x3eb-0x40c) and the dispatcher has no other bridging function.
- Ruled out: the replay of 0x9dbf76ca... with code at the signer (reverts) is not cited: the same transaction also has USDC receiveWithAuthorization check the same user's signature, so the revert does not isolate this contract.
- Ruled out: something breaking with nobody migrating: the EIP-8151 replay of 0x9dbf76ca... succeeds, and the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: the old root issue (entry by own signature): nothing is registered or joined; the user spends its own USDC in the same call, and the token messenger offers the same act directly.
- Ruled out: an exit locked behind the signature: the contract holds no user funds between calls; USDC passes through in one call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
