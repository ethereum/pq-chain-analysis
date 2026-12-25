---
id: orchidlocked-bf9155f9-signature-rechecked
format: 2
title: Orchid providers' winning tickets fail if a receipt signer takes real code
status: confirmed
severity: HIGH
justification: A signer's move voids receipts that held tickets name; each pot's funder can bind another verifier
  instead.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  name: OrchidLocked
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0xbf9155f9f3369b468b54d1aa16486794a3c7b64a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Bind the funded pots to a verifier that does not need these keys before any of the three signer accounts
  takes real code.
evidence_level: source
checks:
- id: team
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  line: 1
  has: Orchid - WebRTC P2P VPN Market
  says: the verified source is Orchid's
  for:
  - project
  - what
- id: find
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  lines:
  - 32
  - 37
  has: if (signer == address(0xd17F70a6FB88cDb13C7955ED28b2E351fEdcd45F)) return 0;
  says: find accepts only three constant addresses and reverts for any other
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  line: 61
  has: uint signer = find(ecrecover(message, v, r, s));
  says: each signature is recovered with ecrecover and matched by find
  for:
  - evidence-1
  - justification
  - what
- id: order
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  lines:
  - 62
  - 63
  has: require(signer >= needed);
  says: the two signers must be different keys, in increasing order
  for:
  - notes
- id: list
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  lines:
  - 67
  - 70
  has: function list(bytes calldata shared, address target, bytes calldata receipt) external {
  says: 'list has no caller check: any submitter stores a receipt book accepts'
  for:
  - notes
- id: whole
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  lines:
  - 27
  - 77
  has: contract OrchidLocked is OrchidSeller, OrchidVerifier {
  says: 'the contract defines only find, book, list and ring: no key setter'
  for:
  - notes
- id: s0
  code: '0xd17f70a6fb88cdb13c7955ed28b2e351fedcd45f'
  is: empty
  says: the first signer has no code at the block
  for:
  - notes
- id: s1
  code: '0xc51a0d63b65a94fbac3d3573fbd43788a6a609d1'
  is: empty
  says: the second signer has no code at the block
  for:
  - notes
- id: s2
  code: '0x56c54399198df43144049f295bf638ecc92d02fa'
  is: empty
  says: the third signer has no code at the block
  for:
  - notes
- id: n0
  nonce: '0xd17f70a6fb88cdb13c7955ed28b2e351fedcd45f'
  is: 4
  says: the first signer has sent 4 transactions
  for:
  - notes
- id: find-revert
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  line: 37
  has: require(false);
  says: any other recovered address, the empty one included, reverts
  for:
  - evidence-1
  - what
- id: two
  source: '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  file: verifier.sol
  line: 44
  has: require(receipt.length == 65 * required_);
  says: exactly two signatures are given
  for:
  - evidence-1
  - justification
  - what
- id: lottery-book
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines:
  - 208
  - 215
  has: verify.book(shared, recipient, receipt);
  says: take calls the pot's verifier on the receipt after the transfer, in the same call
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: ticket-receipt
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines:
  - 235
  - 237
  has: commit, issued, nonce, address(this), ticket, amount, ratio, start, range, funder, recipient, receipt));
  says: the signed ticket commits to the receipt
  for:
  - evidence-2
  - justification
  - what
- id: grab-take
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines:
  - 258
  - 265
  has: take(funder, signer, recipient, amount, receipt);
  says: grab pays a ticket through take
  for:
  - evidence-2
  - what
  - whose
- id: bind
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines:
  - 161
  - 174
  has: require(pot.escrow_ == 0);
  says: a funder binds any verifier to its pot, only while escrow is zero
  for:
  - action
  - justification
- id: payout
  tx: '0x94d903a34af02faebb285116a9d8d6efc627b92966b94e823177bc1f87cc5c40'
  to: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  ok: true
  says: a payout sent to the lottery succeeded
  for:
  - evidence-3
- id: pot
  call: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  fn: look(address,address)(uint128,uint128,uint256,address,bytes32,bytes)
  args:
  - '0x6dd46c5f9f19ab8790f6249322f58028a3185087'
  - '0x6ca1331898aac74bcac43f523654db2e33b00348'
  is:
  - '126696347031963451392'
  - '84464231354642300928'
  - '0'
  - '0xbf9155f9f3369b468b54d1aa16486794a3c7b64a'
  - '0x533d7506c4ac4a2dae8075def4236930b76016fe9bd748dca8c653883ee9ac8d'
  - 0x
  says: one pot is bound to this verifier and holds 126.7 OXT plus 84.5 OXT of escrow
  for:
  - action
  - evidence-3
