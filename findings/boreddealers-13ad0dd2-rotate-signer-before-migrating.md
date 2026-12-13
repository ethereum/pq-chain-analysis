---
id: boreddealers-13ad0dd2-rotate-signer-before-migrating
format: 2
title: Presale signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A presale signer with real code stops counting; the owner can replace the key, and the path is dormant.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  name: BoredDealers
  code: verified
  code_url: https://etherscan.io/address/0x13ad0dd25517a67de689a513e6c5df12115d9b04#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2233d53fb3ab1e5afb3aefd0ecd09f1a74cf5b22'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code, if the presale will run again.
evidence_level: source
checks:
- id: decl
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/BoredDealers/BoredDealers.sol
  line: 19
  has: contract BoredDealers is BD721Batch, PaymentSplitterMod, Signed {
  says: the contract is declared as BoredDealers
  for:
  - name
- id: recover
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/Blimpie/Signed.sol
  line: 32
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: compare
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/Blimpie/Signed.sol
  line: 36
  has: return extracted == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - justification
  - what
- id: verify
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/Blimpie/Signed.sol
  line: 41
  has: require( isAuthorizedSigner( extracted ), "Signature verification failed" );
  says: a signature from any other address makes the mint revert
  for:
  - what
- id: setter
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/Blimpie/Signed.sol
  line: 22
  has: function setSigner( address signer ) external onlyOwner{
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  fn: owner()(address)
  is: '0x2233d53fb3ab1e5afb3aefd0ecd09f1a74cf5b22'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mainsale-use
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/BoredDealers/BoredDealers.sol
  line: 73
  has: if( isMainsaleActive ){
  says: while the public sale is open the mint asks for no signature
  for:
  - evidence-1
- id: presale-use
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/BoredDealers/BoredDealers.sol
  line: 77
  has: verifySignature( quantity.toString(), signature );
  says: the presale branch of mint asks for the signature
  for:
  - evidence-1
  - what
- id: inactive-revert
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/BoredDealers/BoredDealers.sol
  line: 80
  has: revert( "Sale is not active" );
  says: with neither sale open, mint reverts
  for:
  - evidence-1
  - what
- id: presale-off
  call: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is closed at the block
  for:
  - justification
  - what
- id: mainsale-off
  call: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  fn: isMainsaleActive()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - justification
  - what
- id: set-active
  source: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  file: contracts/BoredDealers/BoredDealers.sol
  line: 133
  has: function setActive(bool isPresaleActive_, bool isMainsaleActive_) external onlyDelegates{
  says: a delegate can open or close the sales
  for:
  - what
- id: delegate-owner
  call: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  fn: isDelegate(address)(bool)
  args:
  - '0x2233d53fb3ab1e5afb3aefd0ecd09f1a74cf5b22'
  from: '0x2233d53fb3ab1e5afb3aefd0ecd09f1a74cf5b22'
  is: true
  says: the owner is a delegate
  for:
  - what
- id: total-supply
  call: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  fn: totalSupply()(uint256)
  is: 1270
  says: 1,270 tokens exist
  for:
  - notes
- id: max-supply
  call: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  fn: MAX_SUPPLY()(uint256)
  is: 10000
  says: the supply cap is 10,000, not reached
  for:
  - notes
- id: signer-slot
  storage: '0x13ad0dd25517a67de689a513e6c5df12115d9b04'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000e'
  is: '0x00000000000000000000000093f369301dcdb26f45fc303f0112f2e79f3aac32'
  says: the slot holding the stored signer reads this address
  for:
  - action
- id: signer-code
  code: '0x93f369301dcdb26f45fc303f0112f2e79f3aac32'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x93f369301dcdb26f45fc303f0112f2e79f3aac32'
  is: 0
  says: the signer account had sent no transaction at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13ad0dd2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Presale branch (BoredDealers.sol:77) only compares ECDSA-recovered address to stored _signer (Signed.sol:36); both sales read closed; owner can setSigner (Signed.sol:22)."
  claims: "794909e4aba8d6c4e1fecaea132910adf839c8dca05d2672f72431f1879234ed"
related: []
---

## What happens

Presale mints need an ECDSA signature from one stored signer key, with no ERC-1271 path. Both sales are closed, so the path is dormant; the owner, a delegate, can reopen it. A signer whose account takes real code would stop counting; the owner can replace the key.

## Evidence

- [mint](https://etherscan.io/address/0x13ad0dd25517a67de689a513e6c5df12115d9b04#code) checks the signature only while the presale flag is set and no public sale is open.
- [setSigner](https://etherscan.io/address/0x13ad0dd25517a67de689a513e6c5df12115d9b04#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

presale-use and mainsale-use show the branch that asks for a signature; recover, compare and verify show the recovered address is only compared with the stored key, with no ERC-1271 call; signer-slot, signer-code and signer-nonce show the key now and that it is an account without code that sent nothing at the block; setter, owner, set-active and delegate-owner show who can change the key and reopen the sale; total-supply and max-supply show the supply cap is not reached.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with code: recover, compare and verify have none.
- Ruled out: A public sale open: mainsale-off shows it is closed; mainsale-use shows that while it is open no signature is asked.
- Ruled out: The signer moved to real code at the block: signer-code shows it has none.

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
