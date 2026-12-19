---
id: hoq-8e81a284-signed-shortcut-lost
format: 2
title: HoQ owner and holders that take real code lose signed calls
status: confirmed
severity: INFORMATIONAL
justification: Signed relayed calls stop for an account with real code; direct calls stay, but the owner's 2,300-gas
  payout may fail.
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
action: Withdraw the ETH before the owner's account takes real code; tell holders signed relayed calls stop and
  direct calls stay.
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
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends withdraw itself (checked as the caller), so its code runs first and warms it for the 2,300-gas transfer; a signed relayed call is vouched by the signer's wallet when its sender calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends withdraw itself (checked as the caller), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "563f7371131fce7cce392bcba1a4e89a1e76dd6f10f32459a9795209edab7843"
related: []
---

## What happens

HoQ runs a call for an account that signs it with ECDSA, or that calls directly. An account that takes real code stops being recovered, so its signed calls fail; an EIP-7702 delegation keeps working. The sales ETH leaves by a 2,300-gas transfer to the owner, which new code may refuse.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code) recovers the signer with ECDSA and never asks the signer's account.
- [withdraw](https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code) pays the owner with transfer, 2,300 gas; emergencyWithdraw does the same.
- [msgSender](https://etherscan.io/address/0x8e81a2844bedfb50ed774083bc3538e23cca6a35#code) takes the caller itself when HoQ is not the caller, so a direct call works.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) rebuilds the typed hash, recovers the signer with ecrecover (line 99) and requires it to equal userAddress (lines 46-49); then HoQ calls itself with userAddress appended (line 61). ContextMixin.msgSender (lines 11-23) reads that appended address when msg.sender is HoQ itself, else uses msg.sender; HoQ._msgSender (HoQ.sol line 218) returns it, so every onlyOwner and onlyDeveloper function and every ERC721A approval and transfer follows it. A signer whose account takes real code is not recovered under EIP-8151, so its relayed calls revert; each of those functions stays open to the account's direct call (line 22). Neither isValidSignature selector is in the code. Contract state at the block: owner is an account without code (nonce 51), developer's share is 0, release mode REVEALED, 111 minted, 4 calls in the last 90 days. withdraw (HoQ.sol line 156) and emergencyWithdraw (line 168, its date long passed) pay owner() with transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with real code: neither selector is in the code and verify() (NativeMetaTransaction.sol lines 89-105) has no such branch.
- Ruled out: a fixed gas amount for the recovery: ecrecover is a plain Solidity call, so no gas is set by the code.
- Ruled out: minting through a signed call: the inner call carries no value, so the priced mints revert; mints are not what a signature opens here.
- Ruled out: an upgrade path: the contract is not a proxy and has no upgrade function; ownership changes with transferOwnership (Ownable.sol line 62).
- Ruled out: other copies of the code: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
