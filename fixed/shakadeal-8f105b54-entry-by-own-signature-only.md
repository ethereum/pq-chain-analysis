---
id: shakadeal-8f105b54-entry-by-own-signature-only
format: 2
title: ShakaDeal cannot pay a verified deal to a recipient with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the recipient moves to real code; the buyer sends pay and loses the deal, so it calls the wallet first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  name: ShakaDeal
  code: verified
  code_url: https://etherscan.io/address/0x8f105b54494095373ed2573dbafa7e546e2ebf99#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell recipients of verified deals to be paid before moving to real code; use unverified deals for recipients
  with real code.
evidence_level: source
checks:
- id: sig-loop
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  line: 263
  has: _verifyRecipientSignature(dealId, deal.recipients[i], deal.amounts[i], signatures[i]);
  says: pay checks one signature per stored recipient of a verified deal
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  lines:
  - 407
  - 409
  has: address signer  = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover and must equal the stored recipient, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: mode
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  line: 236
  has: deal.verificationRequired  = verificationRequired;
  says: the creator chooses at createDeal whether the deal needs signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unverified
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  line: 267
  has: 'require(signatures.length == 0, "ShakaDeal: signatures not allowed");'
  says: a deal without verification pays with no signature
  for:
  - action
  - evidence-2
- id: cancel
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  lines:
  - 308
  - 317
  has: 'require(msg.sender == deal.creator, "ShakaDeal: not creator");'
  says: the creator can cancel an unpaid deal
  for:
  - evidence-2
  - what
- id: funds
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  lines:
  - 274
  - 296
  has: 'require(msg.value == grandTotal, "ShakaDeal: incorrect ETH amount");'
  says: the buyer sends the ETH in pay and it goes to the recipients
  for:
  - justification
  - what
  - whose
- id: payout
  source: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  file: src/ShakaDeal.sol
  line: 423
  has: '(bool ok, ) = to.call{value: amount}("");'
  says: payouts forward all gas
  for:
  - notes
- id: good
  call: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  fn: pay(bytes32,bytes[])()
  args:
  - '0xd1c33f3dfaa6227775ba2609e0e86a1142f635f11b3728e4b34f14f4e2280dd0'
  - - '0x589601110a88d9f324be45056cd9c6d27039372a1533888872b2f09b85c7e1150078251739de351fcdecb9df5e01de5d20b473ddcd76e1a0a832bffdd9a3843a1b'
  override:
    '0x8f105b54494095373ed2573dbafa7e546e2ebf99':
      stateDiff:
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68db': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x8f3fff1864eba7f8c94545fede496726409ff2f2452e1beb5ed3b8bc9b5c10e9': '0x00000000000000000000000014b88f0d64cdabc9a6c85e2c7a0e667335ab3aee'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dd': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68e0': '0x0000000000000000000000000000000000000000000000000000000000010000'
  is: []
  says: with a planted verified deal, the recipient's own signature pays
  for:
  - what
- id: bad
  call: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  fn: pay(bytes32,bytes[])()
  args:
  - '0xd1c33f3dfaa6227775ba2609e0e86a1142f635f11b3728e4b34f14f4e2280dd0'
  - - '0x5efa85b4dfcfed51493d0177dcae1327d925439ad3e4b2ead086cabfcb58d21e54898750638bc1190b53e4e1d105e367a0de9df5b9ffcad39377247e360e5df91b'
  override:
    '0x8f105b54494095373ed2573dbafa7e546e2ebf99':
      stateDiff:
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68db': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x8f3fff1864eba7f8c94545fede496726409ff2f2452e1beb5ed3b8bc9b5c10e9': '0x00000000000000000000000014b88f0d64cdabc9a6c85e2c7a0e667335ab3aee'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dd': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68e0': '0x0000000000000000000000000000000000000000000000000000000000010000'
  reverts_with: 'ShakaDeal: signer not recipient'
  says: another key's signature is refused and the payment reverts
  for:
  - justification
  - what
