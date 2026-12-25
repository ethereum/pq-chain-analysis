---
id: contract-eb15d05e-own-signature-only-exit
format: 2
title: A party that takes real code cannot sign a disputed escrow's settlement
status: candidate
severity: INFORMATIONAL
justification: Only the arbitrator sends the ruling call, which needs a party's ECDSA signature, so that party cannot
  vouch first.
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0xeb15d05e72dd120d6bade287f818efbe16abdf6b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d5afdaaaa6ad835d59fa01d08b2547d10092dbc'
value:
  usd: 229
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Tell buyers and sellers with open trades to settle them by release or cancel before moving their accounts
  to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  is: contract
  bytes: 15032
  says: 'the escrow''s runtime code at the block: 15,032 bytes of contract code'
  for:
  - evidence-1
- id: eip191
  bytecode: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the code carries the personal-message prefix the recovery hashes, so the checked signatures are personal-signatures
    of a trade hash
  for:
  - what
- id: recovgas
  bytecode: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  has: '0x60018187878760405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa'
  says: 'the shared recovery call: the precompile address is pushed and GAS precedes the staticcall, so it forwards
    all remaining gas'
  for:
  - evidence-3
- id: stipend
  bytecode: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  has: '0x6108fc8286039081150290604051600060405180830381858888f1'
  says: the payout transfers push the 2,300-gas stipend and call the recipient
  for:
  - notes
- id: no-erc1271
  bytecode: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  has: '0x1626ba7e'
  absent: true
  says: the final isValidSignature selector is absent, so there is no ERC-1271 path
  for:
  - notes
- id: sel-setrelayer
  selector: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: setRelayer(address)
  says: the owner's setter for the relayer key is in the code
  for:
  - evidence-2
- id: owner
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: owner()(address)
  is: '0x1D5AfdaAAA6Ad835d59Fa01D08B2547d10092Dbc'
  says: the stored owner, which can set the relayer, the arbitrator and the fee withdrawal
  for:
  - evidence-2
- id: arbitrator
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: arbitrator()(address)
  is: '0x1D5AfdaAAA6Ad835d59Fa01D08B2547d10092Dbc'
  says: the stored arbitrator the ruling call requires as its sender
  for:
  - what
- id: relayer
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: relayer()(address)
  is: '0x1D5AfdaAAA6Ad835d59Fa01D08B2547d10092Dbc'
  says: the stored relayer the escrow-creation signature must recover to
  for:
  - evidence-2
- id: arb-eoa
  code: '0x1d5afdaaaa6ad835d59fa01d08b2547d10092dbc'
  is: empty
  says: the account holding the owner, arbitrator and relayer roles has no code
  for:
  - what
- id: fees-zero
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: no ETH held is recorded as collected fees
  for:
  - whose
