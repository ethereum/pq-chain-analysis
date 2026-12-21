---
id: chroniclevao-centrifuge-acrdx-consumer-4-bc81091a-rotate-signer-before-migrating
format: 2
title: 'Unused oracle: ECDSA validators whose accounts take real code stop counting'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an ECDSA validator moves to real code; the ward can replace that key, and none
  is set today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  name: ChronicleVAO_Centrifuge_ACRDX_Consumer_4
  code: verified
  code_url: https://etherscan.io/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd#code
  copies: 28
  family: 9aea754c0d270d7a9b7c238e704b2c10
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an ECDSA validator through the ward, or add its key to the Schnorr set, before its account takes
  real code.
evidence_level: source
checks:
- id: pokeecdsa
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  lines:
  - 154
  - 167
  has: err = __verifyECDSASignatures(message, ecdsas);
  says: the ECDSA poke verifies a list of ECDSA signatures
  for:
  - what
- id: ecdsa
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  line: 306
  has: signer = ecrecover(message, ecdsa.v, ecdsa.r, ecdsa.s);
  says: each ECDSA signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  line: 311
  has: if (signer == address(0) || __ecdsaStorage.validators[id] != signer) {
  says: the recovered signer must be the stored validator for its id, else the signature is invalid
  for:
  - evidence-1
  - justification
  - what
- id: pokeschnorr
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  lines:
  - 122
  - 135
  has: err = __verifySchnorrSignature(message, schnorr);
  says: the Schnorr poke verifies one Schnorr signature
  for:
  - what
- id: schnorr
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  line: 269
  has: bool ok = aggPubKey.toAffine().verifySignature(
  says: the Schnorr signature is checked against the aggregate of stored validator public keys
  for:
  - what
- id: schnorrcmp
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/libs/LibSchnorr.sol
  lines:
  - 104
  - 109
  has: return commitment == recovered;
  says: the Schnorr check compares the ecrecover output with the signature's commitment, not with a validator's
    account
  for:
  - what
- id: liftecdsa
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  line: 380
  has: function liftECDSA(address[] calldata validators) external auth {
  says: a ward can add ECDSA validators
  for:
  - action
  - justification
- id: dropecdsa
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  line: 397
  has: function dropECDSA(uint8[] calldata ids) external auth {
  says: a ward can remove ECDSA validators
  for:
  - action
  - justification
- id: liftschnorr
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: dependencies/uscribe-1.3.0/src/UScribe.sol
  line: 334
  has: function liftSchnorr(LibSecp256k1.Point[] calldata pubKeys) external auth {
  says: a ward can add Schnorr validator keys
  for:
  - action
- id: noval
  call: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  fn: validatorsECDSA()(address[])
  is: []
  says: no ECDSA validator is set at the block
  for:
  - justification
  - what
- id: novals
  call: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  fn: validatorsSchnorr()(address[])
  is: []
  says: no Schnorr validator is set at the block
  for:
  - what
- id: bar
  call: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  fn: barECDSA()(uint8)
  is: '255'
  says: the ECDSA quorum is 255
  for:
  - notes
- id: poke
  call: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  fn: latestPoke()(uint48)
  is: '0'
  says: no update has ever been accepted
  for:
  - what
- id: ward
  call: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  fn: authed()(address[])
  is:
  - '0x74258a92611e029b748f79c50024dd851339db15'
  says: one ward can manage the validators
  for:
  - action
  - justification
- id: wardeoa
  nonce: '0x74258a92611e029b748f79c50024dd851339db15'
  min: 1578
  says: the ward is a live account that has sent transactions
  for:
  - action
  - justification
- id: name
  source: '0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd'
  file: script/instances/Consumer.sol
  line: 6
  has: contract ChronicleVAO_Centrifuge_ACRDX_Consumer_4 is
  says: the verified source declares the contract ChronicleVAO_Centrifuge_ACRDX_Consumer_4
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc81091a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the oracle also accepts Schnorr-signed updates, checked through a second ecrecover call;
    the card names only the ECDSA quorum; what-2: a validator whose account takes code stops counting only in the
    ECDSA quorum; on the Schnorr path it keeps counting, so the card should say so (or name moving to the Schnorr
    set as an option); evidence-1/header: ''Code: verified'' contradicts the dossier (facts.verified=false, no source
    for this address); contract.code should be bytecode or decompiled (the card was edited after this answer)'
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xbc81091a is a Chronicle oracle (verified on Blockscout, partial match): a price is accepted
    with a quorum of stored ECDSA validators or one Schnorr signature over stored keys (UScribe.sol 122-167, 269).
    An ECDSA validator whose account takes real code stops counting; Schnorr keys and 7702 delegations still work.
    A live ward replaces validators and can lift Schnorr keys. Dormant at the block: no validators, latestPoke 0.
    PQ-17, INFORMATIONAL (re-rated from LOW). Refuter''s three objections answered: Schnorr path and its scope added;
    code label kept, verified since 2026-11-21. Reopened before filing to state the contract name the newly verified
    source declares.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim settled by node checks and source: ecrecover compared to stored validator (UScribe.sol 306/311), ward can lift/drop, no validators set, latestPoke 0; PQ-17 fits, no duplicate."
  claims: "c2fb661c057689924c719e2941ea0f061a0f9c75e383343e8761814497084774"
related: []
---

## What happens

This price oracle takes an update signed by a quorum of stored ECDSA validators, or one Schnorr signature of stored validator keys. An ECDSA validator whose account takes real code stops counting; Schnorr keys and EIP-7702 delegations still work. No validator is set and no update was ever accepted.

## Evidence

- The [verified source](https://eth.blockscout.com/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd?tab=contract) recovers each ECDSA signer with ecrecover and requires it to be the stored validator for its id.

## Reviewer notes

### Mechanism

poke(uPokeData, ecdsas) calls __verifyECDSASignatures (UScribe.sol 154, 167): each signature is recovered with ecrecover (306) and must equal the validator stored for the id given by the address's first byte (311). Under EIP-8151 a validator whose account has real code recovers to nothing and the poke fails. poke(uPokeData, schnorr) (122, 135) aggregates stored Schnorr public keys and verifies one signature (269); LibSchnorr uses ecrecover only to compute the address of [s]G - [e]P and compares it with the signer-supplied commitment (104, 109), so a validator's own account code does not matter there. liftECDSA, dropECDSA and liftSchnorr are auth (380, 397, 334); the only ward is an externally owned account with nonce 1578. At the block both validator sets are empty, both bars are 255 and latestPoke is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: a fixed gas amount: both recoveries are called with all remaining gas (GAS before STATICCALL to address 1).
- Ruled out: an ERC-1271 path for ECDSA validators with code: the recovered address is only compared with the stored validator (line 311).
- Ruled out: the family's replay (tx 0xf4fe3a4d…): it runs on another address of the same code family (0x9a3bf392…), not on this one, which has never accepted an update.
- Ruled out: closed for good: the ward is a live externally owned account and can lift validators and lower the bars, so the path can open.
- Ruled out: the Schnorr path as a second break: its ecrecover output is the address of a computed curve point compared with the commitment, not a validator's account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
