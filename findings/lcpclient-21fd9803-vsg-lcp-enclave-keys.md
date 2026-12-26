---
id: lcpclient-21fd9803-vsg-lcp-enclave-keys
format: 2
title: VSG redeem bridge client trusts quantum-forgeable enclave signatures
status: confirmed
severity: LOW
justification: "Dormant: the app behind it takes no packets; its owner can switch receiving on again, and forged ones then pass."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  name: LCPClient
  project: vector-smart-chain
  code: verified
  code_url: https://etherscan.io/address/0x21fd9803336f9800241122ee1e6bd1849f537549#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: "Keep receiving off, and replace this client with one that checks post-quantum signatures before switching it on."
evidence_level: source
checks:
- id: c1
  source: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  file: '@datachainlab/lcp-solidity/contracts/LCPClientBase.sol'
  line: 654
  has: return ECDSA.recover(commitment, signature);
  says: Signature check is ECDSA recovery.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  file: '@ensdomains/ens-contracts/contracts/dnssec-oracle/algorithms/ModexpPrecompile.sol'
  line: 7
  has: function modexp(
  says: modexp precompile wrapper used for RSA.
  for:
  - evidence-3
- id: c3
  source: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  file: '@ensdomains/ens-contracts/contracts/dnssec-oracle/algorithms/RSAVerify.sol'
  line: 19
  has: return ModexpPrecompile.modexp(S, E, N);
  says: RSA recovery via modexp.
  for:
  - evidence-3
- id: c4
  source: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  file: '@datachainlab/lcp-solidity/contracts/AVRValidator.sol'
  line: 96
  has: if (!verifySignature(sha256(report), signature, params.exponent, params.modulus)) {
  says: Attestation report accepted only on a valid RSA signature.
  for:
  - evidence-2
  - what
- id: c6
  source: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  file: '@datachainlab/lcp-solidity/contracts/AVRValidator.sol'
  line: 115
  has: (bool ok, bytes memory result) = RSAVerify.rsarecover(modulus, exponent, signature);
  says: Report signature verified with RSA.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ens-active
  source: '0x21fd9803336f9800241122ee1e6bd1849f537549'
  file: '@datachainlab/lcp-solidity/contracts/LCPClientBase.sol'
  has: function ensureActiveKey(ClientStorage storage clientStorage, address ekAddr)
  line: 619
  says: Recovered signer must be an active registered enclave key.
  for:
  - what
- id: "app"
  call: "0xb82d91d14e95d6b6364a85f1dfc7a9656341ea72"
  fn: "getIBCModuleByPort(string)(address)"
  args: ["redeem"]
  is: "0x9cae1b2efabc23395a276e4f2ed2b62d2461a588"
  says: "the handler sends redeem packets to the app 0x9cae1b2e"
  for:
  - justification
  - notes
- id: "receive-off"
  call: "0x9cae1b2efabc23395a276e4f2ed2b62d2461a588"
  fn: "receiveEnabled()(bool)"
  is: false
  says: "the app takes no packets at the block"
  for:
  - what
  - justification
  - notes
- id: "send-off"
  call: "0x9cae1b2efabc23395a276e4f2ed2b62d2461a588"
  fn: "sendEnabled()(bool)"
  is: false
  says: "and sends none"
  for:
  - notes
- id: "can-reopen"
  call: "0x9cae1b2efabc23395a276e4f2ed2b62d2461a588"
  fn: "setReceiveEnabled(bool)()"
  args: [true]
  from: "0x7b88f333935cd1d38893d15fe9d77e86447bda4e"
  is: []
  says: "its owner can switch receiving on again"
  for:
  - what
  - justification
  - action
  - notes
- id: "stranger-reopen"
  call: "0x9cae1b2efabc23395a276e4f2ed2b62d2461a588"
  fn: "setReceiveEnabled(bool)()"
  args: [true]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: "CPerezz:census-01a28342, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The app's owner holds the only switch: receive-off shows it is off at the block and can-reopen shows the owner can turn it on. Keeping it off until a post-quantum client replaces this one is a setting by one known operator, the rubric's LOW row (census ruling #5330 Q5); the other claims rest on passing checks."
  claims: "3216556b7fe36c45e34d5e0e8b46205fd326c53cb1f3622ab5ea1d923b42cb30"
related: []
---

## What happens

This light client accepts states and packet proofs when an ECDSA signature recovers to an enclave key. Enclave keys are registered from an Intel report checked with RSA. A quantum attacker who recovers either key can prove forged redeem packets. The app behind it takes none until its owner allows.

## Evidence

- [verifyECDSASignature](https://etherscan.io/address/0x21fd9803336f9800241122ee1e6bd1849f537549#code) returns the signer that ECDSA.recover derives from the commitment.
- [verifyReport](https://etherscan.io/address/0x21fd9803336f9800241122ee1e6bd1849f537549#code) accepts an attestation report only if its RSA signature verifies.
- [rsarecover](https://etherscan.io/address/0x21fd9803336f9800241122ee1e6bd1849f537549#code) checks RSA signatures through the modexp precompile.

## Reviewer notes

### Mechanism

LCPClientBase.updateClient hashes the proxy message and calls verifySignatures. With no operators set, one signature must recover via verifyECDSASignature (lines 650-655, ECDSA.recover at line 654) to a key that ensureActiveKey (lines 619-628) finds registered and unexpired. With operators set, ensureSufficientValidSignatures (lines 630-640) requires a threshold of such signatures. verifyMembership checks packet commitments against the consensus states these signatures accept. Enclave keys are registered after AVRValidator.verifyReport (line 96) checks the Intel IAS report's RSA signature via verifySignature/RSAVerify.rsarecover (line 115). The signing cert is chained to the root CA with RSA (lines 127, 145), and the RSA math runs through ModexpPrecompile.modexp (precompile 5). Recovering a secp256k1 enclave key lets an attacker sign false states. Recovering Intel's RSA key lets an attacker register a fresh enclave key. Handler 0xb82d91d1 routes port redeem to the VSG bridge app 0x9cae1b2e, which pays tokens on a packet. That app has receiving and sending switched off, so a forged packet pays nothing. Its owner 0x7b88f333, one account, can switch both on again with setReceiveEnabled and setSendEnabled; the path is dormant, not closed. The client has no proxy or owner. Rated LOW (step 3; the owner's census session, 2026-12-26): dormant, and the setter that reopens it is named here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The client itself holds no funds.
- Ruled out: No upgrade path in the client: no proxy, no owner.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: MEDIUM to LOW (the owner's census session, 2026-12-26): the redeem app behind it takes no packets, and its owner can switch that on again.
