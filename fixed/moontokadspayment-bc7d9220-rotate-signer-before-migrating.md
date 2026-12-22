---
id: moontokadspayment-bc7d9220-rotate-signer-before-migrating
format: 2
title: Ad payments stop if the backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed payments stop if the backend signer's account takes real code; the owner Safe can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  name: MoontokAdsPayment
  code: verified
  code_url: https://etherscan.io/address/0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6#code
  proxy_of: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  copies: 2
  family: 43f5129410a9dcdd0ad184b68c8a41f2
  upgradeable: 'yes'
  admin: '0x7d40631c9117a2a08814c1c513fdb99830e0f430'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Set a new backend signer with setSigner from the owner Safe before moving the current signer's account to
  real code.
evidence_level: source
checks:
- id: name
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 16
  has: contract MoontokAdsPayment is Initializable, EIP712, UUPSUpgradeable {
  says: the verified contract is MoontokAdsPayment
  for:
  - name
- id: ecdsa
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 184
  has: address recovered = ECDSA.recoverCalldata(digest, signature);
  says: executePayment recovers the signer of the EIP-712 intent with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 185
  has: if (recovered != signer) revert InvalidSignature();
  says: the payment reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no ERC-1271
  for:
  - evidence-1
  - what
- id: pay
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 191
  has: '(bool ok,) = treasury.call{value: intent.amount}("");'
  says: a native payment is forwarded to the treasury
  for:
  - what
  - whose
- id: nocustody
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 13
  has: No custody; payer must be tx sender.
  says: the contract keeps no funds; payers pay from their own wallet
  for:
  - whose
- id: backend
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 115
  has: '@param _signer Backend signer for PaymentIntent'
  says: the signer is the team's backend key
  for:
  - action
- id: setsigner
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  lines:
  - 321
  - 326
  has: function setSigner(address _signer) external onlyProxy onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 336
  has: function _authorizeUpgrade(address) internal view override onlyOwner {}
  says: the owner can upgrade the contract
  for:
  - evidence-2
  - what
- id: signer
  call: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  fn: signer()(address)
  is: '0x8d1a6b3afeda7c70e5ff84b0b61db7de8bbaeb8d'
  says: a backend signer is set
  for:
  - what
- id: signercode
  code: '0x8d1a6b3afeda7c70e5ff84b0b61db7de8bbaeb8d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  fn: owner()(address)
  is: '0x7d40631c9117a2a08814c1c513fdb99830e0f430'
  says: the owner is the Safe 0x7d40...f430
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: threshold
  call: '0x7d40631c9117a2a08814c1c513fdb99830e0f430'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
  - what
- id: owners
  call: '0x7d40631c9117a2a08814c1c513fdb99830e0f430'
  fn: getOwners()(address[])
  is:
  - '0xda77f8fa5751ef6eb22901f3611924c06ddf4a39'
  - '0xd449d381b8ae316506644f9c22a3300e7f0a9cc4'
  - '0x5a92709e0b95438b5c73d8357310b28f6e5d5514'
  says: the owner Safe has 3 owners
  for:
  - evidence-2
  - what
- id: treasury
  call: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  fn: treasury()(address)
  is: '0x682e5e41e4bef8aa3dd3e4d111f0e756e6c4fcee'
  says: payments go to the treasury the owner set
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: tx
  tx: '0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de'
  to: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  ok: true
  says: a signed payment succeeded at block 26,361,115
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc7d9220-r, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/pattern: a real payment already fails under EIP-8151 with nobody migrating (sender
    gas margin 2,174 < 3,100; replay eip8151 reverts), so ''breaks only if the signer takes code'' is false and
    a PQ-18 (LOW, sender''s gas limit) finding is missing for this address. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MoontokAdsPayment: payments need the stored backend signer (plain ECDSA); live; the owner Safe
    can replace it. Refuter objected that a real payment already fails on tight gas; that is the separate PQ-18
    card of this address, now named in related, and the justification no longer says ''breaks only if''. PQ-17 INFORMATIONAL.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MoontokAdsPayment: payments need one stored signer's plain ECDSA signature; live; the owner Safe can setSigner or upgrade; the tight-gas failure is its own related card. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "bcab3bc3d73734a8334388e69b5e2ee21fd1055c4dba4bdc97915a4a40593d80"
related: [moontokadspayment-bc7d9220-sender-gas-limits]
---

## What happens

Payments to the treasury need an ECDSA signature from one stored backend signer; the path is live. If that key's account takes real code, payments stop until the 2-of-3 owner Safe sets a new signer or upgrades the contract; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6#code) recovers the signer with ECDSA and reverts unless it is the stored signer.
- The [owner Safe](https://etherscan.io/address/0x7d40631c9117a2a08814c1c513fdb99830e0f430) needs 2 of 3 owners and can replace the signer with setSigner or upgrade the contract.
- A [payment](https://etherscan.io/tx/0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de) signed by the backend key went through on this contract.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to MoontokAdsPayment (UUPS). executePayment and executePaymentWithReferral check that the caller is the payer, the amount is non-zero, the intent has not expired and the order id is unused, then hash the intent with EIP-712, recover it with OpenZeppelin 5.5 ECDSA.recoverCalldata (a bare ecrecover, no ERC-1271 branch) and revert with InvalidSignature unless it equals the stored signer. The payment then goes straight from the payer to the treasury (native ETH forwarded, ERC-20 by transferFrom); the contract keeps no funds. setSigner (onlyOwner) replaces the signer; _authorizeUpgrade is onlyOwner, so the owner can also upgrade. At block 26,438,999: signer 0x8d1a...eb8d (no code, nonce 0), owner the Safe 0x7d40...f430 (Safe 1.4.1, threshold 2 of 3 owners), no pending owner, treasury 0x682e...fcee. There is no pause and no other gate, so the path is live; the last payment in the dossier is at block 26,361,115.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: the contract calls ECDSA.recoverCalldata only (lines 184 and 246), which ends in ecrecover (ECDSA.sol line 190).
- Ruled out: A direct payment path without the signature: both entry points require it; the owner can only replace the signer or upgrade.
- Ruled out: Unused implementation: this address is the proxy in use, with a signer set and a successful payment at block 26,361,115.
- Ruled out: The replay of tx 0x2e8e...7de fails under EIP-8151 alone because its sender's gas limit is tight; that is the separate sender-gas-limits card for this contract, not this notice.
- Ruled out: Locked funds: the contract holds 0 ETH and never takes custody; payers keep their funds if the signature fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
