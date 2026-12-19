---
id: fundwithsharelockflashloanswhitelisting-95a801b7-rotate-signer-before-migrating
format: 2
title: Swaap fund's whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace it or turn the whitelist
  off first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  name: FundWithShareLockFlashLoansWhitelisting
  project: swaap
  code: verified
  code_url: https://etherscan.io/address/0x95a801b7f33fdd6e2333df18876677e5510559d7#code
  copies: 2
  family: 86b69f4f49e5f97bf83d0f958c15760c
  admin: '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the automation signer with setAutomationActions before its account moves to real code, if the whitelist
  is on.
evidence_level: source
checks:
- id: recover
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/permutations/FundWithShareLockFlashLoansWhitelisting.sol
  line: 204
  has: address signer = ECDSA.recover(digest, signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/permutations/FundWithShareLockFlashLoansWhitelisting.sol
  line: 206
  has: if (signer != automationActions && signer != owner()) revert Fund__InvalidSignature();
  says: only the stored automation address or the owner is accepted
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/permutations/FundWithShareLockFlashLoansWhitelisting.sol
  line: 195
  has: if (isWhitelistEnabled) {
  says: the signature is checked only while the whitelist is on
  for:
  - what
- id: blocked
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/permutations/FundWithShareLockFlashLoansWhitelisting.sol
  line: 142
  has: if (isWhitelistEnabled) revert Fund__WhitelistEnabled();
  says: plain deposit reverts while the whitelist is on and works while it is off
  for:
  - what
- id: enable
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/permutations/FundWithShareLockFlashLoansWhitelisting.sol
  lines:
  - 213
  - 216
  has: function enableWhitelist() external onlyOwner
  says: the owner can turn the whitelist on
  for:
  - evidence-2
  - what
- id: disable
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/permutations/FundWithShareLockFlashLoansWhitelisting.sol
  lines:
  - 221
  - 224
  has: function disableWhitelist() external onlyOwner
  says: the owner can turn the whitelist off
  for:
  - evidence-2
  - justification
- id: setter
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/Fund.sol
  lines:
  - 1225
  - 1229
  has: automationActions = _expectedAutomationActions;
  says: setAutomationActions, owner only, replaces the automation address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: regcheck
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/Fund.sol
  line: 1501
  has: if (registry.getAddress(_registryId) != _expected) revert Fund__ExpectedAddressDoesNotMatchActual();
  says: the new automation address must be one listed in the fund's registry
  for:
  - action
  - evidence-2
- id: wl-off
  call: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  fn: isWhitelistEnabled()(bool)
  is: 'false'
  says: the whitelist is off at the block
  for:
  - what
- id: auto
  call: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  fn: automationActions()(address)
  is: '0xD867eD47B3Dd915Dd4f82E1876a66e4642f858a0'
  says: the automation address that can sign whitelist permissions
  for:
  - action
- id: auto-eoa
  code: '0xd867ed47b3dd915dd4f82e1876a66e4642f858a0'
  is: empty
  says: the automation address has no code at the block
  for:
  - what
- id: owner
  call: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  fn: owner()(address)
  is: '0xD6Ff6aBb93EF058A474769f0d05C7fEF440920F8'
  says: the fund's owner
  for:
  - evidence-2
- id: owner-threshold
  call: '0xd6ff6abb93ef058a474769f0d05c7fef440920f8'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner is a Safe that needs 4 signatures
  for:
  - evidence-2
- id: team
  source: '0x95a801b7f33fdd6e2333df18876677e5510559d7'
  file: src/base/Fund.sol
  line: 44
  has: '@title Swaap Fund'
  says: the verified source names the contract a Swaap Fund
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95a801b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The Swaap USDC Fund 0x95a801b7 (project from the @title Swaap Fund line
    of the verified Fund.sol) takes deposits, when its whitelist is on, only with an ECDSA signature that recovers
    to its stored automation address (a live code-less key, 46 transactions) or its owner, with no ERC-1271 path:
    PQ-17 migration notice, INFORMATIONAL. The owner, a 4-of-n Safe that also owns the fund''s registry, can list
    and set a new automation address with setAutomationActions. The whitelist is off at the block but the owner
    can turn it back on; the fund is not shut down or paused. whose is empty. The share token''s permit is a separate
    issue, added as its own row by reader-51. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyWhitelistSignature (Whitelisting.sol:194-208) ECDSA-recovers and accepts only automationActions or owner; owner can rotate (Fund.sol:1225) or toggle whitelist; node reads match"
  claims: "f41c81b38781eed6fd68b22e17e2f67a2964778ac61c8c64660791c90ad62b82"
related: []
---

## What happens

With its whitelist on, this fund takes deposits only with an ECDSA signature from its automation address or owner. The whitelist is off at this block. If it is turned on and the signer moves to real code, whitelisted deposits stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x95a801b7f33fdd6e2333df18876677e5510559d7#code) recovers the whitelist signature with ECDSA and accepts only the automation address or the owner.
- The [owner](https://etherscan.io/address/0xd6ff6abb93ef058a474769f0d05c7fef440920f8), a Safe needing 4 signatures, can set a new automation address from the registry or turn the whitelist on or off.

## Reviewer notes

### Mechanism

whitelistDeposit and whitelistMint call _verifyWhitelistSignature (FundWithShareLockFlashLoansWhitelisting.sol, lines 194-208). When isWhitelistEnabled is true it checks a 5-minute window, builds an EIP-712 digest of (msg.sender, receiver, signedAt), recovers it with OpenZeppelin ECDSA.recover and reverts unless the result equals automationActions or owner(). With the whitelist on, plain deposit and mint revert (lines 142, 154). The owner (Safe 0xd6ff...20f8, threshold 4) toggles the whitelist with enableWhitelist/disableWhitelist and sets automationActions with setAutomationActions (Fund.sol 1225-1229), which requires the new address to match registry.getAddress(id) (line 1501). At the block the whitelist is off, automationActions is the EOA 0xd867...58a0 (no code, nonce 46), and the owner is a Safe contract, so in practice only the automation key can produce a valid signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyWhitelistSignature uses ECDSA.recover only (line 204), no isValidSignature call.
- Ruled out: path closed for good: the whitelist is off at the block but the owner Safe can turn it on again with enableWhitelist (lines 213-216).
- Ruled out: the owner branch of the check: the owner is a Safe contract, which has no private key, so the automation key is the signer that matters.
- Ruled out: a separate issue: the share token's solmate permit is a signed shortcut for holders and belongs to its own row, not this notice.
- Ruled out: activity: the dossier shows no call to this address in the 90 days to the block, and no recoveries in the study's window or replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
