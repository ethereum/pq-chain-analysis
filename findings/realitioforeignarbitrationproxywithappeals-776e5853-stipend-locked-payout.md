---
id: realitioforeignarbitrationproxywithappeals-776e5853-stipend-locked-payout
format: 2
title: "Kleros proxy for Polygon pays users by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  name: "RealitioForeignArbitrationProxyWithAppeals"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded user loses its payment."
evidence_level: source
checks:
- id: withdraw
  source: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  file: src/RealitioForeignArbitrationProxyWithAppeals.sol
  line: 313
  has: "function withdrawFeesAndRewards("
  says: "the withdrawal of appeal fees takes any beneficiary"
  for: [what, evidence-1, justification]
- id: zero
  source: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  file: src/RealitioForeignArbitrationProxyWithAppeals.sol
  line: 340
  has: "round.contributions[_beneficiary][_answer] = 0;"
  says: "the user's contribution is cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  file: src/RealitioForeignArbitrationProxyWithAppeals.sol
  line: 341
  has: "_beneficiary.send(reward); // It is the user's responsibility to accept ETH."
  says: "the reward goes out by a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: failed
  source: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  file: src/RealitioForeignArbitrationProxyWithAppeals.sol
  line: 219
  has: "function handleFailedDisputeCreation(bytes32 _questionID, address _requester) external override {"
  says: "anyone may cancel a request whose dispute could not be opened"
  for: [what, evidence-2]
- id: delete
  source: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  file: src/RealitioForeignArbitrationProxyWithAppeals.sol
  line: 225
  has: "delete arbitrationRequests[arbitrationID][_requester];"
  says: "the request is deleted before its deposit is paid back"
  for: [evidence-2]
- id: deposit
  source: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  file: src/RealitioForeignArbitrationProxyWithAppeals.sol
  line: 226
  has: "payable(_requester).send(deposit);"
  says: "the deposit goes back to the requester by a send whose result is not checked"
  for: [what, evidence-2]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73f35bf057bcd469ed2e80b54ed2ecddc385e7e63031611fe0527ffe2dddeb3e637898cda88890c1019f846e64e32ecd6431027354ac858c9fa2f46000527fb39024b5000000000000000000000000f35bf057bcd469ed2e80b54ed2ecddc36020527f85e7e630ffffffffffffffffffffffffffffffffffffffffffffffffffffffff6040527fffffffff000000000000000000000000000000000000000000000000000000006060526000600060646000600073776e5853e3d61b2dfb22bcf872a43bf9a1231e525af161200052611fe05173f35bf057bcd469ed2e80b54ed2ecddc385e7e6303103612020526040612000f3"
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000025286410621bc000"
  at: 16097880
  says: "before the real payout in block 16,097,881, a third party's call pays the user 2.678 ETH"
  for: [what, evidence-1, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73f35bf057bcd469ed2e80b54ed2ecddc385e7e63031611fe0527ffe2dddeb3e637898cda88890c1019f846e64e32ecd6431027354ac858c9fa2f46000527fb39024b5000000000000000000000000f35bf057bcd469ed2e80b54ed2ecddc36020527f85e7e630ffffffffffffffffffffffffffffffffffffffffffffffffffffffff6040527fffffffff000000000000000000000000000000000000000000000000000000006060526000600060646000600073776e5853e3d61b2dfb22bcf872a43bf9a1231e525af161200052611fe05173f35bf057bcd469ed2e80b54ed2ecddc385e7e6303103612020526040612000f3"
    "0xf35bf057bcd469ed2e80b54ed2ecddc385e7e630":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 16097880
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-1, justification, action]
- id: arbitrator
  call: "0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52"]
  is: 0
  says: "the contract holds 0 ETH"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ace5-238a-7116-a7e4-46e449a59d89, Ergo"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawFeesAndRewards and handleFailedDisputeCreation are public, clear the contribution or delete the request, then pay the stored user with an unchecked send; the push checks show a coded payee receives nothing."
  claims: "f80178c3e95a45c720bbcdecca7a54c5f58404704fb0b9af4cdc7bac202cf730"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The payout is a send in a call another party can make, the claim is cleared before it, and every check re-reads at the block; the card now names no family, with copies 1."
  claims: "948c392d31208fa520a467f3af03b72fb8677a14045d257c85ddff34e2623326"
related: []
---

## What happens

People pay here to send a Reality.eth question on Polygon to Kleros's court, and get deposits and appeal fees back by send, in calls someone else can make. The claim is cleared first, so if the user's account has code that can't take the 2,300-gas stipend, the ETH stays here unclaimed.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52#code) is public for any beneficiary: it clears the contribution, then sends the reward without checking the result. A real one paid 2.678 ETH in block 16,097,881.
- [handleFailedDisputeCreation](https://etherscan.io/address/0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52#code) is open to anyone: it deletes the request, then sends its deposit back without checking the result.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (line 313) needs only a ruled dispute: it computes the beneficiary's reward, clears round.contributions (340) and pays with send (341), ignoring the result; withdrawFeesAndRewardsForAllRounds loops over it. handleFailedDisputeCreation (219) deletes a request whose dispute could not be opened (225) and sends the deposit back (226). A leftover of the deposit goes back the same way when the dispute opens. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. A user can call first, but so can anyone else. No function sends ETH elsewhere. It holds no ETH at the block; its last call is in block 16,097,881.

### Checks

- eth_getCode at block 26,709,000: 19,598 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x776e5853e3d61b2dfb22bcf872a43bf9a1231e52: verified, name RealitioForeignArbitrationProxyWithAppeals
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block before a real payout, from a stand-in for the sender: the ETH arrives while the payee has no code, and does not once it has code that writes storage.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, for Kleros's Reality.eth proxies (the lead's ruling on #209, 21:04: one card per code).
- 2026-12-26: confirmed (#5489): withdrawFeesAndRewards and handleFailedDisputeCreation re-read in the verified source: both pay a stored user by an unchecked send that a caller other than the payee can trigger, and clear the claim first. INFORMATIONAL under R3: only the payee that takes code loses.