- id: fees-cap
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: withdrawFees(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x1D5AfdaAAA6Ad835d59Fa01D08B2547d10092Dbc'
  reverts_with: Amount is higher than amount available
  says: the owner's fee withdrawal is capped by the recorded fees and refuses more than the zero recorded
  for:
  - whose
- id: nofallback
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  data: '0x00000000'
  reverts: true
  says: 'an unknown call entry reverts: the code has no fallback'
  for:
  - whose
- id: arb-gate
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: resolveDispute(bytes16,address,address,uint256,uint16,uint8,bytes32,bytes32,uint8)()
  args:
  - '0x00000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  reverts_with: Must be arbitrator
  says: the ruling call refuses a sender that is not the stored arbitrator
  for:
  - evidence-1
  - justification
  - what
- id: party-sig
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: resolveDispute(bytes16,address,address,uint256,uint16,uint8,bytes32,bytes32,uint8)()
  args:
  - '0x00000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  from: '0x1D5AfdaAAA6Ad835d59Fa01D08B2547d10092Dbc'
  reverts_with: Must be buyer or seller
  says: from the arbitrator, the ruling refuses a signature that recovers to neither party named in the call (here
    a garbage signature)
  for:
  - evidence-1
  - justification
  - what
- id: relayer-gate
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: createEscrow(bytes16,address,address,uint256,uint16,uint32,uint32,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Must be relayer
  says: opening an escrow refuses a signature that does not recover to the stored relayer (here a garbage signature)
  for:
  - evidence-2
- id: release-direct
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: release(bytes16,address,address,uint256,uint16)(bool)
  args:
  - '0x00000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  reverts_with: Must be seller
  says: 'release acts on the caller: it refuses a sender that is not the trade''s seller'
  for:
  - action
  - what
- id: buyer-direct
  call: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  fn: buyerCancel(bytes16,address,address,uint256,uint16)(bool)
  args:
  - '0x00000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 0
  - 0
  reverts_with: Must be buyer
  says: 'a buyer''s cancel acts on the caller: it refuses a sender that is not the trade''s buyer'
  for:
  - action
  - what
- id: tx-deposit
  tx: '0x6e68f10a9f8fe21204c4689785897fb7fb69e39b3dee00b729280c719a11b3bd'
  to: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  ok: true
  says: a successful escrow deposit into this contract (block 8,554,236)
  for:
  - whose
- id: tx-cancel
  tx: '0x867d44e6252968049a2b5ba6e6a9d081910325b6022824f2773a5097f2a882eb'
  to: '0xeb15d05e72dd120d6bade287f818efbe16abdf6b'
  ok: true
  says: a successful seller's direct cancel through this code (block 8,599,375)
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched earlier in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb15d05e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An escrow arbitrator contract, unverified code judged from a decompilation and bytecode at the block:
    the ruling call resolveDispute admits only the stored arbitrator and needs a buyer-or-seller signature; release
    and buyerCancel stay open by a direct call. PQ-16, INFORMATIONAL migration notice, impact liveness, users''
    funds: a party whose account takes real code cannot have its disputed split ruled on, while its own direct paths
    keep working. unfixed: no-vouch - the arbitrator''s single transaction recovers before any call out, so a party''s
    code cannot have run first; the census''s third-party reading corrected. The refuter agreed with no objections;
    its strongest attacks (the arbitrator ruling on its own signature, a vouch path in the settling transaction)
    failed against the party check and the sender gate. Two sibling paths on the same contract (an escrow-creation
    invitation checked against the replaceable stored relayer, and batchRelay''s party-signed instructions beside
    the direct calls) are named in the card''s ruled-out notes, not folded into this notice. Open: whether an escrow
    is still open at the block, and any recovery after the census''s last count at block 8681377.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The arbitrator gate, the party-signature check and the direct release and cancel paths settle the card; the recovery forwards all gas with no ERC-1271 path."
  claims: "bd0338e0a32930570b42929b0a694efa7426242f4b1a2fbad896516e0c6ee1d6"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim about the mechanism still holds (unchanged, all re-run ok). The team name localcryptos rested only on a `ref` to the team's GitHub repository, never re-run; the runtime bytecode is unverified on Sourcify and Routescan and carries no identifying string, so nothing re-runnable names a team. contract.project is emptied and the open question is recorded; the card stays a candidate."
  claims: "40d81f86b9e55667b6de71d462a639f4d95e9f94619705e7d610a77529dbc86b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The arbitrator sends the call and chooses the outcome, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "3ec674be8cd97a1db7c03ee77f5c63184d74c454b479a8e5a43019f6f05af037"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: arbitrator shows the ruling call requires the stored arbitrator as its sender, who chooses the outcome: a set party, no-vouch holds"
  claims: "3ec674be8cd97a1db7c03ee77f5c63184d74c454b479a8e5a43019f6f05af037"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: arbitrator shows the ruling call requires the stored arbitrator as its sender, who chooses the outcome: a set party, no-vouch holds"
  claims: "0227f7e4f01964c4ca0a87ecf7e64637e6cb5279e761b986140b4f072e51e77a"
related: []
---

## What happens

A disputed trade settles only on the buyer's or seller's signature, which only the arbitrator can submit. A party with real code could vouch only if that call ran its account's code first, which nothing makes happen. Release and cancel stay open by direct call.

## Evidence

- The ruling call refuses a sender other than the stored arbitrator and any signature missing the trade's parties ([code](https://etherscan.io/address/0xeb15d05e72dd120d6bade287f818efbe16abdf6b#code)).
- Opening an escrow needs the stored relayer's signature; the owner can replace that key ([code](https://etherscan.io/address/0xeb15d05e72dd120d6bade287f818efbe16abdf6b#code)).
- The recovery call forwards all remaining gas to the signature precompile ([code](https://etherscan.io/address/0xeb15d05e72dd120d6bade287f818efbe16abdf6b#code)).

## Reviewer notes

### Mechanism

The escrow keeps one packed word per trade (exists, sellerCanCancelAfter, totalGasFeesSpentByRelayer) keyed by the hash of the trade arguments. The direct actions gate on the caller: release refuses a sender other than the trade's seller, buyerCancel a sender other than the buyer, and sellerCancel returns the funds to the seller after its cancel-request window. A ruling (resolveDispute) admits only the stored arbitrator as sender, then recovers a signature over the personal hash of the trade id and the resolve instruction byte and requires it to be the seller or buyer named in the call; it deletes the escrow and pays each party its percent of the value minus recorded fees, by 2,300-gas transfers. The recovery is one shared helper: the personal-message prefix, then the precompile with all remaining gas — no fixed gas amount caps it. Opening an escrow takes the stored relayer's signature over the trade terms; the same account holds the owner and arbitrator roles (one key-held account, no code) and can replace the relayer with setRelayer. A relayer-side batchRelay entry broadcasts party-signed instructions beside the direct functions, the whitepaper's no-relay path. Only the arbitrator can send resolveDispute. It chooses the outcome, so no party can count on it to call that party's wallet first, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. Recorded fees are zero, so the ETH held is escrowed deposits; the owner's withdrawal is capped by that record.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The escrow-creation invitation compares with the stored relayer, which the owner (the same account) can replace: a rotate-before-migrating notice of its own, not this row's issue.
- Ruled out: The relayer's batchRelay entry broadcasts party-signed instructions beside the direct functions: a signed-shortcut path of its own, not this row's issue.
- Ruled out: An owner sweep of escrowed ETH: the fee withdrawal is capped by recorded fees, zero at the block.
- Ruled out: Payouts are 2,300-gas transfers the submitter sends: a second lock for code-recipients, not rated here.

### Questions

- which team runs it; bytecode unverified, no identifying string; the repo match is a `ref`, not re-run (#4199).
- Whether any trade is still open at the block was not read: open escrows are keyed by a hash only the service's records hold, and event logs were not scanned.
- The census that flagged this row last counted a recovery of this code at block 8,681,377; nothing later was checked.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: project name removed, nothing re-runnable (#4199).
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: the arbitrator sends the call and chooses the outcome, so it stays no-vouch.
