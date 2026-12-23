---
id: evmpaymentrouter-c8818262-entry-by-own-signature-only
format: 2
title: Payers whose accounts take real code can no longer authorise recurring top-ups
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a payer moves its own account to real code; its tokens stay in its own account.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8818262f0ef68f49ff4335d43cb057e5af7f348'
  name: EvmPaymentRouter
  code: verified
  code_url: https://etherscan.io/address/0x893719e64178e2b8e3a05f8b4a2c358428436364#code
  proxy_of: '0x893719e64178e2b8e3a05f8b4a2c358428436364'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell payers that recurring top-ups stop once their account takes real code; an EIP-7702 delegation keeps
  them working.
evidence_level: source
checks:
- id: recover
  source: '0x893719e64178e2b8e3a05f8b4a2c358428436364'
  file: project/contracts/EvmPaymentRouter.sol
  lines:
  - 355
  - 356
  has: ECDSA.recover(recurringDigest(terms), signature) != terms.payer
  says: the recurring terms count only when ECDSA recovers the payer named in them
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x893719e64178e2b8e3a05f8b4a2c358428436364'
  file: project/contracts/EvmPaymentRouter.sol
  line: 368
  has: IERC20(terms.token).safeTransferFrom(terms.payer, terms.recipient, amount);
  says: the tokens move from the payer's own account to the recipient
  for:
  - justification
  - what
  - whose
- id: ro-guard
  source: '0x893719e64178e2b8e3a05f8b4a2c358428436364'
  file: project/contracts/EvmPaymentRouter.sol
  line: 231
  has: if (recurringOnly) revert InvalidRecurringAuthorization();
  says: the older transfer functions revert while recurringOnly is set
  for:
  - evidence-2
  - what
- id: ro-call
  call: '0xc8818262f0ef68f49ff4335d43cb057e5af7f348'
  fn: recurringOnly()(bool)
  args: []
  is: 'true'
  says: recurringOnly is set at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0xc8818262f0ef68f49ff4335d43cb057e5af7f348'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the router is not paused at the block
  for:
  - what
- id: revoke
  source: '0x893719e64178e2b8e3a05f8b4a2c358428436364'
  file: project/contracts/EvmPaymentRouter.sol
  line: 294
  has: _recurring[keccak256(abi.encode(msg.sender, authorizationId))].revoked = true;
  says: a payer cancels its own terms by a direct call, without a signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8818262, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To entry-by-own-signature-only, INFORMATIONAL PQ-21: payers enrol in recurring top-ups only by their
    own ECDSA signature; a payer can already revoke its terms without migrating, and the router holds none of its
    funds. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _executeRecurring (EvmPaymentRouter.sol:355-356) admits terms only if ECDSA recovers terms.payer; recurringOnly=true closes the legacy paths (line 231); not paused at the block"
  claims: "7c1c7440888be41d0b70a892490d70d50c569d0bcf5fb147ca0f596e4fbeed12"
related: []
---

## What happens

This router is live and pulls a payer's tokens to its recipient only on recurring terms the payer signed with ECDSA; its older transfer functions are switched off. A payer whose account takes real code can no longer authorise top-ups; an EIP-7702 delegation keeps working.

## Evidence

- [_executeRecurring](https://etherscan.io/address/0x893719e64178e2b8e3a05f8b4a2c358428436364#code) accepts the terms only when ECDSA recovers the payer from the signature.
- [recurringOnly](https://etherscan.io/address/0xc8818262f0ef68f49ff4335d43cb057e5af7f348#readProxyContract) is true, so the older transfer functions revert.

## Reviewer notes

### Mechanism

executeRecurring and executeRecurringWithPermit (OPERATOR_ROLE, whenNotPaused) call _executeRecurring, which reverts unless ECDSA.recover of the SafeCheck digest or of the Recurring Top Up digest equals terms.payer (lines 355-356), then pulls the payer's whole balance with safeTransferFrom to the recipient (line 368), within totalLimit. The proxy's recurringOnly flag is true at the block, so _prepareTransfer (line 231) reverts and executeTransferAll, executeSelfTransferAll and both permit variants of the legacy path are closed; enableRecurringOnly only sets the flag to true (line 284), so only an upgrade by UPGRADER_ROLE reopens them. Under EIP-8151 a payer whose account has real code recovers no address, so its terms are refused: it can no longer authorise or continue top-ups here. The payer's tokens stay in its account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated finding for a signature the recipient relies on: the payer can already cancel its terms without migrating, by revokeRecurring (lines 293-296), which _executeRecurring honours (line 353), so migrating adds nothing to what the recipient relies on.
- Ruled out: an ERC-1271 or direct path for a payer with real code: the recurring path recovers with ECDSA only (lines 355-356), and the legacy paths, including executeSelfTransferAll for smart accounts, revert while recurringOnly is true (line 231).
- Ruled out: the implementation 0x893719e64178e2b8e3a05f8b4a2c358428436364 on its own: its row was removed; this card is the proxy's, with its own recipient 0xe0a4325455efae0d55b991959dd11c69cd33cda8 and roles.
- Ruled out: a failure with nobody migrating: the dossier lists no replays and no recoveries by this address in its last three transactions (configureToken twice and enableRecurringOnly, all by the admin).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
