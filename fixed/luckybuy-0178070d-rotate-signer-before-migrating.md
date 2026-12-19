---
id: luckybuy-0178070d-rotate-signer-before-migrating
format: 2
title: 'LuckyBuy: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  name: LuckyBuy
  code: verified
  code_url: https://etherscan.io/address/0x0178070d088c235e1dc2696d257f90b3ded475a3#code
  copies: 11
  family: b91632b2e1554f14d109252fab5c80ac
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep fulfillment paused while settling old commitments, and use addCosigner for new commitments before the old signer migrates.
evidence_level: source
checks:
- id: recover
  source: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  file: src/LuckyBuy.sol
  line: 399
  has: address cosigner = _verifyDigest(digest, signature_);
  says: _fulfill recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  file: src/LuckyBuy.sol
  line: 400
  has: if (cosigner != commitData.cosigner) revert InvalidCosigner();
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  file: src/LuckyBuy.sol
  line: 737
  has: function addCosigner
  says: addCosigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  fn: paused()(bool)
  is: true
  says: Fulfillment is paused.
  for: [what, evidence-1, action, notes]
- id: fulfill-guard
  source: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  file: src/LuckyBuy.sol
  lines: [276, 286]
  has: ') public payable whenNotPaused {'
  says: The signed fulfillment entry is gated by the pause.
  for: [what, evidence-1, notes]
- id: unpause-source
  source: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  file: src/LuckyBuy.sol
  lines: [812, 814]
  has: 'function unpause() external onlyRole(DEFAULT_ADMIN_ROLE)'
  says: Default admins can reopen fulfillment.
  for: [what, evidence-2, action, notes]
- id: admin-role
  call: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x6ae493db8577b7387a335a81a1b562415d0ccb4b']
  is: true
  says: The admin retains its role.
  for: [what, evidence-2, action, notes]
- id: unpause-call
  call: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  data: '0x3f4ba83a'
  from: '0x6ae493db8577b7387a335a81a1b562415d0ccb4b'
  is: '0x'
  says: A read-only unpause call from the admin succeeds.
  for: [what, evidence-2, notes]
- id: admin-delegation
  code: '0x6ae493db8577b7387a335a81a1b562415d0ccb4b'
  is: delegation
  target: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  says: The admin is a delegated account able to send transactions.
  for: [notes, action]
- id: expiry-refund
  source: '0x0178070d088c235e1dc2696d257f90b3ded475a3'
  file: src/LuckyBuy.sol
  lines: [621, 645]
  has: 'uint256 transferAmount = commitAmount + protocolFeesPaid;'
  says: An expired commitment can be refunded without a cosigner signature, even while paused.
  for: [notes, action]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LuckyBuy.sol:399-401 requires the commitment's ECDSA cosigner; admin unpause and replacement remain available, while expire refunds rather than fulfills the commitment."
  claims: "a5a9c87c67ead46ce016aab348dd645f8ba35361eb4665b190b3fdbea3e58d43"
related: []
---

## What happens

LuckyBuy pauses signed fulfillment. Its admin can unpause it. If reopened after a cosigner moves to real code, EIP-8151 refuses that cosigner's signatures; an EIP-7702 delegation still works. New commitments can use a replacement cosigner; old commitments retain their original cosigner.

## Evidence

- [fulfill](https://etherscan.io/address/0x0178070d088c235e1dc2696d257f90b3ded475a3#code) requires an unpaused contract before checking the commitment's cosigner. The contract is paused.
- [unpause and addCosigner](https://etherscan.io/address/0x0178070d088c235e1dc2696d257f90b3ded475a3#code) remain callable by the admin; replacement cosigners serve new commitments.

## Reviewer notes

### Mechanism

_fulfill (src/LuckyBuy.sol, line 366) recovers a signer on line 399 and tests it on line 400 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addCosigner (src/LuckyBuy.sol, line 737) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- All four fulfillment entry points require whenNotPaused; paused is true. The admin retains its role and a read-only unpause call succeeds. It is an EIP-7702 delegated account.
- New commitments select an enabled cosigner and a reward within the configured bounds. Existing commitments retain their cosigner; addCosigner does not rewrite them. The receiver or cosigner can call expire after the commitment's deadline for its amount and protocol-fee refund without a signature or unpause.
- Reopened fulfillment still requires an unfulfilled, unexpired commitment, its matching order, treasury funding and its enabled cosigner's signature. Randomness and reward delivery are downstream dependencies; unpause removes the established global blocker, not those per-commit requirements.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review identifies paused fulfillment and the live admin unpause path.
