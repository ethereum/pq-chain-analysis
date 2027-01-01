---
id: masterchefmasatoshijuniorx-34679816-fixed-signer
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
  address: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  name: MasterchefMasatoshiJuniorX
  code: verified
  code_url: https://etherscan.io/address/0x346798165f4c4c128a0ea304bc112f6db752b1ba#code
  copies: 13
  family: '1a5604b55d808eeeb79cb8a21a6363d1'
  upgradeable: 'no'
  admin: '0x88d7f951554211b131c8f1a8e8cf907754a676c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 138
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  file: contracts/MasterchefMasatoshiJuniorX.sol
  line: 62
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  file: 'contracts/MasterchefMasatoshiJuniorX.sol'
  line: 100
  has: 'require(mintStatus == MintStatus.AllowList && !paused, "s");'
  says: 'mintAllowList, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  fn: 'mintStatus()(uint8)'
  is: 0
  says: 'At the block mintStatus() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  file: 'contracts/MasterchefMasatoshiJuniorX.sol'
  lines:
  - 87
  - 92
  has: 'function changeMintStatus(MintStatus _status) external onlyOwner {'
  says: 'The owner can set the allowlist stage with changeMintStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x346798165f4c4c128a0ea304bc112f6db752b1ba'
  fn: 'owner()(address)'
  is: '0x88d7f951554211b131c8f1a8e8cf907754a676c1'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x346798165f4c4c128a0ea304bc112f6db752b1ba"
  file: "contracts/MasterchefMasatoshiJuniorX.sol"
  line: 114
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(mintStatus == MintStatus.AllowList && !paused, \"s\");') that fails at the block ( fn: 'mintStatus()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function changeMintStatus(MintStatus _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "d63706f1df326c9d38e794c0b949d066422ef2a5a7e907c0c930ea53d746e77b"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "06daaa67db76309b209217800e4757dc802aa93d6ad9836b9e297cdd3cca306a"
related: []
---

## What happens

MasterchefMasatoshiJuniorX checks the signer's ECDSA signature for allowlist mints, but the mint has not started. The owner can set the allowlist stage; then a signer that takes real code breaks allowlist mints. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x346798165f4c4c128a0ea304bc112f6db752b1ba#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x346798165f4c4c128a0ea304bc112f6db752b1ba#code) and nothing rewrites it; the allowlist stage is not on, and the owner can set it with changeMintStatus.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/MasterchefMasatoshiJuniorX.sol, line 137) recovers a signer on line 138 and tests it on line 138 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 62 of contracts/MasterchefMasatoshiJuniorX.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStatus() is 0, PreMint, so mintAllowList, the signed entry, reverts at line 100. The owner, an account without code that has sent transactions, can set the allowlist stage with changeMintStatus (line 87); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
