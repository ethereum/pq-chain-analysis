---
id: contract-431af7a9-7702-own-key-only
format: 2
title: Account's own signature stops counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; as real code the account's own signature is refused. Fund moves
  do not use it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x431af7a91de74c7f9268f1a0d2cf8a5d76b18a8f'
  code: verified
  code_url: https://etherscan.io/address/0x977c271bdedacb1744f50847675fb0a67ddc5cd6#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that answers isValidSignature without relying on the account's
  own key.
evidence_level: source
checks:
- id: deleg
  code: '0x431af7a91de74c7f9268f1a0d2cf8a5d76b18a8f'
  is: delegation
  target: '0x977c271bdedacb1744f50847675fb0a67ddc5cd6'
  says: the account holds an EIP-7702 delegation to the FundAccount code
  for:
  - action
  - justification
  - what
- id: isvalid
  source: '0x977c271bdedacb1744f50847675fb0a67ddc5cd6'
  file: src/core/FundAccount.sol
  lines:
  - 88
  - 95
  has: ECDSA.tryRecoverCalldata(_digest, _signature) == address(this)
  says: isValidSignature accepts a signature only if it recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x977c271bdedacb1744f50847675fb0a67ddc5cd6'
  file: src/core/FundAccount.sol
  lines:
  - 105
  - 113
  has: '!UserAccount(payable(_b.parent)).approves(digest_, _coSig[:_split])'
  says: execute asks the parent's approval and a separate attestor, not the account's own recovery
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-431af7a9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account''s own signature stops counting if it takes real code. This account runs a Puppet fund-account
    delegate through an EIP-7702 delegation. Its isValidSignature accepts only a signature from the account''s own
    key. If the holder gave the account real code, that answer fails; a delegation keeps working. Fund moves ask
    a parent and an attestor, not that key. Keep the EIP-7702 delegation, or move to logic that answers isValidSignature
    without relying on the account''s INFORMATIONAL PQ-20 (confirmed), kept from the old entry. Refuter agree.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "1782c02edd96f41abb55f2dc7e089d847a8c15d18f05773d09ad3d09322feb9e"
related: []
---

## What happens

This account runs a Puppet fund-account delegate through an EIP-7702 delegation. Its isValidSignature accepts only a signature from the account's own key. If the holder gave the account real code, that answer fails; a delegation keeps working. Fund moves ask a parent and an attestor, not that key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x977c271bdedacb1744f50847675fb0a67ddc5cd6#code) returns the ERC-1271 magic value only when the signature recovers to the account itself.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to FundAccount. isValidSignature (FundAccount.sol lines 88-95) compares the recovered address with address(this). genesis (lines 74-86) does the same once, and reverts after the account is bound, which it is at the block. execute (lines 97-130) needs the module as caller, the parent's approval and a separate attestor key, never the account's own recovery.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: genesis: its own-key check is a one-time step already done (parent set at the block, lines 79-81).
- Ruled out: execute: needs msg.sender == module, the parent's approves() and an attestor's signature, not the account's own key (lines 97-112); so held funds are not locked by this.
- Ruled out: The one real transaction (3ce785ce...) replays as failing only when the attestor 0x6099...7e75 has real code: a different key and a different issue, not this card's; no check cites it.
- Ruled out: Whether any contract asks this account's isValidSignature is not known (needs logs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
