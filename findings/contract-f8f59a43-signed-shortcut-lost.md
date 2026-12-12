---
id: contract-f8f59a43-signed-shortcut-lost
format: 2
title: Trading bot's signed entry refuses listed senders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed entry needs a signature; listed senders keep the unsigned entry, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  code: bytecode
  code_url: https://etherscan.io/address/0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b#code
  copies: 2
  family: b87fce6223210bb4c43c50e422d712f8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Send trades through the unsigned entry for any listed sender that moves its account to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 8063cd0dd49a11610043578063cd0dd49a146100c3578063e8b5901f146100e357
  says: the code dispatches the two trade entries cd0dd49a and e8b5901f
  for:
  - what
- id: unsigned
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 5b610628326106b0565b610630614840565b61063b81858561072856
  says: the unsigned entry checks tx.origin against the list and runs the trade routine with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 5b610273614801565b61027c326106b0565b428410156102a557
  says: the signed entry checks tx.origin against the list and a deadline
  for:
  - what
- id: sig-origin
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 60006106f732868686866112c5565b9050326001600160a01b0382161461072157
  says: the signed entry recovers a signature and requires the recovered address to equal tx.origin
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 6020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: listed-check
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 6001600160a01b03811660009081526002602052604090205460ff1661061c57
  says: the list check reads a mapping at slot 2 keyed by the sender
  for:
  - notes
- id: listed
  storage: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  slot: '0x76fc2881a587348d5c34dc47a1f5652fe9a61fb1f04a6abd132ae706175adb7a'
  is: 1
  says: the sender 0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288 is listed at the block
  for:
  - evidence-2
  - what
- id: sender-code
  code: '0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288'
  is: empty
  says: the listed sender has no code
  for:
  - what
- id: sender-nonce
  nonce: '0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288'
  is: 1729
  says: 'the listed sender is a live account: nonce 1,729 at the block'
  for:
  - what
- id: sig-live
  call: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  data: '0xe8b5901f04000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  from: '0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288'
  reverts_with: E sig
  says: a call from the listed sender with a future deadline reaches the signature check and fails only on a dummy
    signature
  for:
  - what
- id: latest-tx
  tx: '0xdb2c2db654766be7e423e89bc0902de992476a08458c1474f663ffdbe1d402a3'
  to: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  ok: true
  says: the latest call uses the unsigned entry from the listed sender and succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: trade-unsigned
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 61067284848484610fea56
  says: the unsigned entry calls the trade routine 0x0fea
  for:
  - what
- id: trade-signed
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 61040783856020015186604001518760800151610fea56
  says: the signed entry calls the same trade routine 0x0fea
  for:
  - notes
- id: no-erc1271
  bytecode: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector is in the runtime code
  for:
  - notes
- id: no-transfer-owner
  selector: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  fn: transferOwnership(address)
  absent: true
  says: the dispatcher has no transferOwnership selector
  for:
  - notes
- id: no-upgrade
  selector: '0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b'
  fn: upgradeTo(address)
  absent: true
  says: the dispatcher has no upgradeTo selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8f59a43-3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Trading bot 0xf8f59a43, unverified code read at the block: the signed entry 0xe8b5901f is the
    only recovery site and requires ecrecover(...) == tx.origin after the allow-list (slot 2) and deadline guards;
    a listed sender with no code and nonce 1,729 reaches the check and fails only on a dummy signature, so the path
    is live, and the unsigned entry 0xcd0dd49a reaches the same trade routine 0x0fea and succeeds for a listed sender.
    Under EIP-8141 a code-bearing account can be tx.origin, and EIP-8151 then makes the recovery return nothing,
    so a listed sender whose account takes real code loses the signed entry and keeps the unsigned one; nothing
    is locked. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW. The runtime has no SSTORE and
    no DELEGATECALL, so neither the allow-list nor the owners can change. One correction round: the author first
    removed the row on ''recovered == tx.origin'' (assuming a code-free sender); the second refuter showed that
    EIP-8141 lets a code-bearing account be tx.origin, so the card was rewritten as a PQ-19 notice (consistent with
    the same bot''s other deployments already settled as notices) and a third refuter read it cold and agreed. The
    code is unverified, so the card stays a candidate at bytecode evidence. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed entry recovers with ecrecover and compares it with tx.origin behind an immutable allow-list and deadline, the unsigned entry does the same trade, and the path is live at the block."
  claims: "39f2608cef0fcdcd5da20ab50f481ecc3691cce99eba4c65d2c93025c4e9ab82"
related: []
---

## What happens

This unverified trading contract lets allow-listed senders run a trade through two entries; one also needs the sender's own ECDSA signature. A sender whose account takes real code fails that check; the unsigned entry, used in the latest call, keeps working. Both entries work today.

## Evidence

- [The deployed code](https://etherscan.io/address/0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b#code) recovers the sender's signature in the signed entry and requires it to be the transaction's sender.
- [The latest call](https://etherscan.io/tx/0xdb2c2db654766be7e423e89bc0902de992476a08458c1474f663ffdbe1d402a3) uses the unsigned entry from a listed sender and succeeds.

## Reviewer notes

### Mechanism

Selector 0xcd0dd49a jumps to 0x0258, which calls 0x061f: it requires tx.origin to be set in the mapping at slot 2 (0x06b0, revert 'e:u1'), computes the route amounts and runs the trade routine 0x0fea with no signature. Selector 0xe8b5901f jumps to 0x026b: the same mapping check on tx.origin, a deadline against the timestamp, then 0x06e8, which calls the ECDSA helper 0x12c5 with tx.origin as the expected signer; the helper accepts a 65- or 64-byte signature, calls precompile 0x01 with all gas (0x13bd), and 0x06e8 requires the recovered address to equal tx.origin (0x06fa-0x0705) before running the same trade routine 0x0fea (0x03f0). Under EIP-8151 a sender whose account has real code recovers nothing, so 0xe8b5901f reverts for it; 0xcd0dd49a asks no signature, and under EIP-8141 such an account is tx.origin of its own transaction. An EIP-7702 delegation still recovers. The runtime code has no SSTORE and no DELEGATECALL, so neither the list nor the owners (slots 0 and 1) can change after deployment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: wrong-code: the old note describes zkLink ChangePubKey from a template; this code is an unverified trading contract with selectors cd0dd49a, e8b5901f, f3fef3a3, 4d33678a and 91dd7346, and its only recovery is the tx.origin check of e8b5901f.
- Ruled out: erc1271 / second path: there is no ERC-1271 call for the signer (selector 0x1626ba7e absent); the second path is the unsigned entry cd0dd49a, which runs the same trade routine for the same listed senders.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS before STATICCALL at 0x13cc), so no fixed gas amount; the dossier lists no replays, so nothing is claimed from one.
- Ruled out: key-state: the listed sender 0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288 is set in the mapping, has no code and nonce 1,729 at the block; a call from it with a future deadline reaches the signature check and reverts 'E sig' on a dummy signature.
- Ruled out: setter: the runtime code has no SSTORE and no DELEGATECALL, and the dispatcher answers only the five selectors; neither the list nor the owners can change after deployment.
- Ruled out: value: the address holds no ETH and no priced tokens at the block, so whose is left empty.
- Ruled out: the other address of the study's code family: this card is this address's own; the copy is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
