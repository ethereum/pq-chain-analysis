---
id: arbitrabletokenlist-ebcf3bca-stipend-locked-payout
format: 2
title: "Kleros's token list refunds deposits by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0xebcf3bca271b26ae4b162ba560e243055af0e679"
  name: "ArbitrableTokenList"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xebcf3bca271b26ae4b162ba560e243055af0e679#code
  proxy_of:
  copies: 2
  family: '0xd632d0ca9fa2aec251eee6d03f6c260d3597d7ac16e60727b161f890646956ed'
  upgradeable: "no"
  admin:
value:
  usd: 3033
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
  source: "0xebcf3bca271b26ae4b162ba560e243055af0e679"
  file: ArbitrableTokenList.sol
  line: 1591
  has: "function executeRequest(bytes32 _tokenID) external {"
  says: "anyone may execute a request once its challenge period has passed"
  for: [what, evidence-1, justification]
- id: withdraw
  source: "0xebcf3bca271b26ae4b162ba560e243055af0e679"
  file: ArbitrableTokenList.sol
  line: 1520
  has: "function withdrawFeesAndRewards(address _beneficiary, bytes32 _tokenID, uint _request, uint _round) public {"
  says: "anyone may withdraw for any beneficiary"
  for: [what, evidence-2, justification]
- id: zero
  source: "0xebcf3bca271b26ae4b162ba560e243055af0e679"
  file: ArbitrableTokenList.sol
  lines: [1538, 1539]
  has: "round.contributions[_beneficiary][uint(Party.Requester)] = 0;"
  says: "the user's contributions are cleared before the payment"
  for: [what, evidence-2, justification]
- id: send
  source: "0xebcf3bca271b26ae4b162ba560e243055af0e679"
  file: ArbitrableTokenList.sol
  line: 1550
  has: "_beneficiary.send(reward);"
  says: "the payment is a send whose result is not checked"
  for: [what, evidence-1, evidence-2, justification, action]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73fb41528a3dc7de2be06ecd32c50cee7e8b713a7431611fe0527fe9c241668e467e126dceaf0917fd347ba6422e1df6bccd929a9bde41eebb52cb6000527f302b8038000000000000000000000000000000000000000000000000000000006020526000600060246000600073ebcf3bca271b26ae4b162ba560e243055af0e6795af161200052611fe05173fb41528a3dc7de2be06ecd32c50cee7e8b713a743103612020526040612000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000236a867a9acc000"
  at: 18733373
  says: "before the real payout in block 18,733,374, a third party's call pays the user 0.1595 ETH"
  for: [what, evidence-1, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73fb41528a3dc7de2be06ecd32c50cee7e8b713a7431611fe0527fe9c241668e467e126dceaf0917fd347ba6422e1df6bccd929a9bde41eebb52cb6000527f302b8038000000000000000000000000000000000000000000000000000000006020526000600060246000600073ebcf3bca271b26ae4b162ba560e243055af0e6795af161200052611fe05173fb41528a3dc7de2be06ecd32c50cee7e8b713a743103612020526040612000f3"
    "0xfb41528a3dc7de2be06ecd32c50cee7e8b713a74":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 18733373
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-1, justification, action]
- id: refund-tx
  tx: "0xd1b8cf1836974f38860bd483a5f3b165a7e6825fee834b97c9b5cd68e6da5070"
  to: "0x82458d1c812d7c930bb3229c9e159cbabd9aa8cb"
  ok: true
  says: "a third party's bot sent the refund in block 18,733,374"
  for: [evidence-1, notes]
- id: arbitrator
  call: "0xebcf3bca271b26ae4b162ba560e243055af0e679"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xebcf3bca271b26ae4b162ba560e243055af0e679"]
  is: 1930000000000000007
  says: "the contract holds 1.93 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: push-plain/push-coded at block 18,733,373: 0.1595 ETH to a plain requester, nothing to a storage-writing one while executeRequest succeeds; governor sets only parameters"
  claims: "2097d4c4915ce5b83764be797a3289798d361b513af5af4537c414a38b8a4715"
related: []
---

## What happens

Kleros's token list holds the deposits of people who ask to add or remove a token, and pays them back with send in a call someone else can make. It clears the claim first, so if the user's account has code that can't take the 2,300-gas stipend, the ETH stays here and the user can't claim it again.

## Evidence

- [executeRequest](https://etherscan.io/address/0xebcf3bca271b26ae4b162ba560e243055af0e679#code) is open to all callers; [a refund](https://etherscan.io/tx/0xd1b8cf1836974f38860bd483a5f3b165a7e6825fee834b97c9b5cd68e6da5070) in block 18,733,374 was sent by a third party's bot and paid the requester 0.1595 ETH.
- [withdrawFeesAndRewards](https://etherscan.io/address/0xebcf3bca271b26ae4b162ba560e243055af0e679#code) is public for any beneficiary: it clears the contributions, then sends the reward without checking the result.

## Reviewer notes

### Mechanism

executeRequest (line 1591) resolves an unchallenged request and calls withdrawFeesAndRewards for its requester. withdrawFeesAndRewards (1520-1551) is public for any beneficiary: it computes the reward from round.contributions, clears them (1538-1539, or 1546 for a ruling) and pays with _beneficiary.send(reward) (1550), ignoring the result. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. The user can call it too, but another caller may come first: the refund in block 18,733,374 was sent by a third party's bot through 0x82458d1c. The governor's functions change parameters only; no function sends ETH elsewhere. New requests are still accepted.

### Checks

- eth_getCode at block 26,709,000: 18,413 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0xebcf3bca271b26ae4b162ba560e243055af0e679: verified, name ArbitrableTokenList
- value at block 26,709,000: 1.93 ETH + 1 priced token = $3,033
- Executed as read-only calls at the block before a real refund, from a stand-in for the sender: the refund arrives while the requester has no code, and does not once it has code that writes storage.
- Ruled out: a rescue by the governor: its functions set deposits, periods, the arbitrator and the governor.
- Not read: how much of the 1.93 ETH is still claimable. #4209 left this contract out because no request was open and the user can withdraw itself; Proof of Humanity, with the same code path, was filed later, so this follows it.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40: Kleros list contracts, first met through a clone created after block 26,438,999.
- 2026-12-25: confirmed (#5440): the refund in block 18,733,374 re-run before and after, with storage-writing code at the requester: 0.1595 ETH arrives, then nothing while the call succeeds. The governor cannot move ETH. INFORMATIONAL under R3: only the user who takes code loses.
