---
id: realitioforeignproxyoptimism-3fb8314c-stipend-locked-payout
format: 2
title: "Kleros proxy for OP Stack chains pays users by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  name: "RealitioForeignProxyOptimism"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3fb8314c628e9afe7677946d3e23443ce748ac17#code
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
  source: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  file: src/0.8/RealitioForeignProxyOptimism.sol
  line: 314
  has: "function withdrawFeesAndRewards("
  says: "the withdrawal of appeal fees takes any beneficiary"
  for: [what, evidence-1, justification]
- id: zero
  source: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  file: src/0.8/RealitioForeignProxyOptimism.sol
  line: 341
  has: "round.contributions[_beneficiary][_answer] = 0;"
  says: "the user's contribution is cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  file: src/0.8/RealitioForeignProxyOptimism.sol
  line: 342
  has: "_beneficiary.send(reward); // It is the user's responsibility to accept ETH."
  says: "the reward goes out by a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: failed
  source: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  file: src/0.8/RealitioForeignProxyOptimism.sol
  line: 218
  has: "function handleFailedDisputeCreation(bytes32 _questionID, address _requester) external payable override {"
  says: "anyone may cancel a request whose dispute could not be opened"
  for: [what, evidence-2]
- id: delete
  source: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  file: src/0.8/RealitioForeignProxyOptimism.sol
  line: 228
  has: "delete arbitrationRequests[arbitrationID][_requester];"
  says: "the request is deleted before its deposit is paid back"
  for: [evidence-2]
- id: deposit
  source: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  file: src/0.8/RealitioForeignProxyOptimism.sol
  line: 230
  has: "payable(_requester).send(deposit);"
  says: "the deposit goes back to the requester by a send whose result is not checked"
  for: [what, evidence-2]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x732ff064d951996c9fe70d6ba22d8684f37b2e24ec31611fe0527ffe2dddeb1ad237ad4f33fe15774cdfb1173b6674b65ff211799d127be225594f6000527f20bbc3b10000000000000000000000002ff064d951996c9fe70d6ba22d8684f36020527f7b2e24ec00000000000000000000000000000000000000000db5deb4eeaf9af96040527f305000010000000000000000000000000000000000000000000000000000000060605260006000606460006000733fb8314c628e9afe7677946d3e23443ce748ac175af161200052611fe051732ff064d951996c9fe70d6ba22d8684f37b2e24ec3103612020526040612000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000ea08f6a69430000"
  at: 22022989
  says: "before the real payout in block 22,022,990, a third party's call pays the user 1.054 ETH"
  for: [what, evidence-1, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x732ff064d951996c9fe70d6ba22d8684f37b2e24ec31611fe0527ffe2dddeb1ad237ad4f33fe15774cdfb1173b6674b65ff211799d127be225594f6000527f20bbc3b10000000000000000000000002ff064d951996c9fe70d6ba22d8684f36020527f7b2e24ec00000000000000000000000000000000000000000db5deb4eeaf9af96040527f305000010000000000000000000000000000000000000000000000000000000060605260006000606460006000733fb8314c628e9afe7677946d3e23443ce748ac175af161200052611fe051732ff064d951996c9fe70d6ba22d8684f37b2e24ec3103612020526040612000f3"
    "0x2ff064d951996c9fe70d6ba22d8684f37b2e24ec":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 22022989
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-1, justification, action]
- id: arbitrator
  call: "0x3fb8314c628e9afe7677946d3e23443ce748ac17"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x3fb8314c628e9afe7677946d3e23443ce748ac17"]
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
  claims: "22f923b9a9f680990a335b9d9991473b495b8c2db137ff6b6cde76139465297f"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The payout is a send in a call another party can make, the claim is cleared before it, and every check re-reads at the block; the card now names no family, with copies 1."
  claims: "3756782c863c1b1fc5961e8be463078b36fd609659bd4a5ba2daf1b3c5e9e025"
related: []
---

## What happens

People pay here to send a Reality.eth question on OP Stack chains to Kleros's court, and get deposits and appeal fees back by send, in calls someone else can make. The claim is cleared first, so if the user's account has code that can't take the 2,300-gas stipend, the ETH stays here unclaimed.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0x3fb8314c628e9afe7677946d3e23443ce748ac17#code) is public for any beneficiary: it clears the contribution, then sends the reward without checking the result. A real one paid 1.054 ETH in block 22,022,990.
- [handleFailedDisputeCreation](https://etherscan.io/address/0x3fb8314c628e9afe7677946d3e23443ce748ac17#code) is open to anyone: it deletes the request, then sends its deposit back without checking the result.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (line 314) needs only a ruled dispute: it computes the beneficiary's reward, clears round.contributions (341) and pays with send (342), ignoring the result; withdrawFeesAndRewardsForAllRounds loops over it. handleFailedDisputeCreation (218) deletes a request whose dispute could not be opened (228) and sends the deposit back (230). A leftover of the deposit goes back the same way when the dispute opens. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. A user can call first, but so can anyone else. No function sends ETH elsewhere. It holds no ETH at the block; its last call is in block 22,022,990.

### Checks

- eth_getCode at block 26,709,000: 12,444 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x3fb8314c628e9afe7677946d3e23443ce748ac17: verified, name RealitioForeignProxyOptimism
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block before a real payout, from a stand-in for the sender: the ETH arrives while the payee has no code, and does not once it has code that writes storage.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, for Kleros's Reality.eth proxies (the lead's ruling on #209, 21:04: one card per code).
- 2026-12-26: confirmed (#5489): withdrawFeesAndRewards and handleFailedDisputeCreation re-read in the verified source: both pay a stored user by an unchecked send that a caller other than the payee can trigger, and clear the claim first. INFORMATIONAL under R3: only the payee that takes code loses.