- id: pots
  call: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  fn: size(address)(uint256)
  args:
  - '0x6dd46c5f9f19ab8790f6249322f58028a3185087'
  is: '2943'
  says: one funder holds 2,943 pots
  for:
  - notes
- id: funder
  nonce: '0x6dd46c5f9f19ab8790f6249322f58028a3185087'
  min: 12187
  says: that funder is a live account
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf9155f9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern and severity: a lottery payee''s receipt is checked again by book at payout, so this
    is PQ-15 rated by the voided-signature rubric (CRITICAL: no update path, a relying payee loses), not a PQ-17
    notice; whether any pot binds this verifier was not established; justification: ''works until two of its three
    keys take real code'' is false for issued receipts: one key taking code voids every receipt it signed, and a
    signed ticket commits to its receipt (the card was edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: Orchid''s receipt verifier: 2 of 3 fixed keys sign a receipt that the lottery checks again at payout,
    after a provider accepted tickets naming it. The refuter is right that this is PQ-15, not a PQ-17 notice; I
    rewrote the card. Both open questions are answered on chain: two funders bound pots to it (one bound 2,882 and
    has 2,943 pots; one read at the block holds 211 OXT) and payouts called it. Rated LOW, not CRITICAL as the refuter
    proposed: the lottery trusts the verifier through a setting, and a pot''s funder can bind another one once its
    escrow is out (AGENTS.md: a simple update includes a setting of the contracts that trust it).'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Orchid's receipt verifier: 2 of 3 fixed keys sign a receipt that the lottery checks again at payout, after a provider accepted tickets naming it. The r"
  claims: "fe460752b38e2721297d173c08f2b4bc5137b14d94a09cd10583ad3ee8f6b91d"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "90943fe63f5e19f1bda4e7c0c95a51655696cc4f69bc40881ecdbfbf468a3465"
related: []
---

## What happens

Orchid's lottery pays a provider's winning ticket only if this verifier accepts the receipt that the ticket names, signed by two of three fixed keys. If one of those two accounts takes real code before the payout, the receipt fails and the provider holding the ticket is not paid.

## Evidence

- [book](https://repo.sourcify.dev/contracts/full_match/1/0xbf9155f9f3369b468b54d1aa16486794a3c7b64a/) recovers two signatures with ecrecover and reverts unless both match addresses fixed in its code.
- [The lottery](https://etherscan.io/address/0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1#code) calls book at payout, and the signed ticket fixes the receipt, so the provider cannot use another.
- [This payout](https://etherscan.io/tx/0x94d903a34af02faebb285116a9d8d6efc627b92966b94e823177bc1f87cc5c40) went through the lottery; one funder's pot bound to this verifier still holds 211 OXT.

## Reviewer notes

### Mechanism

book (verifier.sol, lines 40-65) recovers two 65-byte signatures over the target and the shared bytes and maps each address through find (lines 32-38), three constants; any other address, the empty one included, reverts. Orchid's lottery at 0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1 lets a pot's funder bind a verifier (lines 161-174). grab (lines 220-265) pays a ticket signed by the pot's signer; the ticket hash includes the receipt (lines 235-237). It ends in take (lines 184-216), which moves the tokens and then calls book on the pot's verifier with the recipient and the receipt, so a revert undoes the payment. A provider that accepted tickets against a receipt therefore depends on both receipt signers at payout; it cannot swap in a receipt from the other keys, and the signers cannot revoke a receipt without migrating. Under the amended EIP-8151 only the signer's own code can vouch, and the provider who sends grab cannot make it. The verifier has no key setter, owner or proxy. The remedy is in the lottery: a pot's funder can bind another verifier or none, once the pot's escrow is zero (a day after warn); one funder, 0x6dd46c5f9f19ab8790f6249322f58028a3185087, holds 2,943 pots at the block. That setting in the contract that trusts the verifier is a simple update, but the provider loses its payout without it, so HIGH under R4.

Rated HIGH (R4, the owner, 2026-12-25): the provider loses its payout without the update.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: book has none (lines 40-65).
- Ruled out: a key setter, owner or upgrade path: the contract defines only book, list and ring (lines 27-77) and is not a proxy.
- Ruled out: keys already with code: the three signer addresses hold no code at the block.
- Ruled out: a break with nobody migrating: ecrecover is called with all gas, no fixed amount.
- Ruled out: a signer that can already take the receipt back: neither contract gives the receipt signers a revocation; only the pot's funder can withdraw a pot.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the provider loses its payout without the update.

