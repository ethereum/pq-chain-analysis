---
id: configurableguildrewardnft-015f4aee-rotate-signer-before-migrating
format: 2
title: Claims and burns need a signature from the factory's stored signer
status: candidate
severity: INFORMATIONAL
justification: The recovered address is matched to a signer the factory stores; that signer's account has no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  name: ConfigurableGuildRewardNFT
  code: verified
  code_url: https://etherscan.io/address/0x73d1a63bce3083be47597e2ef0646bbfd1907f1c#code
  proxy_of: '0x73d1a63bce3083be47597e2ef0646bbfd1907f1c'
  copies: 74
  family: b18863cee2a225081d040923e5dcc975
  admin: '0xdaf1cf5cc66f9d47dfcab5caf15dec4e86131045'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: claim-h
  source: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  file: contracts/ConfigurableGuildRewardNFT.sol
  line: 54
  has: function claim(
  says: claim is declared
  for:
  - what
- id: burn-h
  source: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  file: contracts/ConfigurableGuildRewardNFT.sol
  line: 102
  has: function burn(
  says: burn is declared
  for:
  - what
- id: claim-use
  source: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  file: contracts/ConfigurableGuildRewardNFT.sol
  line: 68
  has: if (!isValidSignature(amount, signedAt, receiver, userId, signature)) revert IncorrectSignature();
  says: claim calls the signature check
  for:
  - what
- id: burn-use
  source: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  file: contracts/ConfigurableGuildRewardNFT.sol
  line: 106
  has: if (!isValidSignature(amount, signedAt, msg.sender, userId, signature)) revert IncorrectSignature();
  says: burn calls the signature check
  for:
  - what
- id: cmp
  source: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  file: contracts/ConfigurableGuildRewardNFT.sol
  line: 163
  has: return message.recover(signature) == IGuildRewardNFTFactory(factoryProxy).validSigner();
  says: the recovered address is compared with the factory's validSigner
  for:
  - evidence-1
  - justification
  - what
- id: name
  source: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  file: contracts/ConfigurableGuildRewardNFT.sol
  line: 16
  has: contract ConfigurableGuildRewardNFT is
  says: the contract is declared with this name
  for:
  - name
- id: fptr
  call: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  fn: factoryProxy()(address)
  is: '0x6ee2dd02fbfb71f518827042b6adca242f1ba0b2'
  says: the factory address the check reads
  for:
  - notes
- id: signer
  call: '0x6ee2dd02fbfb71f518827042b6adca242f1ba0b2'
  fn: validSigner()(address)
  is: '0x989a6c5d84c932e7c9eae8b4d2d5f378b11c21f7'
  says: the factory's current validSigner
  for:
  - justification
  - what
- id: signer-code
  code: '0x989a6c5d84c932e7c9eae8b4d2d5f378b11c21f7'
  is: empty
  says: the signer address has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x989a6c5d84c932e7c9eae8b4d2d5f378b11c21f7'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: supply
  call: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  fn: totalSupply()(uint256)
  is: '0'
  says: supply reads 0
  for:
  - what
- id: cap
  call: '0x015f4aee4659272bf2adf56e62b8ae94aa189acf'
  fn: maxSupply()(uint256)
  is: '10'
  says: the cap reads 10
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
- who: r-0x015f4aee, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action: left empty; could name the factory owner (an EOA, 0x7CD8...) and setValidSigner once its
    guard is read'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered address is matched to a signer the factory stores; that signer''s
    account has no code. (candidate); the refuter was agree, with these remarks the reader accepted as wording or
    stated limits: action: left empty; could name the factory owner (an EOA, 0x7CD8...) and setValidSigner once
    its guard is read.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-use/burn-use (lines 68, 106) and cmp (line 163) show both signed entries compare the recovered address with factory validSigner(); signer, signer-code, signer-nonce, supply, cap match the text."
  claims: "767c7d70d720b33f89d3e25ce17b0d9d951c56852de1c4284819e3234385ebb4"
related: []
---

## What happens

The claim and burn functions recover a signature and compare the recovered address with the factory's validSigner. That signer reads an address with no code that has sent no transaction. Supply reads 0 and the cap reads 10.

## Evidence

- [The comparison](https://etherscan.io/address/0x015f4aee4659272bf2adf56e62b8ae94aa189acf#code) recovers the signer and compares it with validSigner.

## Reviewer notes

### Mechanism

claim-h, claim-use and burn-use show the two signed entries; cmp shows the recovered address compared with validSigner of the factory read by fptr; signer, signer-code and signer-nonce read that signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 addresses run this code.
- Ruled out: Guards read: supply, cap (supply, cap); the signature age, the per-user claimed count and the fee depend on caller inputs and are not read.

### Questions

- Who can replace the signer in the factory is not read.
- Whether claim runs for a given caller depends on signedAt, userId's claimed count and the fee, which are caller inputs and were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
