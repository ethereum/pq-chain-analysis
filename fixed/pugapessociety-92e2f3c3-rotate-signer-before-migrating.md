---
id: pugapessociety-92e2f3c3-rotate-signer-before-migrating
format: 2
title: Airdrop claims signed by the owner key stop if the owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims keep working until the owner account takes real code; ownership can be handed to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  name: PugApesSociety
  code: verified
  code_url: https://etherscan.io/address/0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22dbcf83d13a84c53893903189ee33d1115c0259'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Hand ownership to a new plain key with transferOwnership before the current owner account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  file: PugApesSociety.sol
  lines:
  - 140
  - 145
  has: == owner();
  says: the signature is recovered with ECDSA and compared to the owner
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  file: PugApesSociety.sol
  line: 185
  has: require(canFreeMint(to, _signature)
  says: a claim requires the owner-signed check
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  file: Ownable.sol
  line: 63
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand the role to a new account
  for:
  - action
  - evidence-2
  - justification
- id: ownermint
  source: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  file: PugApesSociety.sol
  lines:
  - 176
  - 180
  has: function ownerMintFromReserve(uint8 amount) external onlyOwner {
  says: the owner can mint from the reserve without a signature
  for:
  - notes
- id: owner
  call: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  fn: owner()(address)
  is: '0x22dbCF83D13a84C53893903189Ee33d1115C0259'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0x22dbcf83d13a84c53893903189ee33d1115c0259'
  is: empty
  says: the owner account has no code
  for:
  - justification
  - what
- id: ononce
  nonce: '0x22dbcf83d13a84c53893903189ee33d1115c0259'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: reserve
  call: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  fn: reserveAmount()(uint16)
  is: '2368'
  says: the reserve is above zero, so claims are open
  for:
  - what
- id: pub
  call: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  fn: mintingEnabled()(bool)
  is: 'true'
  says: public minting is on
  for:
  - notes
- id: pre
  call: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  fn: preMintingEnabled()(bool)
  is: 'false'
  says: pre-minting is off
  for:
  - notes
- id: dwith
  call: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  fn: canFreeMint(address,bytes)(bool)
  args:
  - '0x4F2EF64cB327ac7A0eFD13E6fe66aF6E3210d145'
  - '0x5f14a189f386e62ddafb26f84da0c24f28fabd9df0e024327072dfc9917dd66e58317b9dff90dc8a39a9f65ff2ed992878e97dee5cb7081f76a616ce21eb83ee1c'
  override:
    '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000004f2ef64cb327ac7a0efd13e6fe66af6e3210d145'
  is: 'true'
  says: with the owner slot set to the signing key, its signature passes
  for:
  - notes
- id: dwithout
  call: '0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18'
  fn: canFreeMint(address,bytes)(bool)
  args:
  - '0x4F2EF64cB327ac7A0eFD13E6fe66aF6E3210d145'
  - '0x5f14a189f386e62ddafb26f84da0c24f28fabd9df0e024327072dfc9917dd66e58317b9dff90dc8a39a9f65ff2ed992878e97dee5cb7081f76a616ce21eb83ee1c'
  is: 'false'
  says: on the real state the same signature fails
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x92e2f3c3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: airdrop claims need the owner key''s ECDSA signature and the owner can transfer
    ownership first; the claim path is open; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (PugApesSociety.sol:182-189) guards only reserveAmount>0 (2368 read); _validiateSig:140-145 ECDSA==owner(); owner is plain EOA; transferOwnership exists; no 1271 path"
  claims: "b076a2035c0983617c703c533f9e802174f0246b6cf64cee668af3c6cb391fc8"
related: []
---

## What happens

Airdrop claims are open: the reserve is above zero and a claim is accepted when the owner's ECDSA signature covers the claimant. The owner is a plain account that has sent transactions. If it takes real code, its signatures stop counting; an EIP-7702 delegation would still recover.

## Evidence

- [claim](https://etherscan.io/address/0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18#code) requires canFreeMint, which recovers the signer with ECDSA and compares it to the owner.
- [transferOwnership](https://etherscan.io/address/0x92e2f3c3becc5dcb6745caf2e74df7514dfaed18#code) lets the owner hand the role to another account.

## Reviewer notes

### Mechanism

claim (check claim) requires canFreeMint, which recovers the signer with ECDSA and compares it to owner() (check ecdsa). owner is the account read by check owner. Check dwith passes a signature of a throwaway key with the owner slot set to that key; check dwithout is the same call on the real state. transferOwnership (check transfer) changes the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the signature check in check ecdsa has none.
- Ruled out: The owner minting for itself: ownerMintFromReserve (check ownermint) needs no signature, so it is unaffected.
- Ruled out: The pre-mint whitelist signature in mint: public minting is on (check pub) and pre-minting is off (check pre), so that branch is not reached while that holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
