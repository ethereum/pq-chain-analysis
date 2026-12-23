---
id: santasworkshop-560487f8-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  name: SantasWorkshop
  code: verified
  code_url: https://etherscan.io/address/0x560487f80df4877f4103ee7c8ed7a597048afc5a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07ae632a89650ad4783f0aade9710b6a412e1e36'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 9
  has: contract SantasWorkshop is ERC721A, Ownable {
  says: the contract declaration
  for:
  - name
- id: mint-head
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 45
  has: function mintWL(uint _quantity, bytes memory signature) external payable canMint(_quantity) verifyWL(signature)
  says: the signature-taking mint function runs the signature modifier
  for:
  - what
- id: recover
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 40
  has: address recoveredSigner = ECDSA.recover(message, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 41
  has: require(recoveredSigner == signer, "WL signature not valid");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: set-head
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 69
  has: function setSigner(address _signer) external onlyOwner {
  says: the setter carries the owner-only modifier
  for:
  - action
- id: set-body
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 70
  has: signer = _signer;
  says: the setter writes the stored signer
  for:
  - notes
- id: cap-line
  source: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  file: contracts/SantasWorkshop.sol
  line: 31
  has: require(MAX_SUPPLY >= totalSupply() + _quantity, "Sold out");
  says: mints require room under the maximum supply
  for:
  - what
- id: signer
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  fn: signer()(address)
  is: '0x07ae632a89650ad4783f0aade9710b6a412e1e36'
  says: the stored signer at the block
  for:
  - what
- id: owner
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  fn: owner()(address)
  is: '0x07ae632a89650ad4783f0aade9710b6a412e1e36'
  says: the owner is the same account as the stored signer
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x07ae632a89650ad4783f0aade9710b6a412e1e36'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x07ae632a89650ad4783f0aade9710b6a412e1e36'
  min: 1
  says: the signer account has sent transactions
  for:
  - what
- id: rotate-guard
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner reverts for a caller that is not the owner
  for:
  - action
  - justification
  - what
- id: rotate-ok
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  from: '0x07ae632a89650ad4783f0aade9710b6a412e1e36'
  reverts: false
  says: the same call from the owner does not revert
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  fn: totalSupply()(uint256)
  is: 333
  says: total supply reads 333
  for:
  - what
- id: max
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  fn: MAX_SUPPLY()(uint256)
  is: 333
  says: the maximum supply reads 333
  for:
  - what
- id: mint-probe
  call: '0x560487f80df4877f4103ee7c8ed7a597048afc5a'
  data: '0x3ceaba26000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Sold out
  says: a mint call of one token from a fresh caller reverts with Sold out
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
- who: r-0x560487f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the signer''s account takes real code; the owner can
    replace the key.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/compare (SantasWorkshop.sol:40-41), setSigner onlyOwner with guard/ok probes, signer no code nonce 538, supply 333=max 333 and the mint probe reverts Sold out back every sentence."
  claims: "a33b1fb84d50813d5ecc2c24551c7acd547844f0d0e91c2b41b8c43dfc6cbe11"
related: []
---

## What happens

The signature-taking mint recovers a signer with ECDSA and requires it to equal the stored signer. The signer has no code and has sent transactions; the owner, the same address, can replace it. Total supply and maximum supply both read 333; a mint of one reverts with Sold out.

## Evidence

- [The signer check](https://etherscan.io/address/0x560487f80df4877f4103ee7c8ed7a597048afc5a#code) recovers with ECDSA and compares to the stored signer.

## Reviewer notes

### Mechanism

recover and compare check the signature against the stored signer; set-head and set-body show the setter; rotate-guard and rotate-ok show who may call it; supply, max, cap-line and mint-probe show the supply state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: recover and compare are the signer check, and the stored signer reads no code (signer-eoa).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
