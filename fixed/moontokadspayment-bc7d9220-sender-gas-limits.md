---
id: moontokadspayment-bc7d9220-sender-gas-limits
format: 2
title: Moontok ad payments sent with a tight gas limit fail under EIP-8151
status: candidate
severity: LOW
justification: A real payment fails at its sender's own gas limit under EIP-8151; a higher gas limit is a simple
  fix.
category: breaks-at-activation
pattern: PQ-18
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
  whose: users
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Re-estimate the gas limit of payment transactions under EIP-8151 wherever it is set, and leave a margin
  above today's estimate.
evidence_level: executed
checks:
- id: name
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 16
  has: contract MoontokAdsPayment is Initializable, EIP712, UUPSUpgradeable {
  says: the verified contract is MoontokAdsPayment
  for:
  - name
- id: recover
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  lines:
  - 184
  - 185
  has: if (recovered != signer) revert InvalidSignature();
  says: executePayment reverts unless the intent's ECDSA signer is the stored signer
  for:
  - evidence-1
  - what
- id: caller-payer
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 299
  has: if (msg.sender != payer) revert CallerNotPayer();
  says: the payer must send the payment itself
  for:
  - what
  - whose
- id: pay-native
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 191
  has: '(bool ok,) = treasury.call{value: intent.amount}("");'
  says: the payer's ETH is forwarded to the treasury in the same call
  for:
  - whose
- id: pay-erc20
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 196
  has: IERC20(intent.token).safeTransferFrom(intent.payer, treasury, intent.amount);
  says: token payments move straight from the payer to the treasury
  for:
  - whose
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: signer
  call: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  fn: signer()(address)
  is: '0x8d1a6b3afeda7c70e5ff84b0b61db7de8bbaeb8d'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x8d1a6b3afeda7c70e5ff84b0b61db7de8bbaeb8d'
  is: empty
  says: the signer has no code, so EIP-8151 alone still recovers it
  for:
  - justification
- id: set-signer
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  lines:
  - 321
  - 324
  has: function setSigner(address _signer) external onlyProxy onlyOwner {
  says: the owner can replace the signer
  for:
  - what
- id: upgrade-auth
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: contracts/MoontokAdsPayment.sol
  line: 336
  has: function _authorizeUpgrade(address) internal view override onlyOwner {}
  says: the owner can upgrade the contract
  for:
  - what
- id: owner
  call: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  fn: owner()(address)
  is: '0x7d40631c9117a2a08814c1c513fdb99830e0f430'
  says: the owner at the block
  for:
  - what
- id: safe-threshold
  call: '0x7d40631c9117a2a08814c1c513fdb99830e0f430'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe multisig with a threshold of 2
  for:
  - what
- id: all-gas
  source: '0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which forwards all remaining gas; no gas amount is fixed in code
  for:
  - action
  - justification
  - what
- id: tight-tx
  tx: '0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de'
  to: '0xbc7d9220b8769e66d5e58b194ac94491ec79a075'
  ok: true
  says: a real payment to this address that succeeded
  for:
  - action
  - evidence-2
  - what
- id: tight-today
  replay: '0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de'
  run: today
  ok: true
  says: the replay reproduces the payment's success under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: tight-8151
  replay: '0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de'
  run: eip8151
  ok: false
  says: under EIP-8151 the same payment with its own gas limit fails
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc7d9220, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: MoonTokAdsPayment: a real payment (2,174 gas spare) fails under EIP-8151 at its sender''s limit;
    every call on the path forwards all gas. PQ-18 LOW candidate (no more-gas replay). Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MoonTokAdsPayment: a real payment left 2,174 spare gas, less than EIP-8151's 3,100 for one cold recovery; everything on the path forwards all gas; replay fails at the same limit. No more-gas replay, stays candidate. PQ-18 LOW."
  claims: "943e7b61bf887836704d5f18c59229b96b8ce26be5c41db662ad28ad1c2f1da3"
related: [moontokadspayment-bc7d9220-rotate-signer-before-migrating]
---

## What happens

Payers pay for ads here with an intent the backend signs, checked with ECDSA; the path is live at the block, with a signer set. The owner multisig can replace the signer or upgrade the contract. Each check costs more under EIP-8151, so a real payment sent with a small gas margin fails.

## Evidence

- [executePayment](https://etherscan.io/address/0xeedca0f3a79a5632a4c4254b2d2c73913da50bd6#code) recovers the intent's signer with ECDSA and reverts unless it is the stored signer.
- [A real payment](https://etherscan.io/tx/0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de) succeeds today and fails when replayed under EIP-8151 with its own gas limit.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, UUPS) runs MoontokAdsPayment at 0xeedca0f3. executePayment and executePaymentWithReferral first require msg.sender == intent.payer and record the order (lines 291-317), then build the EIP-712 digest and call ECDSA.recoverCalldata (line 184 / 246), which calls the precompile through Solidity's ecrecover (ECDSA.sol line 190) with all remaining gas; a result other than the stored signer reverts InvalidSignature. The payer's ETH goes to the treasury by call (line 191), or its tokens by safeTransferFrom (line 196). The contract keeps no funds. Transaction 0x2e8e455d (block 26,361,115) had a gas limit of 129,054 and used 126,880 today, a margin of 2,174; the study's replay under EIP-8151 reverts after 127,525 gas. The recovered signer 0x8d1a6b3a is the stored signer and has no code, so under EIP-8151 alone the recovery still returns it and only its higher cost differs. The owner, a 2-of-3 Safe at 0x7d40631c, can call setSigner (lines 321-326) and authorise upgrades (line 336). There is no pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA calls the precompile through Solidity's ecrecover (ECDSA.sol line 190), which forwards all gas, so the contract fixes no gas amount.
- Ruled out: a closed path: signer() is set at the block and the contract has no pause; the payment of block 26,361,115 went through.
- Ruled out: a separate migration notice on the same contract: the replay run eip8151_signer_code also fails, because a backend signer whose account takes real code is no longer recovered; the owner Safe can replace it with setSigner. That is a rotate-signer-before-migrating notice for the reader to link, not folded here.
- Ruled out: copies: the dossier counts 2 addresses on this code but lists none; this card covers this address only, which holds no ETH.

### Questions

- No replay of 0x2e8e455d408e223f34d47224a52270df2e5ed45dfc19be4a1aeb19d93d0ee7de with more gas (eip8151_more_gas) is on record, and no other payment to this address was replayed; that a higher gas limit fixes it rests on the recovery forwarding all gas. The EIP-8151 run reverts after 127,525 gas, below the 129,054 limit, which fits an inner call (the treasury Safe's ETH receive) running short of gas, but no trace shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
