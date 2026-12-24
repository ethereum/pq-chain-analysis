---
id: tokenportal-e2b92ac0-signer-key
format: 2
title: "Aztec token portal gates deposits on two forgeable ECDSA attesters"
status: confirmed
severity: LOW
justification: "Forged attestations only open deposits; withdrawals don't use the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  name: "TokenPortal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1df665c97655b3d35a903788661b9144930258af"
value:
  usd: 740
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a portal that checks attestations with a post-quantum signature."
evidence_level: source
checks:
- id: "aztec"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  line: 40
  has: "Manages L1/L2 token transfers between Ethereum and Aztec"
  says: "the contract bridges tokens between Ethereum and Aztec"
  for:
  - what
- id: "usdc"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "underlying()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the bridged token is USDC"
  for:
  - what
- id: "dep1"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  line: 175
  has: "_validateAttestations(_msgSender(), _amount, _cleanHands, _passport);"
  says: "depositToAztecPublic checks the attestations"
  for:
  - what
  - evidence-1
- id: "dep2"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  line: 204
  has: "_validateAttestations(_depositor, _amount, _cleanHands, _passport);"
  says: "depositToAztecPublicFor checks the attestations"
  for:
  - evidence-1
- id: "dep3"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  line: 230
  has: "_validateAttestations(_msgSender(), _amount, _cleanHands, _passport);"
  says: "depositToAztecPrivate checks the attestations"
  for:
  - evidence-1
- id: "dep4"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  line: 257
  has: "_validateAttestations(_depositor, _amount, _cleanHands, _passport);"
  says: "depositToAztecPrivateFor checks the attestations"
  for:
  - evidence-1
- id: "validate"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  lines: [395, 406]
  has: "revert InvalidPassportSignature();"
  says: "without a valid clean-hands signature, a deposit reverts unless the passport signature matches"
  for:
  - evidence-1
- id: "rec-clean"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  lines: [429, 431]
  has: "return recovered == humanIdAttester;"
  says: "the clean-hands signature is recovered with ECDSA and compared with the stored attester"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "rec-passport"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  lines: [453, 455]
  has: "return recovered == passportSigner;"
  says: "the passport signature is recovered with ECDSA and compared with the stored passport signer"
  for:
  - what
  - evidence-1
- id: "rotate"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  lines: [334, 342]
  has: "function updateAttestationConfig(address _attester, uint256 _circuitId, uint256 _actionId, address _signer) external onlyOwner {"
  says: "the owner replaces both the attester and the passport signer"
  for:
  - evidence-2
  - justification
- id: "owner"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "owner()(address)"
  is: "0x1df665c97655b3d35a903788661b9144930258af"
  says: "the owner that can replace the keys"
  for:
  - evidence-2
  - justification
- id: "attester"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "humanIdAttester()(address)"
  is: "0x848ca7bd8b9b25fc0156def9380ffb9a7916686d"
  says: "the stored clean-hands attester"
  for:
  - notes
- id: "signer"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "passportSigner()(address)"
  is: "0x4b0aa2d64801e9f4170c0e6556f253cdb9fa361f"
  says: "the stored passport signer"
  for:
  - notes
- id: "paused"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "paused()(bool)"
  is: "false"
  says: "the contract is not paused"
  for:
  - notes
- id: "active"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "depositsActive()(bool)"
  is: "true"
  says: "deposits are open"
  for:
  - notes
- id: "payout"
  source: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  file: "src/TokenPortal.sol"
  line: 300
  has: "underlying.safeTransfer(_recipient, amountAfterFee);"
  says: "withdrawals pay users out of the portal's balance"
  for:
  - notes
- id: "deposits-on"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "depositsActive()(bool)"
  is: true
  says: "deposits are open at the block"
  for:
  - notes
- id: "not-paused"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "paused()(bool)"
  is: false
  says: "the portal is not paused"
  for:
  - notes
- id: "held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"]
  is: 739823769
  says: "the portal holds 739.82 USDC"
  for:
  - whose
- id: "fees"
  call: "0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3"
  fn: "collectedFees()(uint256)"
  is: 5477463
  says: "5.48 USDC of it are collected fees, the operator's"
  for:
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateAttestations recovers the attester or passport signer with ECDSA (TokenPortal.sol); deposits are open, withdraw uses the outbox only; owner replaces keys"
  claims: "bd1506a9a5302364128a806d42375c967acce61fd78c862c27d123d3bb643859"
related:
- tokenportal-e2b92ac0-rotate-signer-before-migrating
---

## What happens

This portal moves USDC between Ethereum and Aztec. A deposit needs an ECDSA attestation about the depositor from one of two stored keys. A quantum attacker who derives a key can deposit without a real attestation. Withdrawals don't use these keys.

## Evidence

- [_validateAttestations](https://etherscan.io/address/0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3#code) recovers the attestation's signer with ECDSA and compares it with the stored attester or passport signer.
- The [owner](https://etherscan.io/address/0x1df665c97655b3d35a903788661b9144930258af) can replace both keys, which still sign with ECDSA.

## Reviewer notes

### Mechanism

The four deposit functions call _validateAttestations; either signature passes. withdraw pays against Aztec's outbox message, a separate path. The portal isn't a proxy. Rated LOW (exposure rubric): the check guards only who may deposit.

### Checks

- eth_getCode at block 26,700,000: 19,738 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x1df665c97655b3d35a903788661b9144930258af
- Sourcify for 0xe2b92ac0bd9fb204b29fd367a59a8de9748daff3: verified, name TokenPortal
- value at block 26,700,000: 0.00 ETH + 1 priced token = $740
- Ruled out: a payout on these signatures: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards at the block: depositsActive true and not paused, so the deposit path is live. whose: of 739.82 USDC, 5.48 are collected fees (under 1%), the rest users' bridged deposits.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and whose checked; LOW kept (exposure rubric: nothing can be taken through the check).
