---
id: generalizedtcr-250aa88c-stipend-locked-payout
format: 2
title: "Kleros Curate list refunds deposits by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  name: "GeneralizedTCR"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x250aa88c8f54f5e70b94214380342f0d53e42f6c#code
  proxy_of:
  copies: 34
  family: "0x95e30815dff872c52bac9617ad0c7deb5d4b5c9d429985f3178959f0d26857ae"
  upgradeable: "no"
  admin:
value:
  usd: 79
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded user loses its refund today."
evidence_level: source
checks:
- id: execute
  source: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  file: GeneralizedTCR.sol
  line: 634
  has: "function executeRequest(bytes32 _itemID) external {"
  says: "anyone may execute a request once its challenge period has passed"
  for: [what, evidence-1, justification]
- id: withdraw
  source: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  file: GeneralizedTCR.sol
  line: 598
  has: "function withdrawFeesAndRewards(address payable _beneficiary, bytes32 _itemID, uint _request, uint _round) public {"
  says: "anyone may withdraw for any beneficiary"
  for: [what, evidence-2, justification]
- id: zero
  source: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  file: GeneralizedTCR.sol
  lines: [625, 626]
  has: "round.contributions[_beneficiary][uint(Party.Requester)] = 0;"
  says: "the user's contributions are cleared before the payment"
  for: [what, evidence-2, justification]
- id: send
  source: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  file: GeneralizedTCR.sol
  line: 628
  has: "_beneficiary.send(reward);"
  says: "the payment is a send whose result is not checked"
  for: [what, evidence-1, evidence-2, justification, action]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7367370d53251d38f52c73d81f88e691d740690e8f31611fe0527fe9c2416602e96de733c5a8743e86e626b8f10d163e6d0c855a4198d1199d97836000527fbe338e16000000000000000000000000000000000000000000000000000000006020526000600060246000600073250aa88c8f54f5e70b94214380342f0d53e42f6c5af161200052611fe0517367370d53251d38f52c73d81f88e691d740690e8f3103612020526040612000f3"
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec50000"
  at: 10335591
  says: "before the real payout in block 10,335,592, a third party's call pays the user 0.05 ETH"
  for: [what, evidence-1, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7367370d53251d38f52c73d81f88e691d740690e8f31611fe0527fe9c2416602e96de733c5a8743e86e626b8f10d163e6d0c855a4198d1199d97836000527fbe338e16000000000000000000000000000000000000000000000000000000006020526000600060246000600073250aa88c8f54f5e70b94214380342f0d53e42f6c5af161200052611fe0517367370d53251d38f52c73d81f88e691d740690e8f3103612020526040612000f3"
    "0x67370d53251d38f52c73d81f88e691d740690e8f":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 10335591
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-1, justification, action]
- id: refund-tx
  tx: "0x263ffdcd9911125b2b2c0718d98d9cfd2ba4f22f7299d402a3998ecb87294bad"
  to: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  ok: true
  says: "the request was executed in block 10,335,592 by an account other than the requester"
  for: [evidence-1]
- id: arbitrator
  call: "0x250aa88c8f54f5e70b94214380342f0d53e42f6c"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x250aa88c8f54f5e70b94214380342f0d53e42f6c"]
  is: 50000000000000000
  says: "the contract holds 0.05 ETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aefd-24bb-742e-b229-c0e28fca3e4d, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: push checks at block 10,335,591: 0.05 ETH to a plain requester, nothing to a coded one; the 10,335,592 tx was sent by another account; governor sets only parameters"
  claims: "f51d457909c9e282a057eebd4e9c6e7be36499ffece28143543bf8d755b1fb6f"
related: []
---

## What happens

This Kleros Curate list holds the deposits of people who ask to add or remove an entry, and pays them back with send in a call someone else can make. It clears the claim first, so if the user's account has code that can't take the 2,300-gas stipend, the ETH stays here and can't be claimed again.

## Evidence

- [executeRequest](https://etherscan.io/address/0x250aa88c8f54f5e70b94214380342f0d53e42f6c#code) is open to all callers; in block 10,335,592 [an account other than the requester](https://etherscan.io/tx/0x263ffdcd9911125b2b2c0718d98d9cfd2ba4f22f7299d402a3998ecb87294bad) sent it, and the requester got 0.05 ETH.
- [withdrawFeesAndRewards](https://etherscan.io/address/0x250aa88c8f54f5e70b94214380342f0d53e42f6c#code) is public for any beneficiary: it clears the contributions, then sends the reward without checking the result.

## Reviewer notes

### Mechanism

executeRequest (line 634) resolves an unchallenged request and calls withdrawFeesAndRewards for its requester. withdrawFeesAndRewards (598-629) is public for any beneficiary: it computes the reward from round.contributions, clears them (625-626) and pays with _beneficiary.send(reward) (628), ignoring the result. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. The governor's functions change parameters only; no function sends ETH elsewhere. The list still accepts requests.

### Checks

- eth_getCode at block 26,709,000: 16,206 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x250aa88c8f54f5e70b94214380342f0d53e42f6c: verified, name GeneralizedTCR
- value at block 26,709,000: 0.05 ETH + 0 priced tokens = $79
- Executed as read-only calls at the block before a real refund, from a stand-in for the sender: the refund arrives while the requester has no code, and does not once it has code that writes storage.
- Ruled out: a rescue by the governor: its functions set deposits, periods, the arbitrator and the governor.
- Not read: whether the 0.05 ETH is still claimable.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40: Kleros list contracts, first met through a clone created after block 26,438,999. It holds the most ETH of the lists with this code.
- 2026-12-25: confirmed (#5440): the refund in block 10,335,592 re-run with storage-writing code at the requester: 0.05 ETH arrives without code, nothing with it while the call succeeds. The governor cannot move ETH. INFORMATIONAL under R3: only the user who takes code loses.
