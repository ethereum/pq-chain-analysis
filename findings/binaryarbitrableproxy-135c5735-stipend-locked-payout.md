---
id: binaryarbitrableproxy-135c5735-stipend-locked-payout
format: 2
title: "Kleros dispute proxy pays appeal rewards by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  name: "BinaryArbitrableProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x135c573503f70dc290b1d60fe2e7f7eb114febd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 880
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded backer loses its reward today."
evidence_level: source
checks:
- id: withdraw
  source: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  file: BinaryArbitrableProxy.sol
  line: 319
  has: "function withdrawFeesAndRewards(uint _localDisputeID, address payable _contributor, uint _roundNumber) public {"
  says: "anyone may withdraw for any contributor"
  for: [what, evidence-1, justification]
- id: zero
  source: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  file: BinaryArbitrableProxy.sol
  lines: [330, 331]
  has: "round.contributions[_contributor][uint8(Party.Requester)] = 0;"
  says: "the user's contributions are cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  file: BinaryArbitrableProxy.sol
  line: 352
  has: "_contributor.send(reward);"
  says: "the payment is a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: all
  source: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  file: BinaryArbitrableProxy.sol
  line: 359
  has: "function withdrawFeesAndRewardsForAllRounds(uint _localDisputeID, address payable _contributor) external {"
  says: "anyone may withdraw all rounds for any contributor"
  for: [evidence-2]
- id: once
  source: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  file: BinaryArbitrableProxy.sol
  line: 365
  has: "withdrewAlready[_localDisputeID][_contributor] = true;"
  says: "a second withdrawal of all rounds is refused"
  for: [evidence-2, notes]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7321d05071ca08593e13cd3afd0b4869537e015c9231611fe0527f087e03af000000000000000000000000000000000000000000000000000000006000527f0000003300000000000000000000000021d05071ca08593e13cd3afd0b4869536020527f7e015c92000000000000000000000000000000000000000000000000000000006040526000600060446000600073135c573503f70dc290b1d60fe2e7f7eb114febd65af161200052611fe0517321d05071ca08593e13cd3afd0b4869537e015c923103612020526040612000f3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000a2fb11c712300000"
  at: 10920283
  says: "before the real payout in block 10,920,284, a third party's call pays the user 11.74 ETH"
  for: [what, evidence-2, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x7321d05071ca08593e13cd3afd0b4869537e015c9231611fe0527f087e03af000000000000000000000000000000000000000000000000000000006000527f0000003300000000000000000000000021d05071ca08593e13cd3afd0b4869536020527f7e015c92000000000000000000000000000000000000000000000000000000006040526000600060446000600073135c573503f70dc290b1d60fe2e7f7eb114febd65af161200052611fe0517321d05071ca08593e13cd3afd0b4869537e015c923103612020526040612000f3"
    "0x21d05071ca08593e13cd3afd0b4869537e015c92":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 10920283
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-2, justification, action]
- id: arbitrator
  call: "0x135c573503f70dc290b1d60fe2e7f7eb114febd6"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x135c573503f70dc290b1d60fe2e7f7eb114febd6"]
  is: 560000000000000000
  says: "the contract holds 0.56 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: push checks at block 10,920,283: 11.744 ETH arrives plain, nothing coded; withdrawFeesAndRewards clears contributions (330-331) and sends unchecked (352); marks paid (365)"
  claims: "adbb2b5732a4b237d4474b483fc5aaf510cd8ef03e152d67dec49de1ed34ed65"
related: []
---

## What happens

People pay appeal fees here to back a side of a Kleros dispute, and get rewards or refunds back by send, in a call someone else can make. The claim is cleared first, so if the backer's account has code that can't take the 2,300-gas stipend, the ETH stays here and can't be claimed again.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0x135c573503f70dc290b1d60fe2e7f7eb114febd6#code) is public for any contributor: it clears the contributions, then sends the reward without checking the result.
- [withdrawFeesAndRewardsForAllRounds](https://etherscan.io/address/0x135c573503f70dc290b1d60fe2e7f7eb114febd6#code) is open to anyone and works once per user; run just before a real payout of 11.74 ETH, it pays nothing to a coded account.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (lines 319-353) needs only a ruled dispute. It computes the contributor's share, clears round.contributions (330-331, 342-343 or 349) and pays with _contributor.send(reward) (352), ignoring the result. withdrawFeesAndRewardsForAllRounds (359-365) does it for every round and then marks the user as paid. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. A user can call it first, but so can another caller. No function sends ETH elsewhere.

### Checks

- eth_getCode at block 26,709,000: 9,076 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x135c573503f70dc290b1d60fe2e7f7eb114febd6: verified, name BinaryArbitrableProxy
- value at block 26,709,000: 0.56 ETH + 0 priced tokens = $880
- Executed as read-only calls at block 10,920,283, before a real payout, from a stand-in for the sender: 11.744 ETH arrives while the user has no code, and nothing once it has code that writes storage.
- The past payouts read were sent by the payees themselves.
- Not read: whether the 0.56 ETH is still claimable.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, with the Kleros list contracts.
- 2026-12-25: confirmed (#5440): the payout before block 10,920,284 re-run with storage-writing code at the user: 11.744 ETH arrives without code, nothing with it while the call succeeds, and the user is then marked as paid. No other function sends ETH. INFORMATIONAL under R3: only the backer who takes code loses.
