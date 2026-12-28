---
id: arbitrableaddresslist-916deab8-stipend-locked-payout
format: 2
title: "Kleros address list refunds deposits by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x916deab80dfbc7030277047cd18b233b3ce5b4ab"
  name: "ArbitrableAddressList"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x916deab80dfbc7030277047cd18b233b3ce5b4ab#code
  proxy_of:
  copies: 2
  family: '0x8c272e4ba4e9d7960538d60f737c91e693f4f7c00f287b11fc2060d0b0af8933'
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded user loses its refund today."
evidence_level: source
checks:
- id: withdraw
  source: "0x916deab80dfbc7030277047cd18b233b3ce5b4ab"
  file: ArbitrableAddressList.sol
  line: 597
  has: "function withdrawFeesAndRewards(address _beneficiary, address _address, uint _request, uint _round) public {"
  says: "anyone may withdraw for any beneficiary"
  for: [what, evidence-1, justification]
- id: zero
  source: "0x916deab80dfbc7030277047cd18b233b3ce5b4ab"
  file: ArbitrableAddressList.sol
  lines: [615, 616]
  has: "round.contributions[_beneficiary][uint(Party.Requester)] = 0;"
  says: "the user's contributions are cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0x916deab80dfbc7030277047cd18b233b3ce5b4ab"
  file: ArbitrableAddressList.sol
  line: 627
  has: "_beneficiary.send(reward); // It is the user responsibility to accept ETH."
  says: "the payment is a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: execute
  source: "0x916deab80dfbc7030277047cd18b233b3ce5b4ab"
  file: ArbitrableAddressList.sol
  line: 668
  has: "function executeRequest(address _address) external {"
  says: "anyone may execute a request once its challenge period has passed"
  for: [what, evidence-2]
- id: push-plain
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73503c671dedbcad5470c58a80a52d9f8ce9a2388631611fe0527f84a23434000000000000000000000000503c671dedbcad5470c58a80a52d9f8c6000527fe9a23886000000000000000000000000ddd460bbd9f79847ea08681563e8a9696020527f6867210c000000000000000000000000000000000000000000000000000000006040527f00000000000000000000000000000000000000000000000000000000000000006060527f00000005000000000000000000000000000000000000000000000000000000006080527f000000000000000000000000000000000000000000000000000000000000000060a0527f000000000000000000000000000000000000000000000000000000000000000060c0526000600060c46000600073916deab80dfbc7030277047cd18b233b3ce5b4ab5af161200052611fe05173503c671dedbcad5470c58a80a52d9f8ce9a238863103612020526040612000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000"
  at: 8190018
  says: "before the real payout in block 8,190,019, a third party's call pays the user 2 ETH"
  for: [what, evidence-1, justification, action]
- id: push-coded
  call: "0x00000000219ab540356cbb839cbe05303d7705fa"
  data: "0x00000000"
  override:
    "0x00000000219ab540356cbb839cbe05303d7705fa":
      code: "0x73503c671dedbcad5470c58a80a52d9f8ce9a2388631611fe0527f84a23434000000000000000000000000503c671dedbcad5470c58a80a52d9f8c6000527fe9a23886000000000000000000000000ddd460bbd9f79847ea08681563e8a9696020527f6867210c000000000000000000000000000000000000000000000000000000006040527f00000000000000000000000000000000000000000000000000000000000000006060527f00000005000000000000000000000000000000000000000000000000000000006080527f000000000000000000000000000000000000000000000000000000000000000060a0527f000000000000000000000000000000000000000000000000000000000000000060c0526000600060c46000600073916deab80dfbc7030277047cd18b233b3ce5b4ab5af161200052611fe05173503c671dedbcad5470c58a80a52d9f8ce9a238863103612020526040612000f3"
    "0x503c671dedbcad5470c58a80a52d9f8ce9a23886":
      code: "0x60005460010160005560006000f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  at: 8190018
  says: "the same with code at that account that needs more than 2,300 gas: the call succeeds and nothing arrives"
  for: [what, evidence-1, justification, action]
- id: arbitrator
  call: "0x916deab80dfbc7030277047cd18b233b3ce5b4ab"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x916deab80dfbc7030277047cd18b233b3ce5b4ab"]
  is: 2
  says: "the contract holds 2e-18 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawFeesAndRewards and executeRequest are public, clear the contribution, then pay the stored beneficiary with an unchecked send; the push checks show a coded payee receives nothing."
  claims: "b41fbc01dbd6d89b19ef1586334af91e2ce8342ef29fb87c69aa072d0676b279"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The payout is a send in a call another party can make, the claim is cleared before it, and every check re-reads at the block; the card now names no family, with copies 1."
  claims: "d452236b4679fd30b4b3a1e28a655e09b15884aafbb6c64275295ddd89b29c4e"
related: []
---

## What happens

This Kleros list takes a deposit from people who ask to add or remove an address, and pays it back with send in a call someone else can make. It clears the claim first, so if the user's account has code that can't take the 2,300-gas stipend, the ETH stays here and can't be claimed again.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0x916deab80dfbc7030277047cd18b233b3ce5b4ab#code) is public for any beneficiary: it clears the contributions, then sends the reward without checking the result.
- [executeRequest](https://etherscan.io/address/0x916deab80dfbc7030277047cd18b233b3ce5b4ab#code) is open to anyone and refunds the requester the same way. The list holds only 2 wei now.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (line 597) is public for any beneficiary: it computes the reward from round.contributions, clears them (615-616, or 623 for a ruling) and pays with _beneficiary.send(reward) (627), ignoring the result. executeRequest (668) resolves an unchallenged request and calls it for the requester. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. A user can call first, but so can anyone else. The governor's functions change parameters only; no function sends ETH elsewhere. The list holds no ETH now and still takes requests, so the next deposit is at stake.

### Checks

- eth_getCode at block 26,709,000: 16,538 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x916deab80dfbc7030277047cd18b233b3ce5b4ab: verified, name ArbitrableAddressList
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Executed as read-only calls at the block before a real payout, from a stand-in for the sender: the ETH arrives while the payee has no code, and does not once it has code that writes storage.
- Ruled out: a rescue by the governor: its functions set deposits, periods, the arbitrator and the governor.
- Quiet: the last transaction read is in block 8,444,428.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, for the Kleros address lists (the lead's ruling on #209, 21:04: one card per code).
- 2026-12-26: confirmed (#5489): withdrawFeesAndRewards and executeRequest re-read in the verified source: both pay a stored user by an unchecked send that a caller other than the payee can trigger, and the claim is cleared first. INFORMATIONAL under R3: only the payee that takes code loses.
