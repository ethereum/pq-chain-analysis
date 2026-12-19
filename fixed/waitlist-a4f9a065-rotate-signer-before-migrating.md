---
id: waitlist-a4f9a065-rotate-signer-before-migrating
format: 2
title: Waitlist reservations need a signature from a stored signer account
status: confirmed
severity: INFORMATIONAL
justification: A signature-gated reservation needs a signature recovered to the stored signer; the owner can replace
  that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4f9a065f08516d3b173f1c63850ac334ce1ca2f'
  name: Waitlist
  code: verified
  code_url: https://etherscan.io/address/0x57830d63133218a3a89022e78c1516f8e5dd65a4#code
  proxy_of: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xac70cf296e6c75ed0261d0102d1beb3a83b7a89d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xa4f9a065f08516d3b173f1c63850ac334ce1ca2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000057830d63133218a3a89022e78c1516f8e5dd65a4'
  says: the proxy runs the implementation whose source is cited
  for:
  - notes
- id: name
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 42
  has: contract Waitlist is
  says: the contract is named Waitlist
  for:
  - what
- id: reserve
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 125
  has: _mintChecker(_quantity, _maxQuantity, _batch, _signature);
  says: reserve runs the mint checker with the signature
  for:
  - what
- id: reqsig
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 399
  has: if (batches[_batch].requiresSignature) {
  says: the signature check applies to a batch that requires a signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  lines:
  - 404
  - 406
  has: recover(
  says: the signer is recovered from the signature
  for:
  - evidence-1
  - what
- id: sigcheck
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 407
  has: require(_signer == signer, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
- id: setsigner
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 333
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner sets signer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stateguard
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 351
  has: require(state == State.WAITLIST_STARTED, "Not started yet");
  says: the mint checker requires the waitlist-started state
  for:
  - what
- id: signer
  call: '0xa4f9a065f08516d3b173f1c63850ac334ce1ca2f'
  fn: signer()(address)
  is: '0xD60b6A740aB7966e51423269C5ba8B84A0EfE7A1'
  says: the stored signer read through the proxy
  for:
  - what
- id: signer-code
  code: '0xd60b6a740ab7966e51423269c5ba8b84a0efe7a1'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xd60b6a740ab7966e51423269c5ba8b84a0efe7a1'
  is: 31
  says: the signer account has sent 31 transactions
  for:
  - what
- id: owner
  call: '0xa4f9a065f08516d3b173f1c63850ac334ce1ca2f'
  fn: owner()(address)
  is: '0x1e689c2EBCdB2C8BDE1d1b36E53bF9A8291Bd086'
  says: the owner read through the proxy
  for:
  - action
  - justification
- id: owner-code
  code: '0x1e689c2ebcdb2c8bde1d1b36e53bf9a8291bd086'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x1e689c2ebcdb2c8bde1d1b36e53bf9a8291bd086'
  is: 2957
  says: the owner has sent 2957 transactions
  for:
  - action
  - justification
- id: state
  call: '0xa4f9a065f08516d3b173f1c63850ac334ce1ca2f'
  fn: state()(uint8)
  is: 4
  says: state reads 4
  for:
  - what
- id: reserve-revert
  call: '0xa4f9a065f08516d3b173f1c63850ac334ce1ca2f'
  fn: reserve(uint8,uint8,uint8,address,bytes)
  args:
  - 1
  - 1
  - 0
  - '0x000000000000000000000000000000000000dEaD'
  - 0x
  reverts_with: Not started yet
  says: reserve reverts with the contract's own message
  for:
  - what
- id: enum
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  lines:
  - 54
  - 60
  has: REFUND_ENDED
  says: the source names state 4 REFUND_ENDED
  for:
  - what
- id: setstate
  source: '0x57830d63133218a3a89022e78c1516f8e5dd65a4'
  file: contracts/Waitlist.sol
  line: 422
  has: function setState(State _state) external onlyOwner {
  says: setState carries the onlyOwner guard
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xa4f9a065, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: state 4 is REFUND_ENDED, a terminal refund state, but the card words it as ''Not started
    yet'', implying not started; say the waitlist is in its refund-ended state and the revert is the generic not-live
    message; the owner (live EOA) can call setState and restart the contract (line 422); state the dormancy and
    that the owner could reopen it, no source check shows setState''s reach (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card for the waitlist proxy: the signer read through the proxy has no code
    and the owner-only setSigner replaces it; the refuter objected only to wording of the state (state reads 4,
    named REFUND_ENDED in the source), which the author reworded as read values.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: _mintChecker (Waitlist.sol:399-407) recovers the signer and requires it to equal signer, setSigner is onlyOwner (:333), and state reads 4 with reserve reverting \"Not started yet\"."
  claims: "466b048d55eea91042e9861bb024eea06730e4368c84a8dc7d9e89aa50e3ebef"
related: []
---

## What happens

In a Waitlist, reserve on a signature-gated batch needs a signature recovering to the stored signer. The signer account holds no code and has nonce 31; setSigner is guarded by onlyOwner. State reads 4 (REFUND_ENDED); reserve reverts with "Not started yet"; setState has onlyOwner.

## Evidence

- [_mintChecker](https://etherscan.io/address/0x57830d63133218a3a89022e78c1516f8e5dd65a4#code) recovers the signer of a signature-gated batch and requires it to equal signer.
- [setSigner](https://etherscan.io/address/0x57830d63133218a3a89022e78c1516f8e5dd65a4#code) sets signer and carries the onlyOwner guard.

## Reviewer notes

### Mechanism

reserve calls _mintChecker (reserve); for a batch with requiresSignature it recovers the signer (recover) and requires it to equal signer (sigcheck). setSigner is onlyOwner (setsigner); the owner reads as a plain account (owner, owner-code, owner-nonce). setState is guarded by onlyOwner (setstate). The signer is read through the proxy (signer, signer-code, signer-nonce); the proxy's implementation slot reads the source's address (impl).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: state reads 4 (state), which the source names REFUND_ENDED (enum); reserve reverts with the contract's own message (reserve-revert); the guard line is stateguard; setState is guarded by onlyOwner (setstate) and the owner's code and nonce read as values (owner-code, owner-nonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
