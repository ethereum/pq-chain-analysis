---
id: chronixgenesis-1c196d4f-fixed-signer
format: 2
title: 'ChronixGenesis: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  name: ChronixGenesis
  code: verified
  code_url: https://etherscan.io/address/0x1c196d4f046efc444554c540c56cc2e6ee45d691#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3751bdd78c8409b4ae5101b9206f3a7b192123ad'
value:
  usd: 834
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  file: ChronixGenesis.sol
  line: 1713
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  file: ChronixGenesis.sol
  line: 1714
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  file: ChronixGenesis.sol
  line: 1633
  has: address signerAddress=0x605dfab9628E69053B2a21440B951d1953A47306;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x605dfab9628e69053b2a21440b951d1953a47306'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  file: 'ChronixGenesis.sol'
  line: 1686
  has: 'require(onlyWhitelisted && saleIsActive, "Not started");'
  says: signatureClaim, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  fn: 'onlyWhitelisted()(bool)'
  is: false
  says: At the block onlyWhitelisted() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  file: 'ChronixGenesis.sol'
  lines:
  - 1790
  - 1791
  has: 'function setWhitelist(bool _state) public onlyOwner {'
  says: The owner can turn it on with setWhitelist
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x1c196d4f046efc444554c540c56cc2e6ee45d691'
  fn: 'owner()(address)'
  is: '0x3751bdd78c8409b4ae5101b9206f3a7b192123ad'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x1c196d4f046efc444554c540c56cc2e6ee45d691"
  file: "ChronixGenesis.sol"
  line: 1696
  has: "_safeMint(_msgSender(), totalSupply() + 1 );"
  says: "signatureClaim acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x1c196d4f046efc444554c540c56cc2e6ee45d691"
  file: "ChronixGenesis.sol"
  line: 1727
  has: "payable(0x4a40Ef1DA0e73A0df142D06470D7a2cfFC677D2f).transfer(amount/100 *20);"
  says: "mint payments are split among fixed team accounts"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(onlyWhitelisted && saleIsActive, \"Not started\");') that fails at the block ( fn: 'onlyWhitelisted()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWhitelist(bool _state) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "14f52cf78edba42260918cbb861be2ba7c343bfab5f0628956937621969cd1b3"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "a1afea0947e68d643c29cc56e6349a207700f083b6569191d5d4a6d34f39a677"
related: []
---

## What happens

ChronixGenesis checks the signer's ECDSA signature for signed claims, but the whitelist claim is off. The owner can turn it on; then a signer that takes real code breaks signed claims. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x1c196d4f046efc444554c540c56cc2e6ee45d691#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x1c196d4f046efc444554c540c56cc2e6ee45d691#code) and nothing rewrites it; the whitelist claim is off, and the owner can turn it on with setWhitelist.
- The address recovered in its latest signature check on record is [0x605d…7306](https://etherscan.io/address/0x605dfab9628e69053b2a21440b951d1953a47306), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (ChronixGenesis.sol, line 1709) recovers a signer on line 1713 and tests it on line 1714 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 1633 of ChronixGenesis.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: onlyWhitelisted() is false, so signatureClaim, the signed entry, reverts at line 1686. The owner, an account without code that has sent transactions, can turn it on with setWhitelist (line 1790); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
