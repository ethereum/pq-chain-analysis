---
id: biconomytokenpaymaster-00000f73-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only its stored signer's signature"
status: confirmed
severity: INFORMATIONAL
justification: "A stored signer key validates sponsorship; if it takes real code, sponsorship stops until the owner replaces it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x00000f7365ca6c59a2c93719ad53d567ed49c14c"
  name: "BiconomyTokenPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000f7365ca6c59a2c93719ad53d567ed49c14c#code
  proxy_of: 
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x129443ca2a9dec2020808a2868b38dda457eacc7"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Replace the verifying signer with setVerifyingSigner before the signer's account takes real code."
evidence_level: source
checks:
- id: ecdsa
  source: "0x00000f7365ca6c59a2c93719ad53d567ed49c14c"
  file: "contracts/token/BiconomyTokenPaymaster.sol"
  line: 486
  has: "if (verifyingSigner != _hash.recover(signature)) {"
  says: "a signature that does not recover the stored signer fails validation"
  for: [evidence-1, justification, what]
- id: setter
  source: "0x00000f7365ca6c59a2c93719ad53d567ed49c14c"
  file: "contracts/token/BiconomyTokenPaymaster.sol"
  line: 158
  has: ") external payable onlyOwner {"
  says: "setVerifyingSigner is restricted to the owner"
  for: [action, justification, what]
- id: signer
  call: "0x00000f7365ca6c59a2c93719ad53d567ed49c14c"
  data: "0x23d9ac9b"
  is: "0x000000000000000000000000c6dab8652e5e9749523ba948f42d5944584e4e73"
  says: "verifyingSigner() returns the stored signer at the block"
  for: [what, evidence-2]
- id: owner
  call: "0x00000f7365ca6c59a2c93719ad53d567ed49c14c"
  data: "0x8da5cb5b"
  is: "0x000000000000000000000000129443ca2a9dec2020808a2868b38dda457eacc7"
  says: "owner() returns the owner at the block"
  for: [action, justification, what]
- id: signer-code
  code: "0xc6dab8652e5e9749523ba948f42d5944584e4e73"
  is: "empty"
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the users it sponsors lose while the signer is unusable, and the owner restores it alone: setVerifyingSigner (BiconomyTokenPaymaster.sol lines 156-158) is onlyOwner, a direct call behind a plain caller check, which #3728 counts as coverage (#3805 ruling)."
related: []
---

## What happens

An ERC-4337 token paymaster: _validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the stored verifying signer. If that signer's account takes real code, sponsorship stops until the owner replaces the signer.

## Evidence

- [BiconomyTokenPaymaster.sol](https://etherscan.io/address/0x00000f7365ca6c59a2c93719ad53d567ed49c14c#code) compares the stored signer with the recovered address (line 486).
- verifyingSigner() returns [0xc6da…4e73](https://etherscan.io/address/0xc6dab8652e5e9749523ba948f42d5944584e4e73) at the block; the owner-only setVerifyingSigner replaces it.
- [The signer account](https://etherscan.io/address/0xc6dab8652e5e9749523ba948f42d5944584e4e73) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

BiconomyTokenPaymaster._validatePaymasterUserOp (contracts/token/BiconomyTokenPaymaster.sol, line 486) recovers the paymaster signature with ECDSA and refuses it unless it equals verifyingSigner. setVerifyingSigner (lines 156-158) is onlyOwner and lets the owner replace that key. Under EIP-8151 the recovery returns no address once the signer's account has real code, so sponsorship stops until the owner replaces the signer. The owner sends that replacement itself, by a direct call, before or after the signer migrates.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: covered by the amended EIP-8151, moved to fixed/.
