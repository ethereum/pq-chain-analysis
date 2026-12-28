---
id: lightgeneralizedtcr-2acf59a4-stipend-locked-payout
format: 2
title: "Kleros light list refunds deposits by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's deposit is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x2acf59a420ca888f46d46974f62570f8a38cd4da"
  name: "LightGeneralizedTCR"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2acf59a420ca888f46d46974f62570f8a38cd4da#code
  proxy_of: "0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8"
  copies: 22
  family: '0x6e9e7ce9003a73a71c851cdb193517f8d442fc5455663df315809aa80c579550'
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
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded user loses its refund today."
evidence_level: source
checks:
- id: execute
  source: "0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8"
  file: LightGeneralizedTCR.sol
  line: 804
  has: "function executeRequest(bytes32 _itemID) external {"
  says: "anyone may execute a request once its challenge period has passed"
  for: [what, evidence-1, justification]
- id: requester
  source: "0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8"
  file: LightGeneralizedTCR.sol
  line: 832
  has: "request.requester.send(sumDeposit);"
  says: "the deposit goes back to the requester by a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: withdraw
  source: "0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8"
  file: LightGeneralizedTCR.sol
  line: 760
  has: "function withdrawFeesAndRewards("
  says: "the withdrawal of appeal fees takes any beneficiary"
  for: [evidence-2, justification]
- id: zero
  source: "0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8"
  file: LightGeneralizedTCR.sol
  lines: [791, 792]
  has: "round.contributions[_beneficiary][uint256(Party.Requester)] = 0;"
  says: "the user's contributions are cleared before the payment"
  for: [evidence-2]
- id: send
  source: "0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8"
  file: LightGeneralizedTCR.sol
  line: 795
  has: "_beneficiary.send(reward);"
  says: "the reward goes out by a send whose result is not checked"
  for: [evidence-2, action]
- id: clone
  code: "0x2acf59a420ca888f46d46974f62570f8a38cd4da"
  is: contract
  bytes: 45
  says: "the list is a fixed clone of the light list code"
  for: [upgradeable, notes]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73e66f7f8abef94c22e02fdc075fd5da5a0c5ba22531611fe0527fe9c24166773f0c50d47ffb7b2fef2b05ef650d8794d37940540be3bb7978bb096000527f4c47b8c50000000000000000000000000000000000000000000000000000000060205260006000602460006000732acf59a420ca888f46d46974f62570f8a38cd4da5af161200052611fe05173e66f7f8abef94c22e02fdc075fd5da5a0c5ba2253103612020526040612000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000015132008cc26b4"
  at: 25641075
  says: "before the real payout in block 25,641,076, a third party's call pays the user 0.005932 ETH"
  for: [what, evidence-1, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73e66f7f8abef94c22e02fdc075fd5da5a0c5ba22531611fe0527fe9c24166773f0c50d47ffb7b2fef2b05ef650d8794d37940540be3bb7978bb096000527f4c47b8c50000000000000000000000000000000000000000000000000000000060205260006000602460006000732acf59a420ca888f46d46974f62570f8a38cd4da5af161200052611fe05173e66f7f8abef94c22e02fdc075fd5da5a0c5ba2253103612020526040612000f3"
    "0xe66f7f8abef94c22e02fdc075fd5da5a0c5ba225":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 25641075
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-1, justification, action]
- id: refund-tx
  tx: "0x0f9c074fe85d9e34777094607caf57ca927e0536536cd01e791fe394558893be"
  to: "0x2acf59a420ca888f46d46974f62570f8a38cd4da"
  ok: true
  says: "the request was executed in block 25,641,076 by an account other than the requester"
  for: [evidence-1]
- id: arbitrator
  call: "0x2acf59a420ca888f46d46974f62570f8a38cd4da"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2acf59a420ca888f46d46974f62570f8a38cd4da"]
  is: 0
  says: "the contract holds 0 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: push checks at block 25,641,075: 0.005932 ETH plain, nothing coded; requester.send(sumDeposit) unchecked (832); governor and relayer functions move no ETH"
  claims: "34ca844f2fcd9fac3192a80e11d9cfc7d994f483ab5fdca0f72fb75cbbc9a9e1"
related: []
---

## What happens

This Kleros light list takes a deposit with each request to add or remove an entry, and returns it with send in a call someone else can make. It clears the deposit first, so if the requester's account has code that can't take the 2,300-gas stipend, the ETH stays here and can't be claimed again.

## Evidence

- [executeRequest](https://etherscan.io/address/0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8#code) is open to all callers; in block 25,641,076 [an account other than the requester](https://etherscan.io/tx/0x0f9c074fe85d9e34777094607caf57ca927e0536536cd01e791fe394558893be) sent it, and the requester got 0.0059 ETH.
- [withdrawFeesAndRewards](https://etherscan.io/address/0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8#code) pays appeal fees back for any beneficiary: it clears the contributions, then sends without checking the result.

## Reviewer notes

### Mechanism

A 45-byte clone of 0x2ce3f8c1, with no admin of the code. executeRequest (line 804) closes an unchallenged request, sets item.sumDeposit to 0 and pays it with request.requester.send (832), ignoring the result. rule (from line 845) pays the winner, or both sides, the same way in the arbitrator's call (889-898). withdrawFeesAndRewards (760-798) is external for any beneficiary: it clears the contributions (791-792) and sends the reward (795). A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. No function sends ETH elsewhere. The list holds no ETH at the block and still accepts requests, so the next deposit is at stake.

### Checks

- eth_getCode at block 26,709,000: 45 bytes
- EIP-1167 clone of 0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,709,000: no answer
- Etherscan for 0x2acf59a420ca888f46d46974f62570f8a38cd4da: verified, name LightGeneralizedTCR
- Sourcify for 0x2ce3f8c16da2bcb45ad0ccbbd82151b0c04eccc8: verified, name LightGeneralizedTCR
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block before a real refund, from a stand-in for the sender: the refund arrives while the requester has no code, and does not once it has code that writes storage.
- Ruled out: a rescue by the governor: its functions set deposits, periods, the arbitrator and addresses of related lists.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40: its code was cloned again after block 26,438,999. This clone is the last one that paid a refund.
- 2026-12-25: confirmed (#5440): the refund in block 25,641,076 re-run with storage-writing code at the requester: 0.005932 ETH arrives without code, nothing with it while the call succeeds. The governor cannot move ETH. INFORMATIONAL under R3: only the requester who takes code loses.
