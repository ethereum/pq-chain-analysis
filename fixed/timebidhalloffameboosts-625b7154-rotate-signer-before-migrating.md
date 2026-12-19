---
id: timebidhalloffameboosts-625b7154-rotate-signer-before-migrating
format: 2
title: Timebid boost signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Boosts are refused once the signer takes real code; the owner, a live account, can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  name: TimebidHallOfFameBoosts
  code: verified
  code_url: https://etherscan.io/address/0x625b715454779b5241d96a63e2d75ca7d1ec6943#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner replace the signing key with setAuthorizationSigner before that key's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  file: contracts/TimebidHallOfFameBoosts.sol
  line: 127
  has: address recoveredSigner = ECDSA.recoverCalldata(intentDigest(intent), authorization);
  says: the signer of the quote is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  file: contracts/TimebidHallOfFameBoosts.sol
  line: 128
  has: if (recoveredSigner != authorizationSigner) revert InvalidAuthorization(recoveredSigner);
  says: the purchase reverts unless the recovered address is the stored signing key
  for:
  - evidence-1
  - what
- id: stored
  storage: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  slot: '0x3'
  is: '0x000000000000000000000000fb43120c5dfc5130fcb733c7047b0e2e4ba05ef4'
  says: the stored signing key is one account, 0xfB43..5eF4
  for:
  - what
- id: setter
  source: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  file: contracts/TimebidHallOfFameBoosts.sol
  lines:
  - 196
  - 201
  has: function setAuthorizationSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  fn: owner()(address)
  is: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  says: the owner is 0x4d68..437051c
  for:
  - action
  - justification
- id: ownerlive
  nonce: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - action
  - justification
- id: tx
  tx: '0x9cece82a7aa08148a02c7acbe84fbba8f99fdf6faaf2c9da707e8b83bc9fee2a'
  to: '0x625b715454779b5241d96a63e2d75ca7d1ec6943'
  ok: true
  at: 25824967
  says: a real executeBoost call succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-625b7154, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Timebid boost signing key must be replaced before its account takes real code. Timebid''s boost contract
    executes a purchase when a stored signing key has signed the quote with ECDSA. If that key''s account takes
    real code, its signatures are refused until the owner replaces the key; an EIP-7702 delegation keeps working.
    Have the owner replace the signing key with setAuthorizationSigner before that key''s account takes real INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Timebid's boost contract executes a purchase when a stored signing key has signed the quote with ECDSA. If that key's account takes real code, its signatures are refused until the owner replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- [executeBoost](https://etherscan.io/address/0x625b715454779b5241d96a63e2d75ca7d1ec6943#code) recovers the signer with ECDSA and compares it to the stored key.
- [A purchase](https://etherscan.io/tx/0x9cece82a7aa08148a02c7acbe84fbba8f99fdf6faaf2c9da707e8b83bc9fee2a) went through this check.

## Reviewer notes

### Mechanism

executeBoost (lines 106-144) requires msg.sender to be the buyer, checks the revenue split, deadline, intent id and position nonce, then recovers the signer of the EIP-712 digest with ECDSA.recoverCalldata and reverts unless it equals authorizationSigner (lines 127-128). Only then it moves the buyer's USDT with transferFrom. authorizationSigner is storage slot 3, read at the block as 0xfB43..5eF4, an account with no code. setAuthorizationSigner (lines 196-201) replaces it and is callable only by the immutable owner (line 47), which is an account with no code that has sent 8 transactions. The contract is not paused and holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the contract imports ECDSA only, no SignatureChecker (lines 4-9), and executeBoost recovers with ecrecover alone (line 127).
- Ruled out: A direct path without a signature: executeBoost is the only function that moves buyers' USDT, and it always needs the signature.
- Ruled out: Fails by itself under the change: ECDSA.recoverCalldata gives the precompile all gas, no fixed amount; no replay in the dossier.
- Ruled out: Who holds the signing key is not shown (the code calls the purchase server-authorized), so the action goes to the owner who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