- id: bad-stub
  call: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  fn: pay(bytes32,bytes[])()
  args:
  - '0xd1c33f3dfaa6227775ba2609e0e86a1142f635f11b3728e4b34f14f4e2280dd0'
  - - '0x5efa85b4dfcfed51493d0177dcae1327d925439ad3e4b2ead086cabfcb58d21e54898750638bc1190b53e4e1d105e367a0de9df5b9ffcad39377247e360e5df91b'
  override:
    '0x8f105b54494095373ed2573dbafa7e546e2ebf99':
      stateDiff:
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68db': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x8f3fff1864eba7f8c94545fede496726409ff2f2452e1beb5ed3b8bc9b5c10e9': '0x00000000000000000000000014b88f0d64cdabc9a6c85e2c7a0e667335ab3aee'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dd': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68e0': '0x0000000000000000000000000000000000000000000000000000000000010000'
    '0x14b88f0d64cdabc9a6c85e2c7a0e667335ab3aee':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ShakaDeal: signer not recipient'
  says: the refusal stands when the recipient holds code answering the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: unverified-call
  call: '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  fn: pay(bytes32,bytes[])()
  args:
  - '0xd1c33f3dfaa6227775ba2609e0e86a1142f635f11b3728e4b34f14f4e2280dd0'
  - []
  override:
    '0x8f105b54494095373ed2573dbafa7e546e2ebf99':
      stateDiff:
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68db': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x8f3fff1864eba7f8c94545fede496726409ff2f2452e1beb5ed3b8bc9b5c10e9': '0x00000000000000000000000014b88f0d64cdabc9a6c85e2c7a0e667335ab3aee'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68dd': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0x5b150eb209d6470d22a359524a900e809986bbcdf00022692155254b4bae68e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: []
  says: the same deal without verification pays with no signature
  for:
  - action
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f105b54494095373ed2573dbafa7e546e2ebf99'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f105b54, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the recovered address is compared with deal.recipients[i] from storage (line 263), set
    by the creator at createDeal (line 231), and approving a payout is not joining or registering; by patterns.md
    step 3 this is PQ-17 (stored key replaced by cancel and a new deal), not PQ-21 (the card was edited after this
    answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ShakaDeal (verified, immutable): pay forwards a buyer''s ETH to a deal''s recipients and, for a verified
    deal, requires each stored recipient''s ECDSA approval to recover to it, with no ERC-1271 path; the creator
    can cancel and make an unverified deal instead; nothing is held. PQ-21, INFORMATIONAL, impact liveness, whose
    users. Kept as not covered, with unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194, details on
    #209): the buyer sends pay (check funds); a recipient could send it only by funding the whole deal itself, which
    is not the same act. Corrections by the reader: the author left unfixed out; the refuter disagreed on pattern
    (PQ-17 instead of PQ-21, both covered by a vouch). I kept PQ-21: the recipients are not a trusted signer set
    the contract keeps across deals, and each approval is the recipient''s opt-in to its own deal; I applied the
    ruling and rewrote the second sentence of What happens to name the sender.'
- who: "reader-185"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: pay checks one ecrecover signature per stored recipient of a verified deal and requires it to equal that recipient with no other branch, simulations show the recipient's own signature pays and an ERC-1271 stub does not, and the creator can cancel and choose unverified deals. The buyer sends pay with its ETH, so a recipient's wallet code does not run first, and unfixed: no-vouch holds (the lead's ruling of 2026-12-21 on #4194)."
  claims: "518dc35a200c8ab0d2ab21c5d4ee568609f713a6f0e94e2601382ca60606a921"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends pay and loses the deal if a recipient's signature fails, so it can call the recipient's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the buyer sends pay with the exact ETH and loses the deal if a signature fails, so it can call the recipient's wallet first; checks ok on node"
  claims: "282c387557d2da5c3a136b6dba664cf1340b2809eb98539c151bd023e649e494"
related: []
---

## What happens

ShakaDeal sends a buyer's ETH to a deal's recipients; a verified deal pays only if each recipient's ECDSA signature recovers to it. The buyer sends pay and loses the deal if a signature fails, so it can call the recipient's wallet first. An unverified deal needs no signature.

## Evidence

- [pay](https://etherscan.io/address/0x8f105b54494095373ed2573dbafa7e546e2ebf99#code) requires each signature of a verified deal to recover to its stored recipient and has no ERC-1271 path.
- [createDeal](https://etherscan.io/address/0x8f105b54494095373ed2573dbafa7e546e2ebf99#code) lets the creator choose a deal without verification, which pays with no signature; cancel retires an unpaid deal.

## Reviewer notes

### Mechanism

createDeal stores recipients, amounts and a verificationRequired flag chosen by the creator. pay(dealId, signatures), callable by anyone with the exact ETH, loops over the stored recipients for a verified deal and calls _verifyRecipientSignature, which rebuilds the EIP-712 RecipientApproval digest from storage, runs ecrecover and requires signer == recipient; any mismatch reverts the whole call before ETH moves. Then it pays the referrer, the fee wallet and each recipient with a full-gas call. The buyer sends pay with the exact ETH (check funds) and loses the deal if a signature fails; under the owner's sender ruling it can call each recipient's wallet first, whose code vouches: covered by the amended EIP-8151. A deal without verification requires an empty signatures array and pays directly. cancel lets the creator retire an unpaid deal. Simulated at the block with a planted deal (state override, amount 0 so no ETH is needed): the recipient's own signature pays, another key's signature reverts 'signer not recipient', the same refusal stands when the recipient holds code answering the ERC-1271 magic value, and an unverified deal pays with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a recipient with code: a wrong signature stays refused with such code at the recipient (bad-stub).
- Ruled out: a signature others relied on and that is checked later: the buyer acts only in pay, which checks the signatures in the same call and reverts in full on a mismatch, so a recipient that migrates after signing costs the buyer nothing; the creator can cancel (cancel).
- Ruled out: a failure with nobody migrating: the recovery is a plain ecrecover with no gas amount and payouts forward all gas (recover, payout).
- Covered by the amended text: the buyer sends pay and loses the deal if a recipient's signature fails (check funds), so it can call the recipient's wallet first.
- Ruled out: holdings: the contract holds 0 ETH at the block (bal) and keeps nothing between calls; token balances and use before the block were not read (no logs).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the buyer sends pay and loses the deal; covered by the amended text, moves to fixed/.
