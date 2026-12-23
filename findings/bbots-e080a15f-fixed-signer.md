---
id: bbots-e080a15f-fixed-signer
format: 2
title: B-BOTS allowlist mints fail if reopened after the gatekeeper takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyer mints are locked; if reopened, buyers need a ticket of a fixed key and cannot make its account
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  name: BBOTS
  code: verified
  code_url: https://etherscan.io/address/0xe080a15f40e3da761e5efebd3b39e91627016c1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c19c960c849c8c1191591c44077aeea01f2fefd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the gatekeeper's account takes real code, run any new allowlist phase; after that, use the public
  phase or owner mints.
evidence_level: source
checks:
- id: ctor
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  line: 80
  has: gatekeeper = _gatekeeper;
  says: the constructor sets the key, the one write to it in the source
  for:
  - justification
  - what
- id: compare
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 145
  - 147
  has: if (signatory != gatekeeper) revert InvalidTicket();
  says: the recovered signer must be the gatekeeper
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ticket
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  line: 139
  has: keccak256(abi.encode(TICKET_TYPEHASH, msg.sender))
  says: the ticket names the caller
  for:
  - evidence-1
- id: mint
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 196
  - 206
  has: validateTicket(_ticket)
  says: the allowlist mint needs a ticket
  for:
  - what
- id: pay
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 98
  - 101
  has: if (msg.value != _amt * MINT_COST) revert InvalidPayment();
  says: buyers pay the price
  for:
  - whose
- id: sweep
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 253
  - 258
  has: recipient.call{
  says: the proceeds go to the recipient
  for:
  - whose
- id: public
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 212
  - 221
  has: validatePhase(MintPhase.Public)
  says: the public mint needs no ticket
  for:
  - action
- id: owner
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 188
  - 190
  has: _processMint(_to, _amt);
  says: the owner mints directly
  for:
  - action
- id: setphase
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 155
  - 159
  has: mintPhase = _phase;
  says: the owner sets the phase
  for:
  - action
  - justification
  - what
- id: setavail
  source: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  file: src/BBOTS.sol
  lines:
  - 165
  - 173
  has: AVAILABLE_SUPPLY = _amt;
  says: the owner releases more supply
  for:
  - what
- id: name
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  fn: name()(string)
  is: B-BOTS
  says: the collection is B-BOTS
  for:
  - what
- id: phase
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  fn: mintPhase()(uint8)
  is: 0
  says: the phase is Locked
  for:
  - evidence-2
  - justification
  - what
- id: next
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  fn: nextId()(uint256)
  is: 3333
  says: 3,333 are minted
  for:
  - what
- id: avail
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  fn: AVAILABLE_SUPPLY()(uint256)
  is: 3333
  says: the released supply is used up
  for:
  - notes
- id: cap
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  fn: MAX_SUPPLY()(uint256)
  is: 10101
  says: the cap is 10,101
  for:
  - what
- id: c1
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  data: '0x31c07bbf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9c19c960c849c8c1191591c44077aeea01f2fefd'
  is: 0x
  says: the owner's call that opens the next phase succeeds
  for:
  - what
- id: c2
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  data: '0x1723934d0000000000000000000000000000000000000000000000000000000000002775'
  from: '0x9c19c960c849c8c1191591c44077aeea01f2fefd'
  is: 0x
  says: the owner's call that releases the rest succeeds
  for:
  - what
- id: key
  call: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  fn: gatekeeper()(address)
  is: '0xf3bf905d380783fa4acf3ce0ecd62acc21d3ec18'
  says: the gatekeeper at the block
  for:
  - notes
- id: keycode
  code: '0xf3bf905d380783fa4acf3ce0ecd62acc21d3ec18'
  is: empty
  says: the gatekeeper has no code
  for:
  - notes
- id: used
  tx: '0x8abc9c9adc23e7a5568fab39b7cc789949a4922bbb77f8e75b076f8350820857'
  to: '0xe080a15f40e3da761e5efebd3b39e91627016c1a'
  ok: true
  says: an allowlist mint of September 2022 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e080a15f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''a gatekeeper ticket that nothing can replace or make vouch'' is false as written.
    The gatekeeper''s own account can vouch under the amended text, and the owner can bypass tickets with the public
    phase or mintTo. It should say that the key cannot be replaced and that the buyers who submit its tickets cannot
    make its account vouch.; what-2 (and the justification): ''Minting is locked'' is too wide. Only buyer mints
    are locked; the owner''s mintTo succeeds at the block. It should say ''Bu (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on wording (what is locked, who can vouch); corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on wording (what is locked, who can vouch); corrected"
  claims: "e77a7bb88394732e04e939143f072ec8505f54d68b57f3422f33696963553efb"
related: []
---

## What happens

B-BOTS mints for allowlisted buyers who submit a ticket signed by one key, the gatekeeper. Buyer mints are locked with 3,333 of 10,101 minted; the owner can release more and reopen the allowlist phase. If the key has real code then, those mints fail: buyers cannot make it vouch.

## Evidence

- [validateTicket](https://etherscan.io/address/0xe080a15f40e3da761e5efebd3b39e91627016c1a#code) reverts unless the ticket for the caller recovers to the gatekeeper.
- [An allowlist mint](https://etherscan.io/tx/0x8abc9c9adc23e7a5568fab39b7cc789949a4922bbb77f8e75b076f8350820857) went through in September 2022; the [phase](https://etherscan.io/address/0xe080a15f40e3da761e5efebd3b39e91627016c1a#readContract) is now locked.

## Reviewer notes

### Mechanism

mint with a ticket (BBOTS.sol lines 196-206) runs only in the Allow phase. validateTicket (129-149) recovers the signer of a ticket over the caller with ecrecover and requires gatekeeper (147), written in the constructor (80) and by no function. A failed recovery gives the zero address, which is not the gatekeeper, so the call reverts. The buyer is the caller, so the gatekeeper cannot send the mint for it and the buyer cannot make the gatekeeper vouch: third-party.

State: dormant. The phase is Locked, and AVAILABLE_SUPPLY is used up at 3,333. The owner, an account without code, can raise it to the fixed cap of 10,101 (165-173) and set the phase (155-159); both calls succeed from it at the block. The public phase (212-221) needs no ticket at the same price, and the owner can mint directly (188-190).

The votes module also has delegateBySig, a holder's own signature with a direct delegate call beside it; that is another issue and not part of this card.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: gatekeeper has one write, in the constructor; not a proxy.
- Ruled out: closed for good: the phase and the released supply are the owner's to change and 6,768 tokens are left.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: sweep sends the balance to the recipient without a signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
