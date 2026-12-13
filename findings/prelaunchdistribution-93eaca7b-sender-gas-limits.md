---
id: prelaunchdistribution-93eaca7b-sender-gas-limits
format: 2
title: FRVRS prelaunch claims sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: Real claims with tight gas limits revert at activation; the sender fixes it by setting a higher limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  name: PrelaunchDistribution
  code: verified
  code_url: https://etherscan.io/address/0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a05a3e386ab0e9dbda71631fcf857a225291b5f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5888
impact: liveness
action: Re-estimate the gas limit of claim transactions under EIP-8151 before activation, rather than reusing today's
  estimate.
evidence_level: executed
checks:
- id: sender
  source: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  file: src/PrelaunchDistribution.sol
  line: 58
  has: if (msg.sender != order.recipient) revert BadRecipient();
  says: only the order's recipient can send a claim, so the claimant sets its gas limit
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  file: src/PrelaunchDistribution.sol
  lines:
  - 62
  - 63
  has: if (recovered != issuer) revert InvalidSigner();
  says: claim recovers the order's signer with ECDSA and requires it to be the stored issuer
  for:
  - evidence-2
  - what
- id: pay
  source: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  file: src/PrelaunchDistribution.sol
  line: 66
  has: _token.safeTransfer(order.recipient, order.amount);
  says: a valid claim transfers the token to the recipient
  for:
  - what
- id: gasall
  bytecode: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  has: 9080840390855afa158015
  says: the recovery's STATICCALL is preceded by GAS, so it forwards all remaining gas
  for:
  - action
  - justification
  - what
- id: tx1
  tx: '0xa4203b00ce4be3612ecd7cd7ba475c63e3c14714cd99f07120d74f2e8d869673'
  to: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  ok: true
  says: a real claim to this contract succeeded
  for:
  - evidence-1
  - what
- id: today1
  replay: '0xa4203b00ce4be3612ecd7cd7ba475c63e3c14714cd99f07120d74f2e8d869673'
  run: today
  ok: true
  says: the claim succeeds when replayed under today's rules
  for:
  - evidence-1
  - justification
  - what
- id: fork1
  replay: '0xa4203b00ce4be3612ecd7cd7ba475c63e3c14714cd99f07120d74f2e8d869673'
  run: eip8151
  ok: false
  says: the same claim reverts under EIP-8151 with its sender's gas limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: today2
  replay: '0x7a18aee2ea7bceb0647cdde46a6747c4f66725338e8e2b67bae5f627242edc1a'
  run: today
  ok: true
  says: a second claim succeeds when replayed under today's rules
  for:
  - what
- id: fork2
  replay: '0x7a18aee2ea7bceb0647cdde46a6747c4f66725338e8e2b67bae5f627242edc1a'
  run: eip8151
  ok: false
  says: the second claim reverts under EIP-8151 with its sender's gas limit
  for:
  - action
  - what
- id: issuer
  call: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  fn: issuer()(address)
  is: '0xf0bff960d6620edad896588471b0f19a2ecd37d7'
  says: the stored issuer at the block
  for:
  - what
- id: issuercode
  code: '0xf0bff960d6620edad896588471b0f19a2ecd37d7'
  is: empty
  says: the issuer's account has no code, so EIP-8151 still recovers it
  for:
  - what
- id: paused
  call: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: bal
  call: '0xa392bb3be681535bd3bac31b12098745a8c921aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  is: '37829903252893000000000000'
  says: the contract holds about 37.8 million FRVRS
  for:
  - what
- id: tokenaddr
  call: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  fn: token()(address)
  is: '0xa392bb3be681535bd3bac31b12098745a8c921aa'
  says: the token this contract pays out
  for:
  - what
- id: sym
  call: '0xa392bb3be681535bd3bac31b12098745a8c921aa'
  fn: symbol()(string)
  is: FRVRS
  says: the token's symbol is FRVRS
  for:
  - what
- id: tx2
  tx: '0x7a18aee2ea7bceb0647cdde46a6747c4f66725338e8e2b67bae5f627242edc1a'
  to: '0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487'
  ok: true
  says: a second real claim to this contract succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-93eaca7b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0x93eaca7b is PrelaunchDistribution (verified): claim recovers the issuer''s ECDSA signature with
    all gas forwarded. Two real claims with gas limits 887 and 955 above what they used revert when replayed under
    EIP-8151 alone. PQ-18, LOW: claimants raise their gas limit. Candidate: no replay with more gas is recorded,
    so the fix rests on the code forwarding all gas. Refuter agrees; no corrections. The issuer-key notice is the
    filed card prelaunchdistribution-93eaca7b-rotate-signer-before-migrating.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims match the verified source (claim lines 54-68) and checks; fork1/fork2 state tight-limit EIP-8151 reverts, gasall shows GAS-fed staticcall, issuer has no code; PQ-17 card is a different issue."
  claims: "2d3dd5a280073298cde6d660091ba732f749785a043785f6fc8660ed6038f125"
related: [prelaunchdistribution-93eaca7b-rotate-signer-before-migrating]
---

## What happens

It pays FRVRS to a claimant who sends an order signed by the issuer key, and sets the gas limit. Under EIP-8151 the signature check costs more: real claims with tight limits revert, though the issuer has no code. It is not paused, holds FRVRS, and gives the check all remaining gas.

## Evidence

- [A claim](https://etherscan.io/tx/0xa4203b00ce4be3612ecd7cd7ba475c63e3c14714cd99f07120d74f2e8d869673) that succeeded with its sender's gas limit reverts under EIP-8151 with the same limit.
- [claim](https://etherscan.io/address/0x93eaca7be5ead8f319fcd9f31cfeee8bcc6ce487#code) recovers the signer with ECDSA and requires it to equal the stored issuer, and only the order's recipient may send it.

## Reviewer notes

### Mechanism

claim (PrelaunchDistribution.sol, lines 54-68) requires msg.sender to be the order's recipient (line 58), recovers the EIP-712 order signature with OpenZeppelin ECDSA.recover (line 62), compares it with the stored issuer (line 63), marks the order consumed and transfers FRVRS (lines 65-66). The only STATICCALL in the runtime code is preceded by GAS, so the ecrecover precompile gets all remaining gas; no gas amount is fixed in the code. Under EIP-8151 the recovery costs more; two real claims (0xa4203b00..., 0x7a18aee2...) succeeded as sent and revert when replayed under EIP-8151 with their own gas limits, while the recovered issuer is an account with no code. So the failure comes from the claimant's gas limit, which the claimant sets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only STATICCALL in the runtime code takes GAS (all remaining gas).
- Ruled out: a failure from the signer moving to code: the issuer 0xf0bff960... has no code and nonce 0 at the block, and the replays fail under EIP-8151 alone.
- Ruled out: the contract being out of use: it is not paused, holds about 37.8 million FRVRS, and the dossier counts 5,888 transactions to it in the 90 days to the block.
- Ruled out: a separate migration notice sits beside this card: the issuer key is stored and the admin can replace it with setIssuer (lines 85-90); the reader may link that row.

### Questions

- No replay with more gas (run eip8151_more_gas) is recorded for either transaction; that a higher limit lets the claim through rests on the code giving the recovery all remaining gas. A replay with more gas would confirm it and give how much more gas a claim uses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
