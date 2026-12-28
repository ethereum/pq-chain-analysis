---
id: pumpkins-4c211448-fixed-signer
format: 2
title: 'PUMPkins: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  name: PUMPkins
  code: verified
  code_url: https://etherscan.io/address/0x4c211448b2c5ce838bf158df0cf8d719e3e34b96#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa5823bc070739ccaada3a9ed3215a7ef660ab3f4'
value:
  usd: 27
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
  source: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  file: PUMPkins.sol
  line: 1684
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  file: PUMPkins.sol
  line: 1605
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  file: 'PUMPkins.sol'
  line: 1638
  has: 'require(mintStatus == MintStatus.AllowList && !paused, "s");'
  says: 'mintAllowList reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  fn: 'mintStatus()(uint8)'
  is: 2
  says: 'mintStatus at the block: mintAllowList is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  file: 'PUMPkins.sol'
  lines: [1628, 1630]
  has: 'function changeMintStatus(MintStatus _status) external onlyOwner { require(_status != MintStatus.PreMint); mintStatus = _status;'
  says: 'the owner can set the state it needs with changeMintStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x4c211448b2c5ce838bf158df0cf8d719e3e34b96'
  fn: 'owner()(address)'
  is: '0xa5823bc070739ccaada3a9ed3215a7ef660ab3f4'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: "who-sends"
  source: "0x4c211448b2c5ce838bf158df0cf8d719e3e34b96"
  file: "PUMPkins.sol"
  line: 1652
  has: "_safeMint(msg.sender, amount);"
  says: "mintAllowList acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x4c211448b2c5ce838bf158df0cf8d719e3e34b96"
  file: "PUMPkins.sol"
  line: 1691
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList is shut at the block (mintStatus() read; PUMPkins.sol:1638); the owner can reopen it with changeMintStatus (line 1628); recovery against the signer, no 1271 selector."
  claims: "b82437efb6e535c4aa40f6dc01916fb99ecba6a6e6348354bf28f288f789042d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "ef86dc2debe1588ff5bbda42e1426b0fffc2cad1a59747a90d465dca20704eae"
related: []
---

## What happens

PUMPkins's mintAllowList checks the ECDSA signature of a signer fixed at deployment and is shut at the block: mintStatus is not in the state mintAllowList needs. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x4c211448b2c5ce838bf158df0cf8d719e3e34b96#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x4c211448b2c5ce838bf158df0cf8d719e3e34b96#code); the verified source has no function that writes it afterwards.
- At the block mintAllowList is shut; the owner can reopen it with [changeMintStatus](https://etherscan.io/address/0x4c211448b2c5ce838bf158df0cf8d719e3e34b96#code).

## Reviewer notes

### Mechanism

verifyAddressSigner (PUMPkins.sol, line 1683) recovers a signer on line 1684 and tests it on line 1684 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 1605 of PUMPkins.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 2 at the block, so mintAllowList reverts (line 1638). The owner, an account without code that has sent transactions, can set the state it needs with changeMintStatus (line 1628); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
