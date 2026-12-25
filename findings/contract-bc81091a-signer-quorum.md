---
id: contract-bc81091a-signer-quorum
format: 2
title: "Price oracle takes updates on forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys would set any price; the verification cannot change, so a new oracle is needed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy an oracle that checks post-quantum signatures instead of adding validators here."
evidence_level: source
checks:
- id: "pokeecdsa"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  lines: [154, 167]
  has: "err = __verifyECDSASignatures(message, ecdsas);"
  says: "the ECDSA poke verifies a list of ECDSA signatures"
  for: [what, justification, action]
- id: "ecdsa"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  line: 306
  has: "signer = ecrecover(message, ecdsa.v, ecdsa.r, ecdsa.s);"
  says: "each ECDSA signer is recovered with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "compare"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  line: 311
  has: "if (signer == address(0) || __ecdsaStorage.validators[id] != signer) {"
  says: "the recovered signer must be the stored validator for its id, else the signature is invalid"
  for: [evidence-1, what]
- id: "pokeschnorr"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  lines: [122, 135]
  has: "err = __verifySchnorrSignature(message, schnorr);"
  says: "the Schnorr poke verifies one Schnorr signature"
  for: [what]
- id: "schnorr"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  line: 269
  has: "bool ok = aggPubKey.toAffine().verifySignature("
  says: "the Schnorr signature is checked against the aggregate of stored validator public keys"
  for: [what]
- id: "schnorrcmp"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/libs/LibSchnorr.sol"
  lines: [104, 109]
  has: "return commitment == recovered;"
  says: "the Schnorr check compares the ecrecover output with the signature's commitment, not with a validator's account"
  for: [what]
- id: "liftecdsa"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  line: 380
  has: "function liftECDSA(address[] calldata validators) external auth {"
  says: "a ward can add ECDSA validators"
  for: [evidence-2, notes]
- id: "dropecdsa"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  line: 397
  has: "function dropECDSA(uint8[] calldata ids) external auth {"
  says: "a ward can remove ECDSA validators"
  for: [evidence-2, notes]
- id: "liftschnorr"
  source: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  file: "dependencies/uscribe-1.3.0/src/UScribe.sol"
  line: 334
  has: "function liftSchnorr(LibSecp256k1.Point[] calldata pubKeys) external auth {"
  says: "a ward can add Schnorr validator keys"
  for: [evidence-2, notes]
- id: "noval"
  call: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "validatorsECDSA()(address[])"
  is: []
  says: "no ECDSA validator is set at the block"
  for: [what]
- id: "novals"
  call: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "validatorsSchnorr()(address[])"
  is: []
  says: "no Schnorr validator is set at the block"
  for: [what]
- id: "poke"
  call: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "latestPoke()(uint48)"
  is: "0"
  says: "no update has ever been accepted"
  for: [what]
- id: "ward"
  call: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "authed()(address[])"
  is: ["0x74258a92611e029b748f79c50024dd851339db15"]
  says: "one ward can manage the validators"
  for: [evidence-2, notes]
- id: "ward-code"
  code: "0x74258a92611e029b748f79c50024dd851339db15"
  is: "empty"
  says: "the ward holds no code at the block"
  for: [evidence-2, notes]
- id: "ward-nonce"
  nonce: "0x74258a92611e029b748f79c50024dd851339db15"
  min: 1
  says: "the ward has sent transactions"
  for: [evidence-2, notes]
- id: "no-proxy"
  storage: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [justification, action, notes]
- id: "no-upgrade"
  selector: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for: [justification, action, notes]
- id: "no-upgrade2"
  selector: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for: [justification, action, notes]
- id: "no-upgrade3"
  selector: "0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pokes verify ECDSA or Schnorr over secp256k1 keys; the ward only swaps those keys and there is no proxy or upgrade; a new oracle is needed; MEDIUM."
  claims: "ac262f081cc514e5d8dfbfa34c23d91dc5a6bab9d4a68d534326c8fb03409ea9"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pokes verify ECDSA or Schnorr over secp256k1 keys; the ward only swaps those keys and there is no proxy or upgrade; a new oracle is needed; MEDIUM."
  claims: "e4d40bd95c58ef2b96f32f73ec0932e790a8152d033cb7eaf7c88ce983ff5e75"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pokes verify ECDSA or Schnorr over secp256k1 keys; the ward only swaps those keys and there is no proxy or upgrade; a new oracle is needed; MEDIUM."
  claims: "1203b808967b165d596cee6a6ecf9d3c523b17a7897d1e3a1a50e6bf299509ad"
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pokes verify ECDSA or Schnorr over secp256k1 keys; the ward only swaps those keys and there is no proxy or upgrade; a new oracle is needed; MEDIUM."
  claims: "ccf0929530f180159bcdee0365e0ec0340d1b7c2cd8e7ffda322f4a7b682941e"
related:
- chroniclevao-centrifuge-acrdx-consumer-4-bc81091a-rotate-signer-before-migrating
---

## What happens

This price oracle accepts an update that a quorum of stored validators signed with ECDSA, or one Schnorr signature of stored keys. No validator is stored at this block; its ward can add secp256k1 keys. A quantum attacker who then derives them can set any price for the contracts that read it.

## Evidence

- The [verified source](https://routescan.io/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd#code) recovers each ECDSA signer with ecrecover and requires it to be the stored validator for its id.
- The [ward](https://etherscan.io/address/0x74258a92611e029b748f79c50024dd851339db15) can add and drop validators, all on secp256k1; the contract has no proxy or upgrade.

## Reviewer notes

### Mechanism

poke(uPokeData, ecdsas) calls __verifyECDSASignatures (UScribe.sol 154, 167): each signature is recovered with ecrecover (306) and must equal the validator stored for its id (311), and the bar must be met. The Schnorr path verifies one signature against the aggregate of stored secp256k1 keys (269, LibSchnorr 104-109). The ward lifts and drops validators, all secp256k1, which leaves the check forgeable; the contract has no proxy or upgrade. Rated MEDIUM (exposure rubric, step 3): a new oracle that consumers move to.

### Checks

- eth_getCode at block 26,700,000: 10,574 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Routescan for 0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd: verified, name ChronicleVAO_Centrifuge_deJAAA_Consumer_2; Etherscan shows only a Similar Match of 0xa9bd4ae078ae1ba18835accc4dd0c751ce1f22d2, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: no validator is stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; the ward's key changes keep secp256k1, so a new oracle is the fix.
- 2026-12-25: code stays bytecode; the name stays empty, as Etherscan shows only a Similar Match of another address and the Routescan source is not read there.
