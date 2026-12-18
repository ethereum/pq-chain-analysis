---
id: safetransfer-d8133a15-signed-shortcut-lost
format: 2
title: "SafeTransfer ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  name: SafeTransfer
  code: verified
  code_url: https://etherscan.io/address/0xd8133a158d4a45e230560656fe5cd2c209ef7a72#code
  copies: 2
  family: 9f180e265f148c173a12a0251682f6d9
  upgradeable: 'no'
value:
  usd: 1436
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: ecrec
  source: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  file: SafeTransfer.sol
  line: 1684
  has: '== from, "SafeTransfer: wrong signature"'
  says: hiddenCollect requires the recovered address to equal the sender
  for:
  - evidence-1
  - justification
  - what
- id: collect-fn
  source: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  file: SafeTransfer.sol
  lines:
  - 1669
  - 1682
  has: onlyActivator()
  says: hiddenCollect is called by an activator, with the sender's signature as argument
  for:
  - what
- id: collect-sel
  selector: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  fn: hiddenCollect(address,address,uint256,uint256,bytes32,bytes,uint8,bytes32,bytes32)
  says: the deployed code has hiddenCollect
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: retrieve-fn
  source: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  file: SafeTransfer.sol
  lines:
  - 1656
  - 1666
  has: function hiddenRetrieve(
  says: hiddenRetrieve needs no signature and no activator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: retrieve-xfer
  source: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  file: SafeTransfer.sol
  line: 1665
  has: msg.sender.transfer(value);
  says: hiddenRetrieve pays the sender with a 2,300-gas transfer
  for: [action, evidence-2, what, justification, notes, whose]
- id: retrieve-sel
  selector: '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  fn: hiddenRetrieve(bytes32,uint256)
  says: the deployed code has hiddenRetrieve
  for:
  - evidence-2
  - what
- id: balance-26438999
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  is: '795681100000000000'
  says: the contract holds 0.7956811 ETH at the pinned block
  for:
  - what
- id: balance-26000000
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd8133a158d4a45e230560656fe5cd2c209ef7a72'
  at: 26000000
  is: '795681100000000000'
  says: 'the same balance 438,999 blocks earlier: no deposit or withdrawal in that time'
  for:
  - what
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d8133a15, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: a sender cannot collect (hiddenCollect is onlyActivator); say the sender retrieves, or
    asks an activator to collect; idleness: the card does not say the contract is idle; the ETH balance is unchanged
    between block 26,000,000 and 26,438,999 (checks balance-26000000, balance-26438999) (the card was edited after
    this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SafeTransfer senders whose accounts take real code lose signed collects. SafeTransfer pays a hidden
    transfer only on the sender''s own signature. A sender whose account takes real code loses that signed path;
    a 7702 delegation works. The sender can take an ETH deposit back, by a 2,300-gas transfer its new code may refuse.
    Its ETH is unchanged since block 26M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact funds-locked,
    whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hiddenCollect requires ecrecover == from (SafeTransfer.sol:1684), no ERC-1271 selector, and hiddenRetrieve is the direct exit; all checks ok."
  claims: "a58309e093d545ab7ffc3b2a654c93c5bda359bd8e546d170a08824028297e09"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "a1a5a050c53bec819343185a3702a1b0b76459e5f7e16088c7fcf138ffa79a6c"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hiddenRetrieve returns the sender's deposit by transfer. A vouch does not raise that 2,300-gas stipend."
  claims: "2bef56c9b2e6d3ab40cf4e0609b3c1961b8b792a1caec49872902feaa8d57afd"
related: []
---

## What happens

The depositor can retrieve without a signature. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [hiddenCollect](https://etherscan.io/address/0xd8133a158d4a45e230560656fe5cd2c209ef7a72#code) requires ecrecover to equal the sender; the code has no ERC-1271 path.
- [hiddenRetrieve](https://etherscan.io/address/0xd8133a158d4a45e230560656fe5cd2c209ef7a72#code) returns the deposit to the sender with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

The depositor can retrieve without a signature. hiddenRetrieve pays the sender with a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
