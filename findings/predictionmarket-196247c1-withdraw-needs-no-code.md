---
id: predictionmarket-196247c1-withdraw-needs-no-code
format: 2
title: 'Winners whose account has code cannot claim their HILO winnings'
status: confirmed
severity: INFORMATIONAL
justification: 'The only payout of a winning bet refuses an account with code; 2 accounts with open winnings already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x196247c168f1b94d969cf24f044c1fba9d394b48"
  name: "PredictionMarket"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x196247c168f1b94d969cf24f044c1fba9d394b48#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2d655a1e22a82bc64d40142837f38afc5e7076b8"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Claim open winnings before the account moves to code; a delegated account can clear its delegation first and then claim.'
evidence_level: onchain
checks:
- id: gate
  source: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  file: contracts/PredictionMarket.sol
  line: 115
  has: require(!_isContract(msg.sender), "Contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 41
  has: return account.code.length > 0;
  says: the check reads the account's code size
  for:
  - what
  - evidence-1
- id: exit-claim
  source: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  file: contracts/PredictionMarket.sol
  lines:
  - 218
  - 220
  has: notContract
  says: claim carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  file: contracts/PredictionMarket.sol
  line: 255
  has: token.safeTransfer(msg.sender, reward);
  says: the winnings are paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  data: '0x6ba4c1380000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c800000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000000d3'
  from: '0x4cbf31151224b5bc9c2778419a66a7114f868498'
  is: 0x
  says: a winner without code can claim its winnings
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  data: '0x6ba4c1380000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c800000000000000000000000000000000000000000000000000000000000000d100000000000000000000000000000000000000000000000000000000000000d3'
  from: '0x4cbf31151224b5bc9c2778419a66a7114f868498'
  override:
    '0x4cbf31151224b5bc9c2778419a66a7114f868498':
      code: '0x00'
  reverts_with: Contract not allowed
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-code
  code: '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97'
  is: delegation
  says: that winner's account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: open
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  fn: claimable(uint256,address)(bool)
  args:
  - 197
  - '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97'
  is: true
  says: 0xfc8433e7 can still claim its winnings of round 197
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  data: '0x6ba4c1380000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c5'
  from: '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97'
  reverts_with: Contract not allowed
  says: that account's own claim is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  data: '0x6ba4c1380000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c5'
  from: '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97'
  override:
    '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xbb9fd9fa4863c03c574007ff3370787b9ce65ff6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  is: 391841088612924289829484
  says: the contract holds 391,841.09 HILO
  for:
  - whose
  - notes
- id: their-ledger
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  fn: 'ledger(uint256,address)(uint8,uint256,bool)'
  args:
  - 197
  - '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97'
  is:
  - 1
  - 12500000000000000000000
  - false
  says: '0xfc8433e7 has a 12,500 HILO bear bet on round 197, unclaimed'
  for:
  - evidence-2
  - notes
- id: their2-code
  code: '0x786f1476582fa1aa66bbb7a64e77ee677d75990d'
  is: delegation
  says: 'the second winner with code has a delegation'
  for:
  - notes
- id: their2-open
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  fn: 'claimable(uint256,address)(bool)'
  args:
  - 100
  - '0x786f1476582fa1aa66bbb7a64e77ee677d75990d'
  is: true
  says: '0x786f1476 can still claim its winnings of round 100'
  for:
  - notes
- id: their2-ledger
  call: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  fn: 'ledger(uint256,address)(uint8,uint256,bool)'
  args:
  - 100
  - '0x786f1476582fa1aa66bbb7a64e77ee677d75990d'
  is:
  - 1
  - 2000000000000000000000
  - false
  says: '0x786f1476 has a 2,000 HILO bear bet on round 100, unclaimed'
  for:
  - notes
- id: recover-token
  source: '0x196247c168f1b94d969cf24f044c1fba9d394b48'
  file: 'contracts/PredictionMarket.sol'
  line: 385
  has: 'require(_token != address(token), "Cannot be prediction token address");'
  says: 'the owner cannot recover the bet token'
  for:
  - notes

- id: head-code
  code: '0xfc8433e78f40b0dab7ce2e026c79837aa1818e97'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: claim(uint256[]) carries notContract reading account.code.length, pays msg.sender its bets and winnings, and reverts with 'Contract not allowed' once the caller has code. The contract holds 391,841.09 HILO; two winners have EIP-7702 delegations, 0xfc8433e7 (12,500 HILO bear bet on round 197) and 0x786f1476 (2,000 HILO bear bet on round 100), both claimable today and refused for their coded account, passing once the delegation is cleared; recoverToken refuses the bet token. No other card covers this address."
  claims: "98cc46d42e8d09207c99a7be95d7232c052382c6b3262cb4df51aff2f5801102"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "b16c4649c4bcf4008187eb3638f26e238d4b670e64ad1e8e9b4a69c6ba943c3f"
related: []
---

## What happens

In this betting market users bet HILO on a price going up or down. A winner has to claim its winnings itself, and that call refuses an account that has code. A winner whose account moves to code can no longer claim what it won. 2 accounts with open winnings already have code.

## Evidence

- [claim](https://etherscan.io/address/0x196247c168f1b94d969cf24f044c1fba9d394b48#code) refuses any caller that has code. No other function pays a bet back to its owner.
- [A winner](https://etherscan.io/address/0xfc8433e78f40b0dab7ce2e026c79837aa1818e97) with an unclaimed winning bet already has code, a delegation. Its claim is refused today.

## Reviewer notes

### Mechanism

claim(uint256[]) carries notContract, which reads the caller's code size, and pays the caller its bets and winnings of the rounds it names. betBull and betBear carry the check too. The owner can't move the bet token: recoverToken refuses it.

At the block, 14 accounts have open winning bets, 219,969.85 HILO staked on them; 2 of these accounts have code, both EIP-7702 delegations: 0xfc8433e7 (12,500 HILO on round 197) and 0x786f1476 (2,000 HILO on round 100). The contract holds 391,841.09 HILO. A delegated account can clear its delegation with its key and then claim; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the accounts with code still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x4cbf3115, which has no code, can claim, and is refused once it has one byte of code. 0xfc8433e7 is refused as it is.
- Every bet and claim in the contract's transactions was listed, and each unclaimed bet checked with claimable at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 14 accounts; at 26,699,774, 2 have EIP-7702 delegations: 0xfc8433e78f40b0dab7ce2e026c79837aa1818e97, 0x786f1476582fa1aa66bbb7a64e77ee677d75990d.
