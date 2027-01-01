---
id: masterchefmasatoshijunior-00ce9df6-fixed-signer
format: 2
title: 'This contract: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  name: MasterchefMasatoshiJunior
  code: verified
  code_url: https://etherscan.io/address/0x00ce9df6205ed87ba7c85f5a54de725c58064914#code
  copies: 24
  family: '41d8f3dba081a9dd81e698d9efe78e66'
  upgradeable: 'no'
  admin: '0x8c226390bc13eb2c88a55205a5ea3f658bf8072a'
value:
  usd: 18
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
  source: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  file: contracts/MasterchefMasatoshiJunior.sol
  line: 151
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  file: contracts/MasterchefMasatoshiJunior.sol
  line: 61
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  file: 'contracts/MasterchefMasatoshiJunior.sol'
  line: 91
  has: 'require(mintStatus == MintStatus.AllowList && !paused, "s");'
  says: 'mintAllowList, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  fn: 'mintStatus()(uint8)'
  is: 2
  says: 'At the block mintStatus() is 2, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  file: 'contracts/MasterchefMasatoshiJunior.sol'
  lines:
  - 81
  - 83
  has: 'function changeMintStatus(MintStatus _status) external onlyOwner {'
  says: 'The owner can set it back with changeMintStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x00ce9df6205ed87ba7c85f5a54de725c58064914'
  fn: 'owner()(address)'
  is: '0x8c226390bc13eb2c88a55205a5ea3f658bf8072a'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x00ce9df6205ed87ba7c85f5a54de725c58064914"
  file: "contracts/MasterchefMasatoshiJunior.sol"
  line: 112
  has: "_safeMint(msg.sender, amount);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x00ce9df6205ed87ba7c85f5a54de725c58064914"
  file: "contracts/MasterchefMasatoshiJunior.sol"
  line: 158
  has: "function withdraw() external onlyOwner() {"
  says: "the owner withdraws the ETH held"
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintStatus == MintStatus.AllowList && !paused, \"s\");') that fails at the block ( fn: 'mintStatus()(uint8)'  is: 2 ); the owner, an account without code, can reopen it ('function changeMintStatus(MintStatus _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ff59962d5c201a2339174837a4d60668bf8983df4955c2a39be85c9788e9d83c"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "b1517f7ec0a5f2896b2e65db3a04582e6334edb6e4e4edabdb1c267c76f22560"
related: []
---

## What happens

MasterchefMasatoshiJunior checks the signer's ECDSA signature for allowlist mints, but the sale is in its public stage. The owner can set it back; then a signer that takes real code breaks allowlist mints. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x00ce9df6205ed87ba7c85f5a54de725c58064914#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x00ce9df6205ed87ba7c85f5a54de725c58064914#code) and nothing rewrites it; the allowlist stage is over, and the owner can set it back with changeMintStatus.
- The address recovered in its latest signature check on record is [0xe9a3…ed6c](https://etherscan.io/address/0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/MasterchefMasatoshiJunior.sol, line 150) recovers a signer on line 151 and tests it on line 151 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 61 of contracts/MasterchefMasatoshiJunior.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 2, Public, so mintAllowList, the signed entry, reverts at line 91. The owner, an account without code that has sent transactions, can set it back with changeMintStatus (line 81); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
