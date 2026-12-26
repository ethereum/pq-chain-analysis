---
id: realitioforeignarbitrationproxywithappeals-2f089573-stipend-locked-payout
format: 2
title: "Kleros proxy for Gnosis Chain pays users by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  name: "RealitioForeignArbitrationProxyWithAppeals"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2f0895732bfacdcf2fdb19962fe609d0da695f21#code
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
  source: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  file: RealitioForeignArbitrationProxyWithAppeals.sol
  line: 846
  has: "function withdrawFeesAndRewards("
  says: "the withdrawal of appeal fees takes any beneficiary"
  for: [what, evidence-1, justification]
- id: zero
  source: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  file: RealitioForeignArbitrationProxyWithAppeals.sol
  line: 873
  has: "round.contributions[_beneficiary][_answer] = 0;"
  says: "the user's contribution is cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  file: RealitioForeignArbitrationProxyWithAppeals.sol
  line: 874
  has: "_beneficiary.send(reward); // It is the user's responsibility to accept ETH."
  says: "the reward goes out by a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: failed
  source: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  file: RealitioForeignArbitrationProxyWithAppeals.sol
  line: 752
  has: "function handleFailedDisputeCreation(bytes32 _questionID, address _requester) external override {"
  says: "anyone may cancel a request whose dispute could not be opened"
  for: [what, evidence-2]
- id: delete
  source: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  file: RealitioForeignArbitrationProxyWithAppeals.sol
  line: 758
  has: "delete arbitrationRequests[arbitrationID][_requester];"
  says: "the request is deleted before its deposit is paid back"
  for: [evidence-2]
- id: deposit
  source: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  file: RealitioForeignArbitrationProxyWithAppeals.sol
  line: 759
  has: "payable(_requester).send(deposit);"
  says: "the deposit goes back to the requester by a send whose result is not checked"
  for: [what, evidence-2]
- id: arbitrator
  call: "0x2f0895732bfacdcf2fdb19962fe609d0da695f21"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2f0895732bfacdcf2fdb19962fe609d0da695f21"]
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawFeesAndRewards and handleFailedDisputeCreation are public, clear the contribution or delete the request, then pay the stored user with an unchecked send; the verified source settles it."
  claims: "b8636c575d7d02108ecc781df0fb4e12be564f1c97368124d7c03a2b0d19a6fb"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The payout is a send in a call another party can make, the claim is cleared before it, and every check re-reads at the block; the card now names no family, with copies 1."
  claims: "b74daedc62c52d843486db3e1e0c07b81c2d6d017352452ad2d4aa31f65121d8"
related: []
---

## What happens

People pay here to send a Reality.eth question on Gnosis Chain to Kleros's court, and get deposits and appeal fees back by send, in calls someone else can make. The claim is cleared first, so if the user's account has code that can't take the 2,300-gas stipend, the ETH stays here unclaimed.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0x2f0895732bfacdcf2fdb19962fe609d0da695f21#code) is public for any beneficiary: it clears the contribution, then sends the reward without checking the result.
- [handleFailedDisputeCreation](https://etherscan.io/address/0x2f0895732bfacdcf2fdb19962fe609d0da695f21#code) is open to anyone: it deletes the request, then sends its deposit back without checking the result.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (line 846) needs only a ruled dispute: it computes the beneficiary's reward, clears round.contributions (873) and pays with send (874), ignoring the result; withdrawFeesAndRewardsForAllRounds loops over it. handleFailedDisputeCreation (752) deletes a request whose dispute could not be opened (758) and sends the deposit back (759). A leftover of the deposit goes back the same way when the dispute opens. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. A user can call first, but so can anyone else. No function sends ETH elsewhere. It holds no ETH at the block; its last call is in block 14,187,652.

### Checks

- eth_getCode at block 26,709,000: 14,047 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x2f0895732bfacdcf2fdb19962fe609d0da695f21: verified, name RealitioForeignArbitrationProxyWithAppeals
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Not executed: no payout was found to replay. The payout code is the same as in realitioforeignproxyoptimism-3fb8314c, which was.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, for Kleros's Reality.eth proxies (the lead's ruling on #209, 21:04: one card per code).
- 2026-12-26: confirmed (#5489): withdrawFeesAndRewards and handleFailedDisputeCreation re-read in the verified source: both pay a stored user by an unchecked send that a caller other than the payee can trigger, and clear the claim first. INFORMATIONAL under R3: only the payee that takes code loses.
