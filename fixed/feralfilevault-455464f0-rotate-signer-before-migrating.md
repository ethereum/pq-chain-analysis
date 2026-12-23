---
id: feralfilevault-455464f0-rotate-signer-before-migrating
format: 2
title: Feral File vault signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sale payouts stop if the signer takes real code; the owner can replace the signer and withdraw ETH
  directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  name: FeralfileVault
  code: verified
  code_url: https://etherscan.io/address/0x455464f0d369dac13002e81e9fab857f6ad21795#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
value:
  usd: 1615
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  file: FeralfileVault.sol
  line: 879
  has: address reqSigner = ECDSA.recover(
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: compare
  source: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  file: FeralfileVault.sol
  line: 885
  has: return reqSigner == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  file: FeralfileVault.sol
  lines:
  - 939
  - 944
  has: payable(msg.sender).transfer(saleData_.price);
  says: on a valid signature the vault pays the sale price to the caller
  for:
  - evidence-1
  - what
- id: paybyvault
  source: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  file: FeralfileVault.sol
  line: 713
  has: get eth from vault contract, used by credit card pay
  says: the vault's ETH funds card-paid sales, a float the team keeps
  for:
  - whose
- id: rotate
  source: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  file: FeralfileVault.sol
  lines:
  - 890
  - 893
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: withdraw
  source: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  file: FeralfileVault.sol
  lines:
  - 947
  - 953
  has: function withdrawFund(uint256 weiAmount) external onlyOwner {
  says: the owner withdraws the vault's ETH without a signature
  for:
  - justification
  - whose
- id: owner
  call: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  fn: owner()(address)
  is: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  says: the vault has a live owner
  for:
  - action
  - justification
  - whose
- id: owner-eoa
  code: '0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6'
  is: empty
  says: the owner is a key with no code
  for:
  - action
  - justification
- id: signer
  call: '0x455464f0d369dac13002e81e9fab857f6ad21795'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer has no code today, so it still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-455464f0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Feral File vault (verified): payForSale pays out a card-paid sale only on the stored signer''s
    ECDSA signature (ECDSA.recover against _signer, no ERC-1271). The signer 0xbeb9…492f, which is also the relayer,
    has no direct payout. Only the owner 0x1d05…5ad6, a live account without code, can withdraw with withdrawFund
    or replace the signer with setSigner. Re-rated LOW -> INFORMATIONAL PQ-17, liveness. whose operator: the ETH
    is a float for card-paid sales (source comment, line 713). The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payForSale needs ECDSA from stored _signer (FeralfileVault.sol:879,885); setSigner onlyOwner rotates (890); signer and owner keyless at the block; no other card"
  claims: "9fc9d3fa7cf11c652b04830b287d1c1684f0301395597eb6373d44881c79001c"
related: []
---

## What happens

The vault pays a sale's price to the caller when the stored signer signed the sale data with ECDSA. If the signer's account takes real code, payouts stop; an EIP-7702 delegation keeps working.

## Evidence

- [payForSale](https://etherscan.io/address/0x455464f0d369dac13002e81e9fab857f6ad21795#code) requires a signature that recovers to the stored signer; the owner can change it with setSigner.

## Reviewer notes

### Mechanism

payForSale (lines 918-945) hashes chain id, caller and sale data, rejects a paid sale, and calls isValidSignature (lines 873-886), which recovers the signer with ECDSA.recover over the eth-signed hash and compares it with the stored _signer; on success it marks the sale paid and transfers the price to the caller. setSigner (lines 890-893) is onlyOwner and replaces _signer. withdrawFund (lines 947-953) lets the owner take any ETH without a signature. At block 26,438,999 the signer is 0xbeb9f810862c40a144925f568b1853d72acc492f (no code, nonce 25,740) and the owner is 0x1d05cf6c6beb0c869851bfdb9510d4e44e855ad6 (no code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the ECDSA-recovered address (lines 879-885).
- Ruled out: funds locked: withdrawFund lets the owner, an account with no code, take the ETH without any signature; it sends with a 2,300-gas transfer to the owner, which has no code today.
- Ruled out: no fixed gas: the recovery goes through the precompile with the call's full gas (OpenZeppelin ECDSA).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
