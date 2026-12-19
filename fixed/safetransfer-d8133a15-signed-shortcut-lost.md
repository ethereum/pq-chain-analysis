---
id: safetransfer-d8133a15-signed-shortcut-lost
format: 2
title: SafeTransfer senders whose accounts take real code lose signed collects
status: confirmed
severity: INFORMATIONAL
justification: A sender loses the signed way only by moving its account to real code; hiddenRetrieve stays open.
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
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Retrieve pending hidden deposits with hiddenRetrieve before the account takes real code.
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
  for:
  - action
  - evidence-2
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the sender sends hiddenRetrieve itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; hiddenCollect works again when the activator calls the sender's wallet first, whose code vouches for the signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the sender sends hiddenRetrieve itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "a58309e093d545ab7ffc3b2a654c93c5bda359bd8e546d170a08824028297e09"
related: []
---

## What happens

SafeTransfer pays a hidden transfer only on the sender's own signature. A sender whose account takes real code loses that signed path; a 7702 delegation works. The sender can take an ETH deposit back, by a 2,300-gas transfer its new code may refuse. Its ETH is unchanged since block 26M.

## Evidence

- [hiddenCollect](https://etherscan.io/address/0xd8133a158d4a45e230560656fe5cd2c209ef7a72#code) requires ecrecover to equal the sender; the code has no ERC-1271 path.
- [hiddenRetrieve](https://etherscan.io/address/0xd8133a158d4a45e230560656fe5cd2c209ef7a72#code) returns the deposit to the sender with a 2,300-gas transfer.

## Reviewer notes

### Mechanism

hiddenCollect, hiddenCollectERC20 and hiddenCollectERC721 (SafeTransfer.sol lines 1669-1778) are callable only by an ACTIVATOR_ROLE holder (the Kirobo relayer) and require ecrecover over the EIP-712 digest of the transfer to equal `from`, the depositor. Under EIP-8151 ecrecover returns nothing once `from` has real code, so these calls revert for that sender. The depositor's direct exit is hiddenRetrieve (lines 1656-1667), open to the depositor at any time and paying msg.sender with transfer (2,300 gas). The ERC-20 and ERC-721 variants pull tokens from `from` by allowance, which the owner can revoke itself. Plain (non-hidden) deposits are collected by the activator with a secret and no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code has neither isValidSignature selector (1626ba7e, 20c13b0b); ecrecover is called directly in all three hiddenCollect functions.
- Ruled out: a signature the recipient already acted on (PQ-15): the sender can take the deposit back with hiddenRetrieve at any time, without a signature.
- Ruled out: who holds ACTIVATOR_ROLE: it is granted in the constructor and by grantRole, readable only from logs; not stated on the card.
- Ruled out: idleness: the dossier shows no calls in 90 days, but the ETH balance fell between blocks 24,000,000 and 26,438,999, so the card does not say the contract is idle.
- Ruled out: a copy: one other address runs the same code; not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
