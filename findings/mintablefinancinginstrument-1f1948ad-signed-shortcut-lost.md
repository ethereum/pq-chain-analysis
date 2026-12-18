---
id: mintablefinancinginstrument-1f1948ad-signed-shortcut-lost
format: 2
title: MFI holders lose signed delegation after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder moving to real code loses signed delegation, but can still delegate by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  name: MintableFinancingInstrument
  code: verified
  code_url: https://etherscan.io/address/0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5#code
  copies: 3
  family: 5f17dcda0c283f02cff3ef69fdcfa28a
  upgradeable: 'no'
  admin: '0xc14ae24df080b5fa9894ee262c28d468ca490c45'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to arrange direct delegate calls before moving their accounts to real code.
evidence_level: source
checks:
- id: signed
  source: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  file: '@openzeppelin/contracts@5.7.0/governance/utils/Votes.sol'
  lines:
  - 136
  - 168
  has: _delegate(signer, delegatee);
  says: Signed delegation recovers the holder, checks expiry and nonce, and updates its voting delegation.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  file: '@openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 206
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA uses the recovery precompile and treats an empty recovery as an error.
  for:
  - action
  - justification
  - what
- id: direct
  source: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  file: '@openzeppelin/contracts@5.7.0/governance/utils/Votes.sol'
  lines:
  - 128
  - 131
  has: _delegate(account, delegatee);
  says: The caller delegates without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token
  source: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  file: contract-1696224330.sol
  lines:
  - 12
  - 33
  has: ERC20("Mintable Financing Instrument", "MFI")
  says: MFI inherits ERC20Votes and does not override delegation functions.
  for:
  - what
- id: supply
  call: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: This address has outstanding token supply at the pinned block.
  for:
  - notes
- id: direct-call
  call: '0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5'
  fn: delegate(address)()
  args:
  - '0xc14ae24df080b5fa9894ee262c28d468ca490c45'
  from: '0xc14ae24df080b5fa9894ee262c28d468ca490c45'
  is: []
  says: A direct delegation call succeeds at the pinned block without a signature.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1f1948ad, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MFI has outstanding supply and inherits signed and direct vote delegation through the same state
    update. No global lifecycle gate applies to delegation. PQ-19 INFORMATIONAL depends on holder migration; prepare
    direct delegate calls. No corrections or replay claim.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MFI inherits signed and direct delegation through the same voting update; pinned supply and a successful direct call support the migration-only notice."
  claims: "657f503fa0874bbed0885c28beeda1a1224cf6791056434cd089ae92552984cc"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MFI inherits signed and direct delegation through the same voting update; pinned supply and a successful direct call support the migration-only notice."
  claims: "657f503fa0874bbed0885c28beeda1a1224cf6791056434cd089ae92552984cc"
related: []
---

## What happens

MFI holders delegate voting power through ECDSA signatures or direct calls. Under EIP-8151, holders moving to real code lose delegateBySig but retain delegate. An EIP-7702 delegation keeps the signed path available.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5#code) recovers the holder, checks expiry and nonce, then delegates its votes.
- [delegate](https://etherscan.io/address/0x1f1948ad03c5c1303e98dd836aa27fd71f7133d5#code) changes the caller's delegation without a signature.

## Reviewer notes

### Mechanism

Votes.delegateBySig checks the supplied expiry, recovers the EIP-712 delegation signer, consumes its matching nonce and calls _delegate. ECDSA rejects an empty recovery and recover throws. Under EIP-8151 this rejects the signature after that holder takes real code. Votes.delegate instead uses msg.sender and reaches the same _delegate, which updates the delegate mapping and moves voting checkpoints using the holder's token balance. The concrete contract overrides only _update; it does not restrict either delegation entry. At block 26438999 totalSupply is 1000000000000000000000000000 base units, and a direct delegate eth_call succeeds. No global pause, sale phase or allocation gate applies to delegation; expiry and nonce belong to each submitted signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 fallback: the signed path uses ECDSA.recover with no contract-signature branch.
- Ruled out: Only-signature exit and stored signer rotation: delegation is available directly to each holder; the recovered address is the delegating holder, not a configured operator.
- Ruled out: Unused implementation: the concrete constructor mints tokens and this address reports positive totalSupply; the dossier reports no proxy or delegatecall.
- Ruled out: Later reliance: delegation can already be changed by the holder through delegate, so the notice does not assert an irrevocable voucher or payment.
- Ruled out: No replay evidence is supplied; no activation-day gas failure is claimed. The source calls Solidity ecrecover without an explicit fixed gas budget.
- Ruled out: Priced holdings are not a complete asset inventory; no claim is made that this address holds nothing or about ownership of its held assets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
