---
id: proofofhumanity-c5e9ddeb-stipend-locked-payout
format: 2
title: 'Proof of Humanity pays deposits and rewards back by a send anyone triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Anyone may run the payout and loses nothing if it fails; a coded beneficiary''s claim is zeroed and the ETH stays.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb"
  name: "ProofOfHumanity"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 62530
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay out with call, or keep a failed amount claimable, in a new deployment; a coded beneficiary loses its refund today.'
evidence_level: source
checks:
- id: execute
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  line: 961
  has: 'function executeRequest(address _submissionID) external {'
  says: 'anyone may execute a request once its challenge period has passed'
  for: [what, evidence-1, justification]
- id: requester
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  line: 974
  has: 'requester = address(uint160(_submissionID));'
  says: 'a registration pays back the submission''s own address'
  for: [what, evidence-1]
- id: auto
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  line: 987
  has: 'withdrawFeesAndRewards(requester, _submissionID, requestID, 0, 0); // Automatically withdraw for the requester.'
  says: 'executing a request pays the requester in the executor''s transaction'
  for: [what, evidence-1, justification]
- id: withdraw
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  line: 1032
  has: 'function withdrawFeesAndRewards(address payable _beneficiary, address _submissionID, uint _requestID, uint _challengeID, uint _round) public {'
  says: 'anyone may withdraw for any beneficiary'
  for: [what, evidence-2, justification]
- id: zero
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  lines: [1063, 1064]
  has: 'round.contributions[_beneficiary][uint(Party.Requester)] = 0;'
  says: 'the beneficiary''s contributions are zeroed before the payment'
  for: [what, evidence-2, justification]
- id: send
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  line: 1065
  has: '_beneficiary.send(reward);'
  says: 'the payment is a send whose result is not checked'
  for: [what, evidence-1, evidence-2, justification, action]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb']
  is: 41703383103101011006
  says: 'the contract holds 41.703383103101011006 ETH'
  for: [whose, notes]
- id: counter
  call: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  fn: submissionCounter()(uint256)
  is: 20740
  says: '20,740 submissions have been made'
  for: [notes]
- id: balance-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb']
  is: 41814383103101011006
  at: 26577754
  says: 'a block earlier the contract held 0.111 ETH more: a payout ran in block 26,577,755'
  for: [notes]
- id: governor
  call: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  fn: governor()(address)
  is: '0x327a29fce0a6490e4236240be176daa282eccfdf'
  says: 'the governor that sets parameters'
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeRequest and withdrawFeesAndRewards pay the beneficiary by unchecked send, zeroing the claim first; the governor has no ETH path; 41.703 ETH held."
  claims: "127721ca69c5c0c60028acf42c6479e7476655387cdfa175574c1510bc9e6e6c"
related:
- proofofhumanity-c5e9ddeb-signed-shortcut-lost
---

## What happens

Proof of Humanity keeps registration deposits and crowdfunded fees, and pays them back with send. Anyone may execute a request or withdraw for a beneficiary; the claim is zeroed first, so if the beneficiary's account has code that can't take the 2,300-gas stipend, the ETH stays here unclaimed.

## Evidence

- [executeRequest](https://etherscan.io/address/0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb#code) is open to anyone and ends by paying the requester, the submission's own address, with an unchecked send in the executor's transaction.
- [withdrawFeesAndRewards](https://etherscan.io/address/0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb#code) is public, zeroes the beneficiary's contributions, then sends the reward without checking the result.

## Reviewer notes

### Mechanism

executeRequest (lines 961-988) is external: after the challenge period it resolves the request, takes the requester as the submission's own address for a registration (line 974) or the stored requester for a removal (line 977), and calls withdrawFeesAndRewards for it (line 987). withdrawFeesAndRewards (lines 1032-1066) is public for any beneficiary: it computes the reward from round.contributions, sets both contributions to 0 (lines 1063-1064) and pays with _beneficiary.send(reward) (line 1065), ignoring the result. A send to an account whose code needs more than 2,300 gas fails, the caller's transaction still succeeds, and the reward stays in the contract with the claim already zeroed; nothing records it again. Anyone may execute requests and withdraw for others, so the beneficiary's account is cold in a transaction it did not send. The governor's functions change parameters only; no function sends ETH elsewhere. At the block the contract holds 41.703 ETH of deposits, fees and rewards; submissionCounter is 20,740 and 0.111 ETH left it in block 26,577,755, so payouts still run.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: an owner or governor rescue: governor functions (lines 520-640) set parameters, the arbitrator and the governor; there is no selfdestruct and no other ETH transfer besides contribute's refund of excess to msg.sender.
- Ruled out: a beneficiary that can always pre-empt: it can call withdrawFeesAndRewards itself, but anyone may call first once the request resolves.
- Not read: how much of the 41.7 ETH is still claimable versus already stranded by earlier failed sends.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
