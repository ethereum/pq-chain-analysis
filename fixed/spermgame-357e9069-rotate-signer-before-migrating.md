---
id: spermgame-357e9069-rotate-signer-before-migrating
format: 2
title: SpermGame refuses its operator's signatures once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if the operator moves to real code; the owner can set a new operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  name: SpermGame
  code: verified
  code_url: https://etherscan.io/address/0x357e9069e427fbc9cf145cc4706013adc3fef16d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setOperatorAddress with a new key before the operator's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  file: contracts/SpermGame.sol
  line: 96
  has: return signedHash.recover(signature) == operatorAddress;
  says: the signature is recovered with ECDSA and compared with the stored operator address
  for:
  - evidence-1
  - justification
  - what
- id: allowlist
  source: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  file: contracts/SpermGame.sol
  line: 102
  has: require(isValidSignature(msgHash, signature), "Invalid signature");
  says: the allowlist mint requires a valid operator signature
  for:
  - what
- id: devmint
  source: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  file: contracts/SpermGame.sol
  line: 109
  has: require(isValidSignature(msgHash, signature), "Invalid signature");
  says: the dev mint requires a valid operator signature
  for:
  - what
- id: medal
  source: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  file: contracts/SpermGame.sol
  line: 115
  has: require(isValidSignature(msgHash, signature), "Invalid signature");
  says: a medal claim requires a valid operator signature
  for:
  - what
- id: rotate
  source: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  file: contracts/SpermGame.sol
  lines:
  - 136
  - 138
  has: function setOperatorAddress(address _address) external onlyOwner {
  says: the owner can replace the operator address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  fn: owner()(address)
  is: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  says: the owner is an address whose key can call the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  storage: '0x357e9069e427fbc9cf145cc4706013adc3fef16d'
  slot: '0xd'
  is: '0x000000000000000000000d7e6b95616fa91844737b344b6d283ea73819570000'
  says: the operator address, packed after the two flags, is the same account as the owner; both flags are false
  for:
  - action
  - what
- id: opcode
  code: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  is: empty
  says: the operator account has no code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-357e9069, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SpermGame refuses its operator''s signatures once that account takes real code. SpermGame''s allowlist
    mints, dev mints and medal claims need a signature from one stored operator key. The owner, the same account,
    can replace it with setOperatorAddress. If that account takes real code, its signatures stop counting; an EIP-7702
    delegation keeps working. Call setOperatorAddress with a new key before the operator''s account takes real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

SpermGame's allowlist mints, dev mints and medal claims need a signature from one stored operator key. The owner, the same account, can replace it with setOperatorAddress. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x357e9069e427fbc9cf145cc4706013adc3fef16d#code) recovers the signer with ECDSA and compares it with the stored operator address.
- [setOperatorAddress](https://etherscan.io/address/0x357e9069e427fbc9cf145cc4706013adc3fef16d#code) lets the owner replace the operator.

## Reviewer notes

### Mechanism

allowlistMint (line 57), devMint (68) and claimMedal (78) call verifyAllowlistMint, verifyDevMint and verifyTokenInFallopianPool, which call isValidSignature (lines 94-97): it hashes the message and requires signedHash.recover(signature) == operatorAddress, with no ERC-1271 path. operatorAddress is set to the deployer in the constructor and replaced by setOperatorAddress (lines 136-138), onlyOwner. At the block the operator and the owner are the same account, 0x0d7e...1957, an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: isValidSignature has none (lines 94-97).
- Ruled out: a direct path: mint needs no signature but publicMintAllowed is false at the block (the owner can toggle it); allowlistMint, devMint and claimMedal have no unsigned path.
- Ruled out: signatures already issued to allowlisted buyers would also stop counting after a migration, but the owner can already void them by setOperatorAddress without migrating, so this stays a notice.
- Ruled out: a fault that breaks by itself: nothing in the code depends on gas or on the account's code, so nothing fails unless the operator migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
