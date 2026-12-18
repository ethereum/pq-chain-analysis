---
id: payment-472742d7-rotate-signer-before-migrating
format: 2
title: Invoice signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A stored signer whose account takes real code stops signing; setSigner, guarded by onlyOwner, replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x472742d722e32e7b75ed703f021107339bafe38c'
  name: Payment
  code: verified
  code_url: https://etherscan.io/address/0x472742d722e32e7b75ed703f021107339bafe38c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b9ef01284d9e2f09779bfdd0509432808dc8937'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x472742d722e32e7b75ed703f021107339bafe38c'
  file: Payment.sol
  line: 790
  has: contract Payment is Pausable, Ownable
  says: the contract is named Payment
  for:
  - name
- id: ecdsa
  source: '0x472742d722e32e7b75ed703f021107339bafe38c'
  file: Payment.sol
  line: 1096
  has: address signerAddress = ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x472742d722e32e7b75ed703f021107339bafe38c'
  file: Payment.sol
  line: 1098
  has: signerAddress == _signer
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gateeth
  source: '0x472742d722e32e7b75ed703f021107339bafe38c'
  file: Payment.sol
  line: 886
  has: require(_isValidSignature(hash, signature) == true
  says: checkoutWithETH requires a valid signature
  for:
  - what
- id: gatetok
  source: '0x472742d722e32e7b75ed703f021107339bafe38c'
  file: Payment.sol
  line: 943
  has: require(_isValidSignature(hash, signature) == true
  says: checkoutWithToken requires a valid signature
  for:
  - what
- id: setter
  source: '0x472742d722e32e7b75ed703f021107339bafe38c'
  file: Payment.sol
  lines:
  - 1005
  - 1008
  has: onlyOwner
  says: setSigner carries the onlyOwner modifier
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x472742d722e32e7b75ed703f021107339bafe38c'
  fn: getSigner()(address)
  is: '0x4d56ae170ec590f5825a77ee9f47f79260f06985'
  says: the stored signer
  for:
  - what
- id: signercode
  code: '0x4d56ae170ec590f5825a77ee9f47f79260f06985'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signernonce
  nonce: '0x4d56ae170ec590f5825a77ee9f47f79260f06985'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: paused
  call: '0x472742d722e32e7b75ed703f021107339bafe38c'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: ownercode
  code: '0x7b9ef01284d9e2f09779bfdd0509432808dc8937'
  is: contract
  says: the owner address holds code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x472742d7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored signer whose account takes real code stops signing; setSigner,
    guarded by onlyOwner, replaces the key. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Payment.sol:886 and :943 require _isValidSignature, which recovers with ECDSA (:1096) and compares with _signer (:1098); setSigner (:1005-1008) is onlyOwner; paused() false."
  claims: "8a18c8fd781e398048990bfd11ecb45a1d0d3d4ecc68e6cbbb12439e921ed61c"
related: []
---

## What happens

Both checkout functions require an invoice signature that recovers with ECDSA to the stored signer. The stored signer holds no code and has sent no transaction; paused() reads false.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x472742d722e32e7b75ed703f021107339bafe38c#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0x472742d722e32e7b75ed703f021107339bafe38c#code) replaces the stored signer and carries the onlyOwner modifier.

## Reviewer notes

### Mechanism

gateeth and gatetok require _isValidSignature; ecdsa and cmp show it recovers and compares with the stored signer; setter shows the replacement function and its modifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The stored signer reads an address with no code and nonce 0 (signercode, signernonce); paused reads false (paused).

### Questions

- Can the owner (an address holding code, read by ownercode) reach setSigner? The call path is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
