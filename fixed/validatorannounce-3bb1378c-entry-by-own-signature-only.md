---
id: validatorannounce-3bb1378c-entry-by-own-signature-only
format: 2
title: Validator announcements need an ECDSA signature from the validator's own key
status: confirmed
severity: INFORMATIONAL
justification: Announcing recovers the signer with ECDSA and never asks ERC-1271; a validator on real code could
  not announce.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5'
  name: ValidatorAnnounce
  code: verified
  code_url: https://etherscan.io/address/0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5#code
  copies: 4
  family: 28f472ee5616e6d0141228f8fa338460
  upgradeable: 'no'
  admin: '0xc2a7582de87288de44294a2f7e04afd2c5dbe273'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Announce any new storage location before moving the validator's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5'
  file: contracts/isms/multisig/ValidatorAnnounce.sol
  line: 17
  has: contract ValidatorAnnounce is MailboxClient, IValidatorAnnounce {
  says: the contract declaration
  for:
  - name
- id: rec
  source: '0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5'
  file: contracts/isms/multisig/ValidatorAnnounce.sol
  lines:
  - 74
  - 75
  has: address _signer = ECDSA.recover(_announcementDigest, _signature);
  says: the signer is recovered with ECDSA and compared with the validator argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  call: '0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5'
  fn: announce(address,string,bytes)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - loc
  - '0xe021528b04be015c8d0bd199b37aec04f2a68dea03fa144383dc25b5c389f2e836f415213d47d20f1131df6e942919fabc2630040ca6c290188b2ee2649198001b'
  is: 'true'
  says: a signature by the validator address's own key is accepted
  for:
  - justification
  - what
- id: other
  call: '0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5'
  fn: announce(address,string,bytes)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - loc
  - '0xec21dbb88e27acb19179c8ad48ac50aba295b99473bcef8f474e7c7fa5d1c5a135d47bdd5ad80ad681d6d00806cbf013945cddda344b068953ac69c9bae54f111c'
  reverts_with: '!signature'
  says: a signature by another key is refused
  for:
  - justification
  - what
- id: stub
  call: '0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5'
  fn: announce(address,string,bytes)(bool)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - loc
  - '0xec21dbb88e27acb19179c8ad48ac50aba295b99473bcef8f474e7c7fa5d1c5a135d47bdd5ad80ad681d6d00806cbf013945cddda344b068953ac69c9bae54f111c'
  reverts_with: '!signature'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code at the validator address that answers the ERC-1271 magic value, another key's signature is still
    refused
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x3bb1378c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: the entry recovers the signer with ECDSA and the ERC-1271 stub differential
    shows no ERC-1271 branch for a signer with code; refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: announce (ValidatorAnnounce.sol:74-75) requires ECDSA.recover == _validator; own/other/stub calls show own key accepted, other refused even with ERC-1271 stub code (one variable changed)."
  claims: "76d3595d03b0ee4f17e8f75d3053a17c34382248419b1408d6df6399c9989ed5"
related: []
---

## What happens

The announce function adds a validator's storage location only if the signature recovers to the validator address passed in. An address that holds code answering ERC-1271 gets no other treatment: a signature by another key is still refused.

## Evidence

- [announce](https://etherscan.io/address/0x3bb1378cb77bbb89b50e47ff1de140e83231bcf5#code) recovers the signer with ECDSA and requires it to equal the validator.

## Reviewer notes

### Mechanism

rec: announce recovers the signer and requires it to equal the validator argument. own: a signature by that address's key is accepted. other: another key's is refused. stub: with ERC-1271-answering code at the validator, another key's signature is still refused.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: stub: the contract does not ask ERC-1271 of a validator that holds code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
