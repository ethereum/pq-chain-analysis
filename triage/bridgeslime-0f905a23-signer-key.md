---
id: bridgeslime-0f905a23-signer-key
format: 2
title: "BridgeSlime pays claims on one oracle's ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key claims the tokens held; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0f905a23c916642fff85fb8d0f874b3e2ba5be37"
  name: "BridgeSlime"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f905a23c916642fff85fb8d0f874b3e2ba5be37#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xb95fd2042d75ded4fca1223d6ca552e59f92306b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x0f905a23c916642fff85fb8d0f874b3e2ba5be37"
  file: "contracts/BridgeSlime.sol"
  line: 103
  has: "if (data.toEthSignedMessageHash().recover(signature) != oracleAddress) {"
  says: "claim recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x0f905a23c916642fff85fb8d0f874b3e2ba5be37"
  file: "contracts/BridgeSlime.sol"
  line: 167
  has: "function setOracleAddress"
  says: "setOracleAddress changes the signer"
  for:
  - evidence-2
  - justification
  - action
- id: "signer"
  call: "0x0f905a23c916642fff85fb8d0f874b3e2ba5be37"
  fn: "oracleAddress()(address)"
  is: "0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63"
  says: "The signer it keeps in storage is 0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63 at the block"
  for:
  - what
- id: "pays"
  source: "0x0f905a23c916642fff85fb8d0f874b3e2ba5be37"
  file: "contracts/BridgeSlime.sol"
  line: 108
  has: "transfer(recipient, finalAmount)"
  says: "after the check claim pays the recipient"
  for:
  - what
- id: "owner-now"
  call: "0x0f905a23c916642fff85fb8d0f874b3e2ba5be37"
  fn: "owner()(address)"
  is: "0xb95fd2042d75ded4fca1223d6ca552e59f92306b"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgeslime-0f905a23-rotate-signer-before-migrating
---

## What happens

This bridge pays tokens to a recipient who brings a claim that one stored oracle key has signed with ECDSA. A quantum attacker who derives that key can claim every token the bridge holds.

## Evidence

- [claim](https://etherscan.io/address/0x0f905a23c916642fff85fb8d0f874b3e2ba5be37#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setOracleAddress](https://etherscan.io/address/0x0f905a23c916642fff85fb8d0f874b3e2ba5be37#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

claim (contracts/BridgeSlime.sol, line 93) recovers a signer on line 103 and tests it on line 103 against the signer it keeps in storage (oracleAddress() returns 0xecd0a0ea653be5c1f9936c3bcf06c7045b820a63). Neither isValidSignature selector is in the code, so that account is never asked. setOracleAddress (contracts/BridgeSlime.sol, line 167) writes it. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 4,803 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xb95fd2042d75ded4fca1223d6ca552e59f92306b
- Sourcify for 0x0f905a23c916642fff85fb8d0f874b3e2ba5be37: verified, name BridgeSlime
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
