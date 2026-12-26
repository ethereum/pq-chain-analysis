---
id: contract-f2e3dcb8-7702-own-key-only
format: 2
title: Proposer account's funds lock if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  code: decompiled
  code_url: code/0xd49dd10fb8967c65915cd9c1bf06672027dd517e127a639d949444c3a850a9ff.sol
  copies: 1
  admin: '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
value:
  usd: 370
  whose: users
  basis: held
activity:
  txs_90d: 83342
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move it to logic with another key, before it takes real code.
evidence_level: executed
checks:
- id: deleg
  code: '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  is: delegation
  target: '0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7'
  says: the account's code is an EIP-7702 delegation to logic 0x8241e749
  for:
  - justification
  - what
- id: nonce
  nonce: '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  is: 67173
  says: the account is a key-held EOA in use (nonce 67,173)
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  is: '204795702899756190'
  says: the account holds 0.205 ETH
  for:
  - evidence-3
  - what
  - whose
- id: domain
  call: '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TrustlessProposer
  - Custom.Spire.TrustlessProposer.1.1.9
  - '1'
  - '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's logic is TrustlessProposer (Custom.Spire 1.1.9), signing under a domain bound to this account
  for:
  - what
- id: owner
  storage: '0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  slot: '0xe7fa1ffab665877187cd0ec61ba8d0cbe922dc1456ae66dffa52b17b778ce502'
  is: '0x000000000000000000000000f2e3dcb8aebf306bf68f5de3b42ca49def7d14f8'
  says: the logic's stored owner is the account itself
  for:
  - evidence-3
  - what
  - whose
- id: gate
  bytecode: '0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000009ccc2f3ecde026230e11a5c8799ac7524f2bb294161480159061082c5750333014155b1561086357
  says: the signed call accepts only 0x9ccc2f3e or the account itself as caller
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1614610951576040517f37e8456b
  says: the recovered address must equal the account's own address (ADDRESS), else it reverts 0x37e8456b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 reply
  for:
  - evidence-1
  - what
- id: usetx
  tx: '0x2aa308a67b6582b5f4c3baaec32844766060d5b68a82a6094ff91361f647017f'
  to: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  ok: true
  says: a real call into the gated proxy that runs this account's signed call, at block 26,382,113
  for:
  - evidence-2
- id: replay-ok
  replay: '0x2aa308a67b6582b5f4c3baaec32844766060d5b68a82a6094ff91361f647017f'
  run: eip8151
  ok: true
  says: with the delegation it still succeeds under EIP-8151
  for:
  - evidence-2
  - justification
  - what
- id: replay-code
  replay: '0x2aa308a67b6582b5f4c3baaec32844766060d5b68a82a6094ff91361f647017f'
  run: eip8151_self_real_code
  ok: false
  says: with the logic placed as real code at the account it reverts
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f2e3dcb8, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card leaves value.whose empty and prints ''whose funds not established''; the 0.205
    ETH is this key-held account''s own balance, moved only by its own key (as sender, as owner = itself, or by
    its signature through 0x9ccc), so set value.whose to users and back it with the bal, nonce and owner checks.
    Every other part holds. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 67,173, 0.205 ETH) on unverified TrustlessProposer logic: signed call
    0xab98c5f8 requires the recovery to equal the account itself; owner functions require the account as caller;
    no ERC-1271; if it adopts the logic as real code its ETH locks. The account''s own money (users). LOW -> INFORMATIONAL
    PQ-20, funds-locked. Refuter objected only to whose; the reader set users with its checks and resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "7f4c766c4906eb243729e950d6cd660ede556925f8afa1eca99a83be362a2475"
related: []
---

## What happens

This account runs TrustlessProposer logic through an EIP-7702 delegation, which keeps working. A gated caller forwards calls the account signed; they run only if the signature recovers to the account. As real code it could not sign, its owner is itself, and EIP-3607 stops it sending: its funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7#code) runs a signed call only when the recovery equals the account's own address, and has no ERC-1271 reply.
- [This transaction](https://etherscan.io/tx/0x2aa308a67b6582b5f4c3baaec32844766060d5b68a82a6094ff91361f647017f) succeeds under EIP-8151 with the delegation and reverts with the logic placed as real code at the account.
- The [account](https://etherscan.io/address/0xf2e3dcb8aebf306bf68f5de3b42ca49def7d14f8) holds 0.205 ETH and is its own logic's owner.

## Reviewer notes

### Mechanism

0xf2e3dcb8 is an EOA (nonce 67,173) whose code is the EIP-7702 indicator to 0x8241e749d2b8066cf2f6d4b0eb3f261626815ff7 (unverified, 5,391 bytes; its EIP-712 domain reads name TrustlessProposer, version Custom.Spire.TrustlessProposer.1.1.9, bound to this account). Function 0xab98c5f8 first requires msg.sender to be 0x9ccc2f3e...b294 (a proxy) or the account itself (bytecode 0x7e7-0x831), then recovers an EIP-712 digest with the precompile (forwarding all gas) and compares the result with ADDRESS, reverting 0x37e8456b otherwise (0x89c, 0x904-0x928); only then does it call the stored target with the signed calldata and value. The owner, kept at ERC-7201 slot 0xe7fa...e502, is the account itself at the block; the owner-only functions (withdrawGas, a token sweep to the owner, transferOwnership, setTargetAddress) check msg.sender, so as real code nobody could call them: the account cannot send (EIP-3607) and cannot call itself without the signed path. Under EIP-8151 the delegation keeps recovering; as real code the recovery returns nothing and every signed call reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or other-key path: the logic has no isValidSignature selector, and the recovery is compared only with ADDRESS (0x904-0x928); the stored owner is the account itself.
- Ruled out: other steps checking the same signer: the two-week window shows 12,287 recoveries in 10,199 transactions, every one returning this account and run in this account's own code, so the real-code replay's revert is this logic's check.
- Ruled out: breaks-by-itself: the replays 0x2aa3...017f and 0x3fdf...9de7 succeed under EIP-8151 alone (+800 and +2,000 gas) with sender limits 523,548 and 965,898 against 415,494 and 778,041 used; the recovery forwards all gas, so no gas amount is fixed in the code.
- Ruled out: use: 83,342 transactions called this account in the 90 days to the block; the two replayed ones were sent by 0x8b56...9aff to the gated proxy 0x9ccc...b294.
- Ruled out: copies: the study counts 3 accounts on this code; EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
