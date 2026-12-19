---
id: whitelistcheck-614f4c53-rotate-signer-before-migrating
format: 2
title: Whitelist buy signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The buy check compares the recovered address with a stored signer that the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  name: whitelistCheck
  code: verified
  code_url: https://etherscan.io/address/0x614f4c5303abae1ea82303a2fc549f2c0e52750e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38d5085b3452b164512061219d0c1793259bcf32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: verify
  source: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  file: whitelistCheck.sol
  lines:
  - 446
  - 451
  has: require(getSigner(whitelist) == designatedSigner,"Signer doesn't match");
  says: buy compares the recovered address with designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  file: whitelistCheck.sol
  lines:
  - 453
  - 469
  has: return ECDSA.recover(digest, whitelist.signature);
  says: _verify calls ECDSA.recover on the whitelist signature
  for:
  - what
- id: decl
  source: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  file: whitelistCheck.sol
  line: 427
  has: address designatedSigner;
  says: designatedSigner is declared as an address
  for:
  - what
- id: setter
  source: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  file: whitelistCheck.sol
  line: 437
  has: function setSigner(address _newSigner) external onlyOwner{
  says: setSigner has the onlyOwner modifier
  for:
  - justification
  - what
- id: signerslot
  storage: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  slot: '0x2'
  is: '0x000000000000000000000000430a5a354cfcc6b5807754208389724d2d0c59d3'
  says: storage slot 2 holds this address
  for:
  - justification
  - what
- id: signercode
  code: '0x430a5a354cfcc6b5807754208389724d2d0c59d3'
  is: empty
  says: that address has no code
  for:
  - what
- id: signernonce
  nonce: '0x430a5a354cfcc6b5807754208389724d2d0c59d3'
  is: 8
  says: that address has sent 8 transactions
  for:
  - what
- id: owner
  call: '0x614f4c5303abae1ea82303a2fc549f2c0e52750e'
  fn: owner()(address)
  is: '0x38D5085b3452b164512061219d0c1793259BcF32'
  says: owner() reads this address
  for:
  - what
- id: ownercode
  code: '0x38d5085b3452b164512061219d0c1793259bcf32'
  is: empty
  says: the owner address has no code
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
- who: r-0x614f4c53, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The buy check compares the recovered address with a stored signer that the
    owner can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy's require(getSigner(whitelist) == designatedSigner) at whitelistCheck.sol:447, _verify's ECDSA.recover, onlyOwner setSigner and the slot 2 signer (no code, nonce 8) are all read."
  claims: "557a4699f6c654e77b91fff72eb4156a4bb89c9e30fa89bba1573fbe091be3d0"
related: []
---

## What happens

buy compares getSigner's result with designatedSigner; lines 453-469 show getSigner returning _verify, which calls ECDSA.recover on the signature. That signer reads an address with no code that has sent 8 transactions. setSigner has the onlyOwner modifier, and owner() reads an address with no code.

## Evidence

- [buy](https://etherscan.io/address/0x614f4c5303abae1ea82303a2fc549f2c0e52750e#code) requires the recovered address to equal designatedSigner.

## Reviewer notes

### Mechanism

verify, recover: buy compares getSigner's result with designatedSigner, and _verify calls ECDSA.recover on the signature. setter: setSigner is onlyOwner. signerslot, signercode, signernonce: the stored signer reads an address with no code and a nonce of 8.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner: owner() reads an address with no code; whether buyAndStake on the factory accepts calls is not read here.

### Questions

- Whether the factory's buyAndStake accepts calls at the block is not read, so whether buy can complete is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
