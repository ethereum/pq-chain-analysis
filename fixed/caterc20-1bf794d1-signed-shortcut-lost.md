---
id: caterc20-1bf794d1-signed-shortcut-lost
format: 2
title: Silver token owner's signed bridge settings stop if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way is lost, and only if the owner moves its account to real code; the owner's direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  name: CATERC20
  code: verified
  code_url: https://etherscan.io/address/0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba#code
  copies: 5
  family: 52cb6e8f74a33018cf6226ef0f45f8aa
  upgradeable: 'no'
  admin: '0xcb0ec6e20e50760b53323dc785dd3bf787bb88b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Make the three bridge setters from the owner directly, or hand ownership over, before the owner account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  file: CATERC20.sol
  line: 1563
  has: address recovered = ecrecover(message, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  file: CATERC20.sol
  line: 1591
  has: verifySignature(encodedHashData, signatureArguments.signature, owner()),
  says: the recovered address must be the owner
  for:
  - evidence-1
  - what
- id: direct
  source: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  file: CATERC20.sol
  line: 1575
  has: if (_msgSender() == owner()) {
  says: the owner passes the modifier with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: custodian
  source: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  file: CATERC20.sol
  line: 1583
  has: require(signatureArguments.custodian == _msgSender(), "custodian can call only");
  says: the signed path is called by the custodian named in the arguments
  for:
  - what
- id: fns
  source: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  file: CATERC20.sol
  lines:
  - 1599
  - 1622
  has: onlyOwnerOrOwnerSignature(signatureArguments)
  says: registerChain, registerChains and updateFinality use this modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  file: CATERC20.sol
  line: 958
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another account
  for:
  - action
- id: owner
  call: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  fn: owner()(address)
  is: '0xcB0Ec6E20E50760b53323DC785Dd3bf787Bb88b6'
  says: the owner at the block
  for:
  - what
- id: no-1271
  bytecode: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply-now
  call: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the supply at the block is 1,000 tokens
  for:
  - what
- id: supply-earlier
  call: '0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba'
  fn: totalSupply()(uint256)
  at: 24700000
  is: '1000000000000000000000'
  says: 'the same supply at block 24,700,000: nothing minted or burned in between'
  for:
  - what
- id: owner-delegated-now
  code: '0xcb0ec6e20e50760b53323dc785dd3bf787bb88b6'
  is: delegation
  says: the owner account holds an EIP-7702 delegation at the block
  for:
  - what
- id: owner-nonce-now
  nonce: '0xcb0ec6e20e50760b53323dc785dd3bf787bb88b6'
  min: 35
  says: the owner is a live account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bf794d1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: idle: the card does not say the token is dormant: supply 1e21 (its cap) is the same at blocks
    24,700,000 and 26,438,999; add the checks supply-earlier and supply-now and a sentence; key-state: owner is
    already an EIP-7702 delegated account at the block (check owner-delegated-now); What happens should say so,
    since a delegation keeps recovering (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Silver token owner''s signed bridge settings stop if its account takes real code. The owner sets
    bridge chains and finality directly, or signs for a custodian. ECDSA recovery is compared with the owner. If
    the owner''s account takes real code, the signed path stops; direct calls stay. The owner already holds a 7702
    delegation, which works. Supply is unchanged since block 24.7M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: disagree. Moved from the row''s PQ-17 to PQ-19: the owner can do the same
    acts directly.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature ecrecover must equal owner() (CATERC20.sol:1563,1591); owner direct call at line 1575 remains; no isValidSignature; checks ok."
  claims: "da85ff626d7baea267c5d9fb751bc9fa98e12adddabb7a09d74ee0a5546acb84"
related: []
---

## What happens

The owner sets bridge chains and finality directly, or signs for a custodian. ECDSA recovery is compared with the owner. If the owner's account takes real code, the signed path stops; direct calls stay. The owner already holds a 7702 delegation, which works. Supply is unchanged since block 24.7M.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba#code) recovers the signer with ECDSA; the code never asks the owner's account.
- [onlyOwnerOrOwnerSignature](https://etherscan.io/address/0x1bf794d1f9e58cc631c7d63e64029ee9da6dc3ba#code) lets the owner call directly with no signature.

## Reviewer notes

### Mechanism

CATERC20Governance (CATERC20.sol): registerChain, registerChains and updateFinality use onlyOwnerOrOwnerSignature (lines 1572-1597). If the caller is the owner (line 1575) the body runs with no signature. Otherwise the caller must be the custodian named in the arguments (line 1583), the signature is not reused, and verifySignature (line 1563) recovers the signer with ecrecover and requires it to equal owner() (line 1591). The signed path therefore only lets a custodian act for the owner; the owner can do the same by calling directly. No isValidSignature selector is in the code. At the block the owner is an account holding an EIP-7702 delegation, which EIP-8151 still recovers; it takes real code only if the owner replaces that delegation. transferOwnership (line 958) hands the role to another account.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for an owner with code: neither isValidSignature selector is in the code and verifySignature has no such branch.
- Ruled out: PQ-17 (a stored key that must be rotated): the owner can do the same acts by a direct call, so a migrated owner loses only the signed way.
- Ruled out: other recoveries: the only ecrecover in the source is in verifySignature, used only by the modifier of these three functions.
- Ruled out: the token's activity or value: no claim made; the dossier shows no calls to this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
