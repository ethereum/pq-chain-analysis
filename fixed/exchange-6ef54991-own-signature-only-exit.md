---
id: exchange-6ef54991-own-signature-only-exit
format: 2
title: Exchange users open and close positions only by their own signature
status: confirmed
severity: INFORMATIONAL
justification: Position management needs a signature recovering to the user; deposits and withdrawals stay direct.
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6ef549919a46bfb3271544e2c9e8e6bbeef30aba"
  name: "Exchange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ef549919a46bfb3271544e2c9e8e6bbeef30aba#code
  proxy_of: "0x0beaadd0f09b010054d7af36a42526151205aa54"
  copies: 1
  family: "0x08c87aa75111c7637a4b94651e92510f21ce0f3f29ae4cf01eb59f0b55d035a5"
  upgradeable: "yes"
  admin: "0x17e3c2c0b684d56688102ceb67cc60d876955091"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Close positions and withdraw before the user's account takes code; the direct deposit and withdraw stay.
evidence_level: source
checks:
- id: close-src
  source: "0x0beaadd0f09b010054d7af36a42526151205aa54"
  file: src/Exchange.sol
  lines: [366, 381]
  has: "function zenithClosePositionBySig(CloseIntent calldata i, bytes calldata sig)"
  says: closing a position reaches _close only through a signed intent
  for: [what, evidence-1, justification]
- id: signer-src
  source: "0x0beaadd0f09b010054d7af36a42526151205aa54"
  file: src/Exchange.sol
  lines: [575, 578]
  has: "address signer = ECDSA.recover(digest, sig);"
  says: the trade intent's signature must recover to a key authorised for the user, with no ERC-1271 path
  for: [what, justification]
- id: open-src
  source: "0x0beaadd0f09b010054d7af36a42526151205aa54"
  file: src/Exchange.sol
  lines: [354, 364]
  has: "function zenithOpenPositionBySig(OpenIntent calldata i, bytes calldata sig)"
  says: opening a position also reaches _open only through a signed intent
  for: [what]
- id: withdraw-src
  source: "0x0beaadd0f09b010054d7af36a42526151205aa54"
  file: src/Exchange.sol
  lines: [319, 321]
  has: "function zenithWithdraw(uint256 usd18, address to) external nonReentrant {"
  says: free-margin withdrawal is a direct call, so only open positions lose their voluntary exit
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-16
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: opening and closing reach _open and _close only through signed intents (open-src, close-src, signer-src); free-margin withdrawal stays direct (withdraw-src)"
  claims: "60c1e1064db3920ce408bc1ac9ac80a8fddcce2a0d91e55097f65f2926b24686"
related: []
---

## What happens

This Zenith Exchange instance moves positions only through signed intents that recover to the user or an authorised session key. A user whose account takes real code can no longer open or close positions; open margin exits only by liquidation, while deposits and free-margin withdrawals stay direct.

## Evidence

- [zenithOpenPositionBySig and zenithClosePositionBySig](https://etherscan.io/address/0x0beaadd0f09b010054d7af36a42526151205aa54#code) are the only paths into _open and _close besides liquidation.
- [zenithWithdraw](https://etherscan.io/address/0x0beaadd0f09b010054d7af36a42526151205aa54#code) withdraws free margin by direct call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of the Exchange 0x0beaadd0f09b010054d7af36a42526151205aa54. _requireTradeSigner (src/Exchange.sol lines 575-578) recovers the intent's signature with ecrecover and requires zenithKeys.zenithIsAuthorised(user, signer); registering a session key itself needs the user's signature (zenithRegisterSessionKeyBySig, line 343), so no ERC-1271 path stands beside the check. _open and _close are reached only from the BySig functions and liquidation (grep of the source). A user whose account takes real code stops authorising intents: open positions exit only by liquidation at the protocol's price, while zenithWithdraw (lines 319-321) keeps free margin reachable. Withdrawal also has a signed relay (zenithWithdrawBySig, line 324) beside the direct call, a PQ-19 shape on the same contract.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Ruled out: PQ-19 for the whole contract: there is no direct open or close, so position management is a lost right rather than a lost shortcut; the withdrawal relay alone is PQ-19-shaped.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
