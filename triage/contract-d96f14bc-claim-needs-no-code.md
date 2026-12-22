---
id: contract-d96f14bc-claim-needs-no-code
format: 2
title: "Ticket holders who move their account to code cannot claim here"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a holder moves its account to code; then the ticket claim refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 149
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell holders to claim their tickets before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  has: "339150813b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE) in twelve places"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: claim-selector
  bytecode: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  has: "c129ff32"
  says: "the dispatcher pushes the selector 0xc129ff32 of the ticket claim"
  for:
  - what
  - evidence-1
- id: buy-tx
  tx: "0xee00283ddc791b0f2ee760496ee71d855469caf629cd1a361dc4611b4c404103"
  to: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  ok: true
  says: "a player's ticket buy with ETH succeeded while the game ran"
  for:
  - evidence-2
- id: caller-given-code
  call: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  data: "0xc129ff320000000000000000000000000000000000000000000000000000000000000000"
  from: "0xeab2c050b4c88b7a12d94063456758b838e02d68"
  override:
    "0xeab2c050b4c88b7a12d94063456758b838e02d68":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the ticket claim reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-7702-code
  call: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  data: "0xc129ff320000000000000000000000000000000000000000000000000000000000000000"
  from: "0xeab2c050b4c88b7a12d94063456758b838e02d68"
  override:
    "0xeab2c050b4c88b7a12d94063456758b838e02d68":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "the ticket claim reverts when the caller's account carries an EIP-7702 designator"
  for:
  - what
  - evidence-2
  - justification
- id: caller-without-code
  call: "0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7"
  data: "0xc129ff320000000000000000000000000000000000000000000000000000000000000000"
  from: "0xeab2c050b4c88b7a12d94063456758b838e02d68"
  reverts_with: "no match num found"
  says: "the same claim from the codeless account runs past the gate and stops at the ticket lookup"
  for:
  - what
  - evidence-2
- id: caller-code
  code: "0xeab2c050b4c88b7a12d94063456758b838e02d68"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: caller-nonce
  nonce: "0xeab2c050b4c88b7a12d94063456758b838e02d68"
  is: 16
  says: "the calling account's key has sent transactions"
  for:
  - notes
sources:
- who: "skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates, the claim selector, the buy transaction and the replay pair hold on the node: with code the claim reverts with the file's reason, past the gate without it. Whether any ticket remains claimable stays open."
  claims: "8a0869c175629845ebba5bd8609e3d7dcd86283c97fd39b741947466bec19c89"
related: []
---

## What happens

This unverified lottery takes ETH for tickets and pays a winning ticket's prize to its holder through a claim function that refuses a caller with code. A holder whose account moves to code can no longer claim what the game owes it, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7#code) reads the caller's code size in twelve places and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xeab2c050b4c88b7a12d94063456758b838e02d68) bought tickets with ETH while the game ran; from its codeless account today the claim stops at the ticket lookup, and with code on the account it reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is an unverified ticket game; it was read from its decompilation. The buy entry (selector 0xc7b82e46) takes ETH and carries an "Order Amount Error" check. The claim (selector 0xc129ff32, named ticket by the ABI match) requires the caller's code size to be zero, reverting with "sorry humans only" otherwise, checks the claim against the game's phase, and transfers the ticket's prize to msg.sender. Two view functions that report a caller's prize and locked balance carry the same gate. The gate reads the caller's own code size (CALLER, EXTCODESIZE), never ORIGIN, and the claim's transfer to the caller is at 0x1199. The only other ETH exit is kill (selector 0x41c0e1b5), which sends the whole balance to the owner stored in slot 2 behind the same gate; no other path pays a holder. An account that adopts code under EIP-8298 keeps it for good, so what the game owes the holder stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: the claim of ticket 0 from 0xeab2c050b4c88b7a12d94063456758b838e02d68 (no code, 16 transactions) reverts with "no match num found"; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry humans only". A second buyer's account behaves the same.

### Questions

- Which ticket numbers, if any, remain claimable and by whom is not established: the players probed stop at the ticket lookup, so the balance the contract holds may be expired-pool ETH that no claim reaches.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-20: #3976: the payout path read again from the runtime bytecode at block 26,664,000: the gate reads the caller's code size, and only the claim pays a holder; which tickets remain claimable stays open.
