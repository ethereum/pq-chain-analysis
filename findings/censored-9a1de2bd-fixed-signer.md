---
id: censored-9a1de2bd-fixed-signer
format: 2
title: 'Censored: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  name: Censored
  code: verified
  code_url: https://etherscan.io/address/0x9a1de2bde71bf9a41360df1d46b2616a8373add1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdda12e4411ce9a57ed73b78bf1cf7fbec94cf773'
value:
  usd: 7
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
  source: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  file: contracts/Censored.sol
  line: 140
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  file: contracts/Censored.sol
  line: 59
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  file: 'contracts/Censored.sol'
  line: 94
  has: 'require(mintStatus == MintStatus.AllowList && !paused, "s");'
  says: mintAllowList, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  fn: 'mintStatus()(uint8)'
  is: 2
  says: At the block mintStatus() is 2, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  file: 'contracts/Censored.sol'
  lines:
  - 84
  - 86
  has: 'function changeMintStatus(MintStatus _status) external onlyOwner {'
  says: The owner can set it back with changeMintStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9a1de2bde71bf9a41360df1d46b2616a8373add1'
  fn: 'owner()(address)'
  is: '0xdda12e4411ce9a57ed73b78bf1cf7fbec94cf773'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x9a1de2bde71bf9a41360df1d46b2616a8373add1"
  file: "contracts/Censored.sol"
  line: 108
  has: "_safeMint(msg.sender, amount);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x9a1de2bde71bf9a41360df1d46b2616a8373add1"
  file: "contracts/Censored.sol"
  line: 147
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
  claims: "31a5cd4f31d81fc7046fe9764308d5355b6b28017c4f6be81829f86e21ed58ae"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "3801fb4ceee04b3f20245e7feba00d4853d2cdbb24979096a278442f5295e0ac"
related: []
---

## What happens

Censored checks the signer's ECDSA signature for allowlist mints, but the sale is in its public stage. The owner can set it back; then a signer that takes real code breaks allowlist mints. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x9a1de2bde71bf9a41360df1d46b2616a8373add1#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9a1de2bde71bf9a41360df1d46b2616a8373add1#code) and nothing rewrites it; the allowlist stage is over, and the owner can set it back with changeMintStatus.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/Censored.sol, line 139) recovers a signer on line 140 and tests it on line 140 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 59 of contracts/Censored.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 2, Public, so mintAllowList, the signed entry, reverts at line 94. The owner, an account without code that has sent transactions, can set it back with changeMintStatus (line 84); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
