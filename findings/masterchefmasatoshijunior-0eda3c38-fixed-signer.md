---
id: masterchefmasatoshijunior-0eda3c38-fixed-signer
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
  address: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  name: MasterchefMasatoshiJunior
  code: verified
  code_url: https://etherscan.io/address/0x0eda3c383f13c36db1c96bd9c56f715b09b9e350#code
  copies: 9
  family: 'd23ad224b453284413bd04bfd2b72987'
  upgradeable: 'no'
  admin: '0x89ac334a1c882217916cb90f2a45cba88ce35a52'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 93
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  file: contracts/MasterchefMasatoshiJunior.sol
  line: 149
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  file: contracts/MasterchefMasatoshiJunior.sol
  line: 64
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
  source: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  file: 'contracts/MasterchefMasatoshiJunior.sol'
  line: 97
  has: 'require(mintStatus == MintStatus.AllowList && !paused, "s");'
  says: 'mintAllowList, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  fn: 'mintStatus()(uint8)'
  is: 3
  says: 'At the block mintStatus() is 3, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  file: 'contracts/MasterchefMasatoshiJunior.sol'
  lines:
  - 84
  - 89
  has: 'function changeMintStatus(MintStatus _status) external onlyOwner {'
  says: 'The owner can set the allowlist stage with changeMintStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0eda3c383f13c36db1c96bd9c56f715b09b9e350'
  fn: 'owner()(address)'
  is: '0x89ac334a1c882217916cb90f2a45cba88ce35a52'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x0eda3c383f13c36db1c96bd9c56f715b09b9e350"
  file: "contracts/MasterchefMasatoshiJunior.sol"
  line: 118
  has: "_safeMint(msg.sender, amount);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintStatus == MintStatus.AllowList && !paused, \"s\");') that fails at the block ( fn: 'mintStatus()(uint8)'  is: 3 ); the owner, an account without code, can reopen it ('function changeMintStatus(MintStatus _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "2f1a98972d7e07af26cf8b9273402e992cb1ef7dced2a949356884283e8b6bb2"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "34126095a55a19d31a8e2e8e6d6ebaec842a6f0ecdb5b9b5ea5bfc63929c2e5f"
related: []
---

## What happens

MasterchefMasatoshiJunior checks the signer's ECDSA signature for allowlist mints, but the mint is finished. The owner can set the allowlist stage; then a signer that takes real code breaks allowlist mints. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x0eda3c383f13c36db1c96bd9c56f715b09b9e350#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x0eda3c383f13c36db1c96bd9c56f715b09b9e350#code) and nothing rewrites it; the mint is finished, and the owner can set the allowlist stage with changeMintStatus.
- The address recovered in its latest signature check on record is [0xe9a3…ed6c](https://etherscan.io/address/0xe9a347e4bfbe5a219f3497b1ca3ac8568a99ed6c), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/MasterchefMasatoshiJunior.sol, line 148) recovers a signer on line 149 and tests it on line 149 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 64 of contracts/MasterchefMasatoshiJunior.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 3, Finished, so mintAllowList, the signed entry, reverts at line 97. The owner, an account without code that has sent transactions, can set the allowlist stage with changeMintStatus (line 84); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
