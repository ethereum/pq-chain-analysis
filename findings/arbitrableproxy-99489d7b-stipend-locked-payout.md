---
id: arbitrableproxy-99489d7b-stipend-locked-payout
format: 2
title: "Kleros dispute resolver pays rewards by a send someone else can trigger"
status: confirmed
severity: INFORMATIONAL
justification: "Anyone may trigger the payout and loses nothing if it fails; a coded user's claim is cleared and the ETH stays."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-25
block: 26709000
contract:
  address: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  name: "ArbitrableProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf#code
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
action: "Pay with call, or keep a failed amount claimable, in a new deployment; a coded backer would lose its reward."
evidence_level: source
checks:
- id: withdraw
  source: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  file: /contracts/ArbitrableProxy.sol
  lines: [180, 185]
  has: ") public override returns (uint256 amount) {"
  says: "anyone may withdraw for any contributor"
  for: [what, evidence-1, justification]
- id: zero
  source: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  file: /contracts/ArbitrableProxy.sol
  line: 194
  has: "round.contributions[_contributor][_ruling] = 0;"
  says: "the user's contribution is cleared before the payment"
  for: [what, evidence-1, justification]
- id: send
  source: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  file: /contracts/ArbitrableProxy.sol
  line: 195
  has: "_contributor.send(amount);"
  says: "the payment is a send whose result is not checked"
  for: [what, evidence-1, justification, action]
- id: fund
  source: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  file: /contracts/ArbitrableProxy.sol
  line: 106
  has: "function fundAppeal(uint256 _localDisputeID, uint256 _ruling) external payable override returns (bool fullyFunded) {"
  says: "anyone may pay appeal fees for a side"
  for: [what, evidence-2]
- id: all
  source: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  file: /contracts/ArbitrableProxy.sol
  lines: [162, 166]
  has: ") external override {"
  says: "anyone may withdraw all rounds for any contributor"
  for: [notes]
- id: used
  tx: "0xe9440e758dc7b382d3d37ae1cc2cfef703d0d6c82b171ab0a9f7496dd484e6fb"
  to: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  ok: true
  says: "a dispute was opened here in block 26,607,372"
  for: [evidence-2, notes]
- id: arbitrator
  call: "0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"
  fn: "arbitrator()(address)"
  is: "0x988b3a538b618c7a603e1c11ab82cd16dbe28069"
  says: "disputes go to Kleros's live court contract"
  for: [notes]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf"]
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawFeesAndRewards (ArbitrableProxy.sol:180-195) is public for any contributor, clears the claim, then sends unchecked; no other function sends ETH"
  claims: "cb3c7caa6c05941686a4e48f09df6f7ed341070de28439642152c68f852d1a81"
related: []
---

## What happens

People pay appeal fees here to back a side of a Kleros dispute, and get rewards or refunds back by send, in a call someone else can make. The claim is cleared first, so if the backer's account has code that can't take the 2,300-gas stipend, the ETH stays here and can't be claimed again.

## Evidence

- [withdrawFeesAndRewards](https://etherscan.io/address/0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf#code) is public for any contributor: it clears the contribution, then sends the amount without checking the result.
- [A dispute](https://etherscan.io/tx/0xe9440e758dc7b382d3d37ae1cc2cfef703d0d6c82b171ab0a9f7496dd484e6fb) was opened here in block 26,607,372, so appeal fees can still be paid in. It holds no ETH now.

## Reviewer notes

### Mechanism

withdrawFeesAndRewards (lines 180-199) needs only a ruled dispute. It computes the contributor's amount, clears round.contributions (194) and pays with _contributor.send(amount) (195), ignoring the result; withdrawFeesAndRewardsForAllRounds (162-171) loops over it. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction succeeds, and nothing records the claim again. fundAppeal (106) is where users pay in. No function sends ETH elsewhere. A dispute was opened here in block 26,607,372, and the contract holds no ETH at the block.

### Checks

- eth_getCode at block 26,709,000: 8,670 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,709,000: no answer
- Sourcify for 0x99489d7bb33539f3d1a401741e56e8f02b9ae0cf: verified, name ArbitrableProxy
- value at block 26,709,000: 0.00 ETH + 0 priced tokens = $0
- Not executed: no user payout exists to replay; the payout code is the same as in realitio-v2-1-arbitratorwithappeals-f72cfd1b, which was.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26709000.
- 2026-12-25: #5413: filed as a candidate under PQ-40, with the Kleros list contracts.
- 2026-12-25: confirmed (#5440): the withdrawal and appeal lines re-read in the verified source; the push is open to callers other than the backer, the claim is cleared before an unchecked send, and no other function sends ETH. INFORMATIONAL under R3: only the backer who takes code loses.
