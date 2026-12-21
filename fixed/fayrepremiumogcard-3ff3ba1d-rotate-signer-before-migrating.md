---
id: fayrepremiumogcard-3ff3ba1d-rotate-signer-before-migrating
format: 2
title: Fayre OG card validators must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Cross-chain claims stop when a validator moves to real code; the owner can replace that validator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d'
  name: FayrePremiumOGCard
  code: verified
  code_url: https://etherscan.io/address/0x352a5b86caea50d6740dc1e13646dbcb073c4724#code
  proxy_of: '0x352a5b86caea50d6740dc1e13646dbcb073c4724'
  copies: 1
  upgradeable: 'yes'
  admin: '0x447321a94c77882415b36870bf344b5f3b115015'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a validator with setAddressAsValidator and unsetAddressAsValidator before that validator moves its
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x352a5b86caea50d6740dc1e13646dbcb073c4724'
  file: contracts/FayreMembershipCard721.sol
  line: 198
  has: if (isValidator[ecrecover(generatedHash, v[i], r[i], s[i])])
  says: each signature is recovered with ECDSA and counts only if the signer is a stored validator
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x352a5b86caea50d6740dc1e13646dbcb073c4724'
  file: contracts/FayreMembershipCard721.sol
  line: 201
  has: require(validationChecks >= validationChecksRequired, "Not enough validation checks");
  says: the claim needs validationChecksRequired validator signatures
  for:
  - evidence-1
  - what
- id: required
  call: '0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d'
  fn: validationChecksRequired()(uint256)
  args: []
  is: '1'
  says: one validator signature is required at the block
  for:
  - evidence-1
  - what
- id: setval
  source: '0x352a5b86caea50d6740dc1e13646dbcb073c4724'
  file: contracts/FayreMembershipCard721.sol
  lines:
  - 96
  - 98
  has: function setAddressAsValidator(address validatorAddress) external onlyOwner {
  says: the owner adds a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unsetval
  source: '0x352a5b86caea50d6740dc1e13646dbcb073c4724'
  file: contracts/FayreMembershipCard721.sol
  lines:
  - 100
  - 102
  has: function unsetAddressAsValidator(address validatorAddress) external onlyOwner {
  says: the owner removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d'
  fn: owner()(address)
  args: []
  is: '0xa6cb1a2f7b6431aae9b0ba5df0c89a1111972a10'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xa6cb1a2f7b6431aae9b0ba5df0c89a1111972a10'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xa6cb1a2f7b6431aae9b0ba5df0c89a1111972a10'
  min: 131
  says: the owner has sent transactions; it is a live key
  for:
  - action
  - justification
- id: supply
  call: '0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no card exists at the block
  for:
  - what
- id: nextid
  storage: '0x3ff3ba1df3f6cbcfc7ecf387452a237d495c3f6d'
  slot: '0x13a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: '_currentTokenId (slot 314) is 0: no card was ever minted or claimed'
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
- who: r-3ff3ba1d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FayrePremiumOGCard proxy (implementation 0x352a5b86, added in review): multichainClaim counts
    a signature only if ecrecover gives a stored validator (line 198), and one is required. The owner, a live account
    without code, can set and unset validators. A migration notice: INFORMATIONAL (the row came in at LOW), impact
    liveness. Nothing has been minted. Which validators are set cannot be read (setting one emits no event), so
    the card does not say any is, and it stays a candidate with that question. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: multichainClaim (FayreMembershipCard721.sol:198,201) counts ecrecover signers in isValidator; onlyOwner setters (96-102) replace them; live EOA owner (131 txs); no ERC-1271 path; required=1."
  claims: "0f93e92af4aff88dcd80e0c89d55eecd6d7af42dfdc6e74fb81ebe7450652004"
related: []
---

## What happens

This membership card NFT mints a card from another chain when enough validators, a set the owner keeps, sign the claim with ECDSA. A validator that moves its account to real code stops counting; an EIP-7702 delegation keeps working. No card exists at the block.

## Evidence

- [multichainClaim](https://etherscan.io/address/0x352a5b86caea50d6740dc1e13646dbcb073c4724#code) counts each signature whose ECDSA signer is a stored validator and needs validationChecksRequired of them (1 at the block).
- [setAddressAsValidator](https://etherscan.io/address/0x352a5b86caea50d6740dc1e13646dbcb073c4724#code) lets the owner add or remove validators.

## Reviewer notes

### Mechanism

The proxy delegates to FayrePremiumOGCard (FayreMembershipCard721). multichainClaim (lines 192-224) hashes the claim data as an eth_sign message, calls ecrecover for each (v, r, s) and counts it when isValidator[signer] is true; it requires validationChecksRequired (1 at the block) and an unprocessed hash, then mints a card with the claimed volume data. isValidator is written only by setAddressAsValidator and unsetAddressAsValidator (lines 96-102), both onlyOwner; the owner at the block is an account with no code and 131 transactions. Under EIP-8151 a validator whose account has real code recovers nothing, so its signature stops counting until the owner adds a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: multichainClaim has none (lines 192-201).
- Ruled out: a direct path to the same act: mint (lines 133-180) sells a card for ETH or a free mint, but does not carry the claimed card data; nothing else writes a claimed card.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: an unused address: the proxy holds its own initialized state (owner, oracle feed, treasury, supply cap 50), so the code is in use here even though no card has been minted yet (slot 314, _currentTokenId, is 0; layout matched by slots 303, 308 and 313).

### Questions

- Which addresses are validators at the block: setAddressAsValidator emits no event, and the owner, treasury and proxy admin are not validators; the set may be empty, in which case no claim can pass until the owner adds one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
