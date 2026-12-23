---
id: uniqpaymentproxyv3-d3bbdca6-fixed-signer
format: 2
title: Uniqly purchases stop if the fixed signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer moves to real code; then buyers who send the call cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  name: UniqPaymentProxyV3
  code: verified
  code_url: https://etherscan.io/address/0xd3bbdca6af805f54cda8547b54852392a4b31895#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb443863e3aaebafd470d40d3e088c573b0630ae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a payment contract with a replaceable signer and move
  buyers to it first.
evidence_level: source
checks:
- id: recover
  source: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  file: contracts/v1/UniqPaymentProxy/UniqPaymentProxyV3.sol
  lines:
  - 391
  - 394
  has: ECDSA.recover(typedHash, signature) == signer,
  says: execTransaction accepts only a signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signerset
  source: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  file: contracts/v1/UniqPaymentProxy/UniqPaymentProxyV3.sol
  line: 61
  has: signer = _signer;
  says: the signer is written in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nosetter
  selector: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - action
  - evidence-2
  - what
- id: payer
  source: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  file: contracts/v1/UniqPaymentProxy/UniqPaymentProxyV3.sol
  lines:
  - 100
  - 104
  has: msg.sender,
  says: the payment is pulled from the caller, so the caller is the buyer, not the signer
  for:
  - evidence-1
  - justification
  - what
- id: process
  source: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  file: contracts/v1/UniqPaymentProxy/UniqPaymentProxyV3.sol
  line: 399
  has: _processTokens(
  says: after the payment the signed order's NFTs are minted, burned or redeemed
  for:
  - what
- id: signer
  call: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  fn: signer()(address)
  is: '0xeb443863e3aaebafd470d40d3e088c573b0630ae'
  says: the signer at the block is 0xeb443863e3aaebafd470d40d3e088c573b0630ae, also the owner
  for:
  - action
  - evidence-2
  - what
- id: signereoa
  code: '0xeb443863e3aaebafd470d40d3e088c573b0630ae'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: withdraw
  source: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  file: contracts/v1/UniqPaymentProxy/UniqPaymentProxyV3.sol
  lines:
  - 510
  - 521
  has: function wthdrawETH() external onlyOwner {
  says: the owner sweeps tokens and ETH by direct calls without a signature
  for:
  - notes
- id: allgas
  source: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin with all gas forwarded
  for:
  - notes
- id: access
  call: '0x0c77b28bacdadde72759740e7448c122b1761f87'
  data: '0xa48047ba0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3bbdca6af805f54cda8547b54852392a4b31895'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the access contract the ownership holder consults answers true for this contract
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d3bbdca6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed with no objections; kept as drafted'
- who: "reader-201"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer is set only at line 61 (setSigner absent), execTransaction requires it (lines 391-394) and pulls payment from the buyer who sends it (lines 100-104); signer has no code"
  claims: "6585c4d71f44ac3f312d1fdb8f0d178cab8415e7f8c8128570d30bd0bd26b90c"
related: []
---

## What happens

Buyers pay through this contract and get NFTs minted or redeemed, with a quote signed by a key set at deployment that no function replaces. If that key's account takes real code, every purchase fails; an EIP-7702 delegation keeps working. Buyers who send the call cannot make the key vouch.

## Evidence

- [execTransaction](https://etherscan.io/address/0xd3bbdca6af805f54cda8547b54852392a4b31895#code) requires the recovered signer to equal the stored signer, then takes the caller's payment.
- [The constructor](https://etherscan.io/address/0xd3bbdca6af805f54cda8547b54852392a4b31895#code) sets the signer; no function changes it. At the block it is an account without code.

## Reviewer notes

### Mechanism

execTransaction (lines 355-410) checks the deadline and an unused nonce, builds an EIP-712 hash of the whole order, and requires ECDSA.recover(typedHash, signature) to equal the stored signer (lines 391-394). OpenZeppelin's ECDSA calls the ecrecover builtin with all gas (ECDSA.sol line 157). It then marks the nonce, pays the receivers named in the order from the caller's ETH or the caller's ERC-20 allowance (_sendTokens, lines 76-108: msg.value, transferFrom(msg.sender, ...)), and mints, burns or redeems NFTs through the ownership holder (_processTokens, line 399). signer (slot 3) is written only in the constructor (line 61); the contract has no setter for it. At the block signer() is 0xeb443863e3aaebafd470d40d3e088c573b0630ae, the same account as owner(), an account without code with nonce 79. redeem() is zero, so the redeem branches are skipped; ownershipHolder() is 0x43539ecfff4840982c8acd5dba3691f8b57d9307. Under EIP-8151 a recovery of a signer with real code returns nothing, so line 392 fails for every buyer; the buyers send the call and pay, and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: execTransaction has none (lines 355-410).
- Ruled out: a fault from fixed gas: OpenZeppelin ECDSA calls ecrecover with all gas (ECDSA.sol line 157).
- Ruled out: locked funds: ETH and tokens sent with a purchase go to the receivers in the same call; anything left in the contract leaves by withdrawTokens and wthdrawETH (lines 510-521), direct calls by the owner with no signature.
- Ruled out: a direct path for buyers: the owner can mint through the ownership holder by direct onlyOwner calls (lines 457-492), but no function lets a buyer pay and receive without the signer's quote.
- Ruled out: a dead path: the access contract the ownership holder consults (0x0c77b28bacdadde72759740e7448c122b1761f87, read from its slot 2) answers true for this contract with selector 0xa48047ba and role 1, as read from the ownership holder's bytecode; this rests on that bytecode reading and is kept out of the card.
- Ruled out: activity: the dossier lists no replays, traces or use for this address, so the card states no activity.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
