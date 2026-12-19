---
id: payments-d554667d-rotate-signer-before-migrating
format: 2
title: Payments signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  name: Payments
  code: verified
  code_url: https://etherscan.io/address/0xd554667df18b0f6bfe9de0ac168038b76632cafc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc5e10afd9d9180a32b4635991346b56d95c1960'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  file: Payments.sol
  line: 14
  has: contract Payments is Ownable {
  says: the contract declaration
  for:
  - name
- id: recover
  source: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  file: Payments.sol
  has: return ecrecover(hash, v, r, s) == signerAddress;
  says: the whole signature check recovers with ecrecover and compares the result with the stored signer
  lines:
  - 70
  - 79
  for:
  - evidence-1
  - justification
  - what
- id: pay1
  source: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  file: Payments.sol
  line: 30
  has: isValidSignature(
  says: payERC20 requires the signature check
  for:
  - what
- id: pay2
  source: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  file: Payments.sol
  line: 42
  has: isValidSignature(
  says: payETH requires the signature check
  for:
  - what
- id: setter
  source: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  file: Payments.sol
  line: 58
  has: function setSigner(address signer) external onlyOwner {
  says: the signer setter is owner-only
  for:
  - action
  - what
- id: signer-slot
  storage: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  slot: '0x4'
  is: '0x000000000000000000000000466864bb9bbdb46f67d285b82eb229a7c6c4e6a0'
  says: the stored signer slot holds this account
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x466864bb9bbdb46f67d285b82eb229a7c6c4e6a0'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x466864bb9bbdb46f67d285b82eb229a7c6c4e6a0'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: rotate-guard
  call: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  fn: setSigner(address)
  args:
  - '0x466864bb9bbdb46f67d285b82eb229a7c6c4e6a0'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot replace the signer
  for:
  - action
  - justification
  - what
- id: rotate-ok
  call: '0xd554667df18b0f6bfe9de0ac168038b76632cafc'
  data: '0x6c19e783000000000000000000000000466864bb9bbdb46f67d285b82eb229a7c6c4e6a0'
  from: '0xbc5e10afd9d9180a32b4635991346b56d95c1960'
  reverts: false
  says: the same call from the owner passes
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd554667d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer''s account takes real code; the owner can replace
    the signer first.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Payments.sol:70-79 compares ecrecover with signerAddress (slot 4 = signer, no code, nonce 0); setSigner is onlyOwner and the owner call passes at the block."
  claims: "861aabc0a34a014726cf0fb46aa2106c628509a402e8bcdd3356dfc9ab41f21c"
related: []
---

## What happens

Payments accepts a payment signature only if ecrecover returns the stored signer, which the owner can replace. The signer account has no code and has sent no transaction at the block.

## Evidence

- [Payments source](https://etherscan.io/address/0xd554667df18b0f6bfe9de0ac168038b76632cafc#code) compares the ecrecover result with the stored signer.
- [The stored signer](https://etherscan.io/address/0x466864bb9bbdb46f67d285b82eb229a7c6c4e6a0) is an account with no code.

## Reviewer notes

### Mechanism

pay1 and pay2 call the signature check, which compares ecrecover with the stored signer (recover, signer-slot); setter and rotate-guard show who can replace it; rotate-ok shows the owner can.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the whole signature check (recover) holds one ecrecover compare and no other branch.
- Ruled out: Proxy: the dossier facts read upgradeable no and no implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
