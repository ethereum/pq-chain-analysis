---
id: brokers-dbe5a8bb-entry-by-own-signature-only
format: 2
title: NF3 broker swaps refuse traders whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the broker earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  name: Brokers
  project: nf3-exchange
  code: verified
  code_url: https://etherscan.io/address/0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x96e8b85699d8b51d6e14fb52d239367a20e9ecc2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders that an account moved to real code can no longer sign swaps here; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  file: contracts/brokers/BrokersSignatureUtils.sol
  lines:
  - 106
  - 117
  has: if (_tradeInfo.maker != _maker || _tradeInfo.taker != _taker) {
  says: both signatures are recovered with ECDSA and must equal the trade's maker and taker, else the swap reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: broker
  source: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  file: contracts/brokers/Brokers.sol
  lines:
  - 116
  - 124
  has: if (_caller != _userBroker1 || _caller != _userBroker2) {
  says: only the broker named in both traders' fees can send the swap
  for:
  - evidence-2
  - what
  - justification

- id: transfer
  source: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  file: contracts/brokers/BrokersTokenTransferrer.sol
  lines:
  - 91
  - 95
  has: IERC20(_assets.assets[i].token).safeTransferFrom(
  says: assets move straight from one trader's wallet to the other's
  for:
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: team
  source: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  file: contracts/brokers/Brokers.sol
  lines:
  - 10
  - 11
  has: /// @author NF3 Exchange
  says: the verified source names NF3 Exchange as its author
  for:
  - project
- id: fee-line
  source: '0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1'
  file: contracts/brokers/BrokersTokenTransferrer.sol
  lines:
  - 118
  - 123
  has: fees.broker,
  says: a swap sends each trader's broker fee to the broker, the sender
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dbe5a8bb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NF3 Brokers: swap recovers both traders'' ECDSA signatures and requires them to be maker and taker
    (BrokersSignatureUtils 106-117; no ERC-1271, no direct-call path, no setter), and only the broker named in both
    traders'' fees sends it (Brokers 116-124); assets move wallet to wallet, nothing is held. PQ-21 INFORMATIONAL
    migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): a trader could send
    it only by naming itself broker, which makes it a party. Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. NF3 Brokers: swap recovers both traders' ECDSA signatures and requires them to be maker and taker (BrokersSignatureUtils 106-117; no ERC-1271, no direct-call path, no setter), and only the broker named in both traders' fees sends it (Brokers 116-124); assets move wallet to wallet, nothing is held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): a trader could send it only by naming itself broker, which makes it a party. Refuter agrees; no corrections."
  claims: "bed944117f5b6b3db7e3e92c5d46f23ff4753034fc3673a95f0400699138d918"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the broker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the broker earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "39766ed9316d564159ecb0b5b979b5252a12e493d32d711f4cbc885eb0db5c4a"

related: []
---

## What happens

NF3's broker contract swaps assets between two traders' wallets only when both sign the trade with ECDSA. Only the broker both traders named can send the swap, and it earns the broker fee, so it can call the traders' wallets first.

## Evidence

- [_verifyTradeInfoSignature](https://etherscan.io/address/0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1#code) recovers both signatures and requires them to equal the trade's maker and taker.
- [_checkBroker](https://etherscan.io/address/0xdbe5a8bbac5b3ba4e05bb9b9ca51a6741bc81bd1#code) reverts unless the sender is the broker named in both traders' fees.

## Reviewer notes

### Mechanism

swap (Brokers.sol 22-65) first runs _swapSanityChecks (72-93): _verifyTradeInfoSignature (BrokersSignatureUtils.sol 99-118) hashes the TradeInfo with EIP-712, recovers the maker and taker signatures with OpenZeppelin ECDSA.recover and reverts unless they equal tradeInfo.maker and tradeInfo.taker; _checkBroker (116-124) requires msg.sender to equal both makerFees.broker and takerFees.broker. Then _transferAssets (BrokersTokenTransferrer.sol 24-108) moves each asset with transferFrom/safeTransferFrom straight from one trader to the other, and fees go from the trader to broker and platform. There is no function that lets a trader swap by a direct call. Under EIP-8151 alone a trader whose account has real code recovers nothing, so recover reverts or mismatches and the swap reverts. The broker sends the call and its side earns the broker fee from both traders (the broker named in both fees sends the swap and receives brokerAmount (checks broker, fee-line)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code has no 0x1626ba7e and the source imports no SignatureChecker.
- Ruled out: a direct-call swap: Brokers has one external function, swap, and it always checks both signatures (Brokers.sol 22-30).
- Ruled out: locked funds: the contract escrows nothing on the swap path; assets go from one trader's wallet to the other's in the same call, so a migrated trader keeps what it holds.
- Ruled out: an owner setting or upgrade: the code is not a proxy and nothing in the source uses onlyOwner; Ownable only lets the owner transfer or renounce ownership.
- Ruled out: a trader that names itself as both brokers could send its own swap, but the counterparty's signature is still checked the same way; the broker role in practice is a third party (IBrokers says swap is called by only the broker).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
