---
id: diginationtokenclaim-ec25daf2-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop for a signer whose account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec25daf2495a1484d8e3d71a11ad80a7bcdeb5e4'
  name: DigiNationTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x095e64125eb15ccda3c27282cda17f841fc1c7a5#code
  proxy_of: '0x095e64125eb15ccda3c27282cda17f841fc1c7a5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5c2c7658ab5120f27ae0b3302e49562d51ec9716'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored claim signer with setMsgSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x095e64125eb15ccda3c27282cda17f841fc1c7a5'
  file: contracts/DigiNationTokenClaim.sol
  line: 12
  has: contract DigiNationTokenClaim is
  says: the implementation's contract name
  for:
  - name
- id: impl
  storage: '0xec25daf2495a1484d8e3d71a11ad80a7bcdeb5e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000095e64125eb15ccda3c27282cda17f841fc1c7a5'
  says: the proxy's implementation slot names the implementation
  for:
  - proxy_of
- id: admin
  storage: '0xec25daf2495a1484d8e3d71a11ad80a7bcdeb5e4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000005c2c7658ab5120f27ae0b3302e49562d51ec9716'
  says: the proxy's admin slot holds the admin
  for:
  - admin
  - upgradeable
- id: ecdsa
  source: '0x095e64125eb15ccda3c27282cda17f841fc1c7a5'
  file: contracts/DigiNationTokenClaim.sol
  line: 63
  has: require(message.recover(sig) == _msgSigner
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x095e64125eb15ccda3c27282cda17f841fc1c7a5'
  file: contracts/DigiNationTokenClaim.sol
  lines:
  - 55
  - 79
  has: function claim(
  says: the whole claim function
  for:
  - evidence-1
  - what
- id: setter
  source: '0x095e64125eb15ccda3c27282cda17f841fc1c7a5'
  file: contracts/DigiNationTokenClaim.sol
  lines:
  - 44
  - 49
  has: function setMsgSigner(address newMsgSigner) public onlyOwner
  says: setMsgSigner replaces the signer and only the owner may call it
  for:
  - action
  - justification
- id: owner
  call: '0xec25daf2495a1484d8e3d71a11ad80a7bcdeb5e4'
  fn: owner()(address)
  is: '0x3DbF55DfFc10aE14ee0467394ca00Ad970793AB5'
  says: the owner read through the proxy
  for:
  - action
  - justification
- id: signer
  call: '0xec25daf2495a1484d8e3d71a11ad80a7bcdeb5e4'
  fn: _msgSigner()(address)
  is: '0x0459a981E33Ea4f1E4713D35995da6c426C7c917'
  says: the stored signer read through the proxy
  for:
  - what
- id: sigcode
  code: '0x0459a981e33ea4f1e4713d35995da6c426c7c917'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signonce
  nonce: '0x0459a981e33ea4f1e4713d35995da6c426c7c917'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: no1271
  selector: '0x095e64125eb15ccda3c27282cda17f841fc1c7a5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no isValidSignature function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xec25daf2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims stop for a signer whose account takes real code; the owner can replace
    the signer first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim() (DigiNationTokenClaim.sol:55-79) requires message.recover(sig) == _msgSigner; setMsgSigner is onlyOwner (l.44); signer read has no code, nonce 0; no guard closes claim."
  claims: "2caf12e1ae7a23aea3566ab04f2a4f2a963cf60bc82804bca02b6c54516fa3e1"
related: []
---

## What happens

The claim function recovers a signature with ECDSA and requires it to match the stored signer. The stored signer reads as an account with no code that has sent no transaction. A signer whose account takes real code would stop being accepted.

## Evidence

- [claim](https://etherscan.io/address/0x095e64125eb15ccda3c27282cda17f841fc1c7a5#code) compares the recovered address with the stored signer.

## Reviewer notes

### Mechanism

ecdsa and claim: claim hashes the caller, token, amount and nonce and requires the ECDSA recovery to equal the stored signer. setter: setMsgSigner is guarded by onlyOwner; owner shows the owner read at the block. signer, sigcode and signonce show the current signer and its account state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 shows the implementation has no isValidSignature selector, so no signer with code is asked through ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
