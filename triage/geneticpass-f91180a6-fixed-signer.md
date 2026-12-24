---
id: geneticpass-f91180a6-fixed-signer
format: 2
title: 'GeneticPass: its signer cannot be replaced and must not take real code'
status: candidate
severity: INFORMATIONAL
justification: If the key takes real code, minters lose the mint and can't make it vouch; nothing replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xf91180a67a2c607523b5e32f98732d8cddd6538a"
  name: "GeneticPass"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf91180a67a2c607523b5e32f98732d8cddd6538a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xf91180a67a2c607523b5e32f98732d8cddd6538a'
  file: contracts/GeneticChain721.sol
  line: 141
  has: return msgHash.recover(signature) == _signer;
  says: validateSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf91180a67a2c607523b5e32f98732d8cddd6538a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf91180a67a2c607523b5e32f98732d8cddd6538a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xf91180a67a2c607523b5e32f98732d8cddd6538a'
  file: contracts/GeneticChain721.sol
  line: 96
  has: _signer               = signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0xf91180a67a2c607523b5e32f98732d8cddd6538a'
  file: /contracts/GeneticChain721.sol
  line: 200
  has: require(validateHash(msgHash, msg.sender, allocation, count, nonce), "invalid hash");
  says: the signed data names the caller, so the user sends the call
  for:
  - what
  - justification
  - notes
- id: signer-slot
  storage: '0xf91180a67a2c607523b5e32f98732d8cddd6538a'
  slot: 20
  is: '0x0000000000000000000000005fb545c5a502f92970c2624f6b7615b643122d6d'
  says: the private _signer, in slot 20 as on the card's contract
  for:
  - evidence-3
  - what
- id: copy-signer-code
  code: '0x5fb545c5a502f92970c2624f6b7615b643122d6d'
  is: empty
  says: this copy's signer account has no code
  for:
  - evidence-3
  - what
- id: copy-signer-nonce
  nonce: '0x5fb545c5a502f92970c2624f6b7615b643122d6d'
  is: 0
  says: this copy's signer has sent 0 transactions
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- geneticpass-1bc2f28f-fixed-signer
---

## What happens

GeneticPass checks an ECDSA signature in validateSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [validateSigner](https://etherscan.io/address/0xf91180a67a2c607523b5e32f98732d8cddd6538a#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xf91180a67a2c607523b5e32f98732d8cddd6538a#code); the verified source has no function that writes it afterwards.
- This copy's signer, read from storage, is [0x5fb5...2d6d](https://etherscan.io/address/0x5fb545c5a502f92970c2624f6b7615b643122d6d), an account without code.

## Reviewer notes

### Mechanism

Same verified GeneticPass code as the card geneticpass-1bc2f28f-fixed-signer. validateSigner (GeneticChain721.sol 136-141) requires ECDSA recover to equal the private _signer, written only in the constructor (line 96); no function writes it afterwards and neither isValidSignature selector is in the code. This copy's _signer, in slot 20, is 0x5fb545c5a502f92970c2624f6b7615b643122d6d (no code, nonce 0). Minters send its signature and lose the mint when it is refused; they cannot make it vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 20,381 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee
- Sourcify for 0xf91180a67a2c607523b5e32f98732d8cddd6538a: verified, name GeneticPass
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of geneticpass-1bc2f28f-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
