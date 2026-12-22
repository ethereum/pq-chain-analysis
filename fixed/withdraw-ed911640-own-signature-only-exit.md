---
id: withdraw-ed911640-own-signature-only-exit
format: 2
title: Withdraw responders must resolve before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a transfer's responder moves its own account to real code; until then its signature
  counts as before.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  name: Withdraw
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xed911640fd86f92fd1337526010adda8f3eb8344#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Resolve every open Withdraw transfer before moving a responder's account to real code.
evidence_level: source
checks:
- id: transfer-needs-defund
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/CMCAdjudicator.sol
  line: 240
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: a transfer can be disputed only after a channel dispute was lodged
  for:
  - what
- id: resp-sig
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/transferDefinitions/Withdraw.sol
  lines:
  - 94
  - 100
  has: resolver.responderSignature,
  says: resolve requires the responder's signature over the withdraw data
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/transferDefinitions/Withdraw.sol
  lines:
  - 103
  - 104
  has: balance.amount[1] = state.fee;
  says: on a valid responder signature the initiator's amount goes to zero and the responder gets the fee
  for:
  - action
  - evidence-1
  - what
- id: cancel
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/transferDefinitions/Withdraw.sol
  line: 91
  has: if (keccak256(resolver.responderSignature) == keccak256(b)) {
  says: an all-zero resolver cancels and leaves the balance unchanged
  for:
  - what
- id: ecdsa
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 64
  - 65
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and a zero result reverts
  for:
  - justification
  - what
- id: adj-resolve
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 311
  - 317
  has: balance = transferDefinition.resolve(
  says: a channel's defundTransfer calls the transfer definition's resolve before the dispute expires
  for:
  - what
- id: adj-expiry
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 324
  - 327
  has: balance = cts.balance;
  says: after the dispute expires the initial balance is returned without resolve
  for:
  - what
- id: call-cancel
  call: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  data: '0x8ef98a7e0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222'
  says: resolve with the cancel resolver returns the initiator's 100 unchanged and 0 to the responder
  for:
  - evidence-2
  - what
- id: call-signed
  call: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  data: '0x8ef98a7e00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111110000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000011111111111111111111111111111111111111110000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041087df68c17484432c3a0c84fe2f55c292095de16d4051764e275d0b6d87bc7c04f45ef88f4188c174c8a862edbbffdcdcc1e5e7b30321d5b7da9255488fe48ae1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000011111111111111111111111111111111111111110000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: resolve with the responder's signature returns 0 to the initiator and the fee of 5 to the responder
  for:
  - evidence-2
  - what
- id: team
  source: '0xed911640fd86f92fd1337526010adda8f3eb8344'
  file: src.sol/transferDefinitions/Withdraw.sol
  line: 9
  has: '@author Connext <support@connext.network>'
  says: the source names Connext as its author
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-ed911640, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the initiator gets the amount back only in a channel dispute lodged before the responder''s
    account took code; afterwards disputeChannel rejects every state (it re-checks the responder''s ECDSA signature),
    so no Withdraw transfer can be disputed. The card should say so.; whose (cold read): the card never says the
    loss falls on the responder, whose side pays an already-executed withdrawal again (the card was edited after
    this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Connext Withdraw transfer definition: in a channel dispute, resolve burns the initiator''s amount
    and pays the responder its fee only on the responder''s ECDSA signature (lines 94-104); an all-zero resolver
    cancels, and after expiry the initial balance returns. Nothing here is checked again after another party relied
    on it, so not PQ-15: the responder alone loses by migrating. Moved from PQ-15 CRITICAL to PQ-16 own-signature-only-exit,
    INFORMATIONAL, a candidate with the author''s question on who acts as responder (whose left empty). The refuter
    objected that what-2 held only for a dispute already open (a new channel dispute needs both participants'' ECDSA
    signatures, CMCAdjudicator 93-94 and 240) and that the card did not say whose loss it is; I scoped what-2 to
    an open dispute with the refuter''s check (transfer-needs-defund) and resubmitted. Whose stays empty: who bears
    the loss turns on whether the withdrawal was already paid on chain, which the card cannot show per transfer.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdraw.sol 94-104 needs the responder's ecrecover signature to pay the fee; CMCAdjudicator 324-327 returns the balance at expiry; both node calls match"
  claims: "21dcf06ca537b992b6b783a28867f4923e5b6cfe68c348541e27e0b49a7101f4"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 9 of src.sol/transferDefinitions/Withdraw.sol in the verified source reads \"@author Connext <support@conn"
  claims: "8f5ee4777c7991f86aacd30acc413d3b20a8b8a70b1668a932b2480bd361c059"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: connext: Withdraw.sol:9 reads \"@author Connext <support@connext.network>\"; all 10 checks and the header facts hold on the node"
  claims: "66ecf006beaa572514fb3aea1456ee65e7f0176a81dfe82d110eb96c0beb5370"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the responder sends defundTransfer itself (CMCAdjudicator.sol:307), so its own wallet vouches for its signature in that transaction and it takes its fee; the transfer dispute still needs a channel dispute first, over a state both participants signed (CMCAdjudicator.sol:356), so the fee also depends on the channel co-signer, as on the channel''s own cards.'
related: []
---

## What happens

In a channel dispute, Connext's Withdraw transfer burns the initiator's amount and pays the responder its fee only with the responder's ECDSA signature. If the responder's account takes real code while a dispute is open, that signature fails and the initiator gets the amount back at expiry.

## Evidence

- [resolve](https://etherscan.io/address/0xed911640fd86f92fd1337526010adda8f3eb8344#code) needs the responder's signature over the withdraw data, then zeroes the initiator's amount and pays the fee.
- [resolve](https://etherscan.io/address/0xed911640fd86f92fd1337526010adda8f3eb8344#code) at the block returns the balance unchanged on a cancel, and zero plus the fee with a responder's signature.

## Reviewer notes

### Mechanism

Withdraw.resolve (lines 77-108) is called by a Connext channel's defundTransfer (CMCAdjudicator, line 313) while a transfer dispute is open. An all-zero 65-byte resolver cancels and returns the balance unchanged (line 91). Any other resolver must hold the responder's signature over state.data, checked by LibChannelCrypto.checkSignature (line 18): OpenZeppelin ECDSA.recover over the Vector-prefixed digest, which calls ecrecover and requires a non-zero result (ECDSA.sol lines 64-65), compared with state.responder. On success the initiator's amount is set to 0 and the responder's to state.fee (lines 103-104). After the dispute expires, defundTransfer returns the initial balance without calling resolve (CMCAdjudicator lines 324-327). Under EIP-8151 a responder whose account has real code recovers no address, so only the cancel and the expiry remain, both of which give the initiator its whole amount back: the responder loses the fee and the burn of an amount the initiator withdrew with the co-signed commitment. resolve is pure and reads msg.sender nowhere, so a direct call from the responder does not replace the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked (rated): the responder's signature is the only one this contract checks on chain; when it stops counting, the initiator who relied on the co-signed withdrawal gets its amount back (cancel at line 91, expiry at CMCAdjudicator lines 324-327), so no other party loses; the loss falls on the responder that migrated.
- Ruled out: the initiator's signature in create (lines 65-71): no contract in the verified source calls create on chain; CMCAdjudicator calls only resolve (line 313).
- Ruled out: an ERC-1271 path: checkSignature only compares the recovered address with the alleged signer (LibChannelCrypto line 18).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover (line 64); the runtime code has no PUSH2 0x0bb8 and calls with GAS STATICCALL.
- Ruled out: the channel's own co-signed state and withdraw commitment are checked by the ChannelMastercopy, filed as separate cards; this address holds no funds and has no storage or copies in the dossier.
- Team: line 9 of src.sol/transferDefinitions/Withdraw.sol in the verified source reads "@author Connext <support@connext.network>".

### Questions

- Which accounts act as responders of Withdraw transfers using this definition (Connext routers or users)? Not readable without logs, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
