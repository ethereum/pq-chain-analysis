---
id: hoq-8e81a284-signed-shortcut-lost
format: 2
title: "HoQ ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  name: HoQ
  code: verified
  code_url: https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf518e4cd3a68d8a4eabb27524260739cb88104c'
value:
  usd: 9249
  whose: operator
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: exec
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: HoQ has a function that runs a call for a user who signed it
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the signature is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: Signer and signature do not match
  says: the call reverts unless the recovered address equals the named user
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: HoQ calls itself with the user's address appended
  for:
  - what
- id: msgsender-self
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the appended address is read only when HoQ itself is the caller
  for:
  - evidence-3
  - what
- id: msgsender-direct
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other caller is taken as itself, so a direct call needs no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: override
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/HoQ.sol
  line: 219
  has: return ContextMixin.msgSender();
  says: HoQ's _msgSender, used by its owner check and token functions, is this function
  for:
  - evidence-3
- id: withdraw
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/HoQ.sol
  line: 156
  has: payable(owner()).transfer(address(this).balance - developerBalance);
  says: withdraw sends the balance to the owner with transfer, which forwards 2,300 gas
  for: [action, evidence-2, justification, what, whose, notes]
- id: emergency
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/HoQ.sol
  line: 168
  has: payable(owner()).transfer(address(this).balance);
  says: emergencyWithdraw also sends to the owner with transfer
  for:
  - evidence-2
  - what
  - whose
- id: dev-withdraw
  source: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  file: contracts/HoQ.sol
  line: 161
  has: payable(developer).transfer(developerBalance);
  says: the developer's share is paid from a stored balance
  for:
  - whose
- id: dev-balance
  storage: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  slot: 25
  is: 0
  says: developerBalance is zero, so the whole balance is the owner's to withdraw
  for:
  - whose
- id: owner
  call: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  fn: owner()(address)
  is: '0xAF518E4Cd3A68d8A4eABb27524260739CB88104C'
  says: the owner is an account that withdraw pays
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  is: 5125400000000000000
  says: HoQ holds about 5.13 ETH
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8e81a2844bedfb50ed774083bc3538e23cca6a35'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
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
- who: r-8e81a284, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HoQ (verified): signed relayed calls (executeMetaTransaction, ECDSA only, no ERC-1271) stop for an
    account with real code; every relayed function stays open to a direct call; the ETH leaves only by transfer
    to the owner (withdraw, emergencyWithdraw), so impact is funds-locked under the 2,300-gas rule; whose=operator
    rests on the source lines and the zero developer balance (the lead may prefer null). INFORMATIONAL PQ-19; refuter
    agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction ecrecover (line 99) == userAddress; direct call path via msgSender; withdraw uses transfer (HoQ 156); no 1271; all ok"
  claims: "563f7371131fce7cce392bcba1a4e89a1e76dd6f10f32459a9795209edab7843"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "000dabb931c7a3c6794161fd7a28ebf23fa6ab529f905cd2a9c5a9173dcb9f1e"
related: []
---

## What happens

Direct calls remain open to the owner. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code) recovers the signer with ECDSA and never asks the signer's account.
- [withdraw](https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code) pays the owner with transfer, 2,300 gas; emergencyWithdraw does the same.
- [msgSender](https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code) takes the caller itself when HoQ is not the caller, so a direct call works.

## Reviewer notes

### Mechanism

Direct calls remain open to the owner. withdraw sends the balance to the owner with transfer, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
