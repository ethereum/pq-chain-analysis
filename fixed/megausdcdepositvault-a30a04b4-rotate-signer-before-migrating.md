---
id: megausdcdepositvault-a30a04b4-rotate-signer-before-migrating
format: 2
title: 'MegaUSDCDepositVault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed deposits are dormant after their window; the owner can reopen deposits and replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  name: MegaUSDCDepositVault
  code: verified
  code_url: https://etherscan.io/address/0xa30a04b433999d1b20e528429ca31749c7a59098#code
  copies: 2
  family: 91fd702d395479811ba706d77defe25a
  upgradeable: 'no'
  admin: '0xe46a884cff5653f9ebfc58eee431a036f95fac0d'
value:
  usd: 7
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPermitSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  file: src/MegaUSDCDepositVault.sol
  line: 418
  has: address recoveredSigner = ecrecover(messageHash, v, r, s);
  says: verifyPurchasePermit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  file: src/MegaUSDCDepositVault.sol
  line: 425
  has: if (permitSigner != recoveredSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  file: src/MegaUSDCDepositVault.sol
  line: 544
  has: function setPermitSigner
  says: setPermitSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: permitSigner()(address)
  is: '0x22d54e4eed77f86ab0f19e7586f099ddeee1fe73'
  says: The signer it keeps in storage is 0x22d54e4eed77f86ab0f19e7586f099ddeee1fe73 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x22d54e4eed77f86ab0f19e7586f099ddeee1fe73'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: deposit-verification
  source: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  file: src/MegaUSDCDepositVault.sol
  lines: [586, 613]
  has: address recoveredSigner = PurchasePermitLib.recoverSigner(permit, signature);
  says: Deposits validate the signed permit, not just the public view helper.
  for: [what, justification, evidence-1, notes]
- id: end-time
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: endTime()(uint48)
  is: 1764054556
  says: The deposit window ended before the pinned block.
  for: [what, justification, notes]
- id: time-guard
  source: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  file: src/MegaUSDCDepositVault.sol
  lines: [131, 140]
  has: if (block.timestamp > endTime)
  says: Deposits cannot run after the window ends.
  for: [what, justification, notes]
- id: reopening
  source: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  file: src/MegaUSDCDepositVault.sol
  lines: [490, 500]
  has: endTime = newEndTime;
  says: The owner can set a future end time and reopen deposits.
  for: [what, justification, evidence-2, notes]
- id: live-owner
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: owner()(address)
  is: '0xe46a884cff5653f9ebfc58eee431a036f95fac0d'
  says: The configuration setters retain a nonzero owner.
  for: [what, justification, evidence-2, action, notes]
- id: owner-code
  code: '0xe46a884cff5653f9ebfc58eee431a036f95fac0d'
  is: empty
  says: The owner is an account without code.
  for: [what, justification, evidence-2, action, notes]
- id: start-time
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: startTime()(uint48)
  is: 1763968156
  says: The deposit start time has already passed.
  for: [notes]
- id: pause-flag
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: paused()(bool)
  is: false
  says: Deposits are not separately paused.
  for: [notes]
- id: used-capacity
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: totalDeposited()(uint256)
  is: 7000000
  says: Deposits remain below their cap.
  for: [notes]
- id: capacity
  call: '0xa30a04b433999d1b20e528429ca31749c7a59098'
  fn: cap()(uint256)
  is: 8000000
  says: There is remaining deposit capacity.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified deposit validation requires the stored ECDSA signer; pinned reads show an ended window, and owner setters can reopen deposits and rotate the signer before migration."
  claims: "e441d8df95fd56d32bdd30731968f5eb85ddbe53622213a814f13669409f4ac9"
related: []
---

## What happens

MegaUSDCDepositVault's signed deposits are dormant because their window ended. The owner can reopen deposits and replace the signer. If reopened after the signing account moves to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [Permit validation](https://etherscan.io/address/0xa30a04b433999d1b20e528429ca31749c7a59098#code) accepts only its stored signer's ECDSA signature for deposits; it never asks that account to verify.
- [Owner controls](https://etherscan.io/address/0xa30a04b433999d1b20e528429ca31749c7a59098#code) can extend the deposit window with setEndTime and change the signer with setPermitSigner.
- The signer at the block is [0x22d5…fe73](https://etherscan.io/address/0x22d54e4eed77f86ab0f19e7586f099ddeee1fe73), an account without code.

## Reviewer notes

### Mechanism

deposit uses whenActive and _validatePurchasePermit (src/MegaUSDCDepositVault.sol:189–247,586–613). PurchasePermitLib.recoverSigner performs ECDSA recovery, compared with permitSigner. verifyPurchasePermit is a separate public view helper using the same signer, not the state-changing entry. setPermitSigner changes it. Under EIP-8151 recovery fails for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The pinned timestamp 1794969479 exceeds endTime 1764054556. The owner has no code and can set a future end time without a pre-expiry restriction. startTime 1763968156 has passed; paused is false; totalDeposited 7000000 is below cap 8000000.
- Permits select a nonzero entity ID, the current sale UUID, a fresh expiry and an eligible non-US recipient. Wallet/entity binding is per recipient. A reopened deposit still needs the caller's USDC balance and allowance; the vault has no additional fixed allocation or window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading follows deposit and finds its window dormant and owner-reopenable.
