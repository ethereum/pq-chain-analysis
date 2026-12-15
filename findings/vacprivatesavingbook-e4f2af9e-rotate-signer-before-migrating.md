---
id: vacprivatesavingbook-e4f2af9e-rotate-signer-before-migrating
format: 2
title: Savings book stops distributing if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  name: VACPrivateSavingBook
  code: verified
  code_url: https://etherscan.io/address/0xe4f2af9ee22ae0e264217d95f71f38a03c915799#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  file: VACPrivateSavingBook.sol
  lines:
  - 2382
  - 2387
  has: .recover(signature)
  says: distrubute requires the ECDSA-recovered address of the prefixed hash to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: operatoronly
  source: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  file: VACPrivateSavingBook.sol
  line: 2380
  has: external onlyRole(OPERATOR_ROLE)
  says: only an operator can call distrubute
  for:
  - what
- id: setter
  source: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  file: VACPrivateSavingBook.sol
  lines:
  - 2349
  - 2352
  has: signer = account;
  says: _updateSigner stores a new signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setteradmin
  source: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  file: VACPrivateSavingBook.sol
  lines:
  - 2298
  - 2302
  has: external onlyRole(DEFAULT_ADMIN_ROLE)
  says: updateSigner, callable by the admin role, replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  file: VACPrivateSavingBook.sol
  lines:
  - 2314
  - 2332
  has: SafeERC20.safeTransfer(IERC20(token), to, amount);
  says: the admin can withdraw ETH or any ERC-20 without a signature
  for:
  - evidence-3
- id: signer
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: signer()(address)
  is: '0x8f106cA6FFE07d63D3fea1d4568B3d3FDcF285De'
  says: the stored signer at the block
  for:
  - what
- id: usd
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: usd()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the token it distributes is USDT
  for:
  - what
- id: cashflow
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: cashFlow()(address)
  is: '0x1582018eFf5F6101aB20cD4a3834539e3Cf3a2f5'
  says: the current cash-flow contract
  for:
  - evidence-2
- id: admincount
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the admin role
  for:
  - evidence-3
- id: admin
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xaB219949c71B82d96366819e9d649Ec8A5E0003E'
  says: the admin that can call updateSigner and withdraw
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admincode
  code: '0xab219949c71b82d96366819e9d649ec8a5e0003e'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-3
- id: adminnonce
  nonce: '0xab219949c71b82d96366819e9d649ec8a5e0003e'
  is: 148
  says: the admin has sent 148 transactions
  for:
  - evidence-3
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  is: '0'
  says: it holds no USDT
  for:
  - evidence-2
- id: cfnonce
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: nonce(address)(uint256)
  args:
  - '0x1582018eFf5F6101aB20cD4a3834539e3Cf3a2f5'
  is: '0'
  says: no distribution has been made to the current cash-flow contract
  for:
  - evidence-2
- id: cfdist
  call: '0xe4f2af9ee22ae0e264217d95f71f38a03c915799'
  fn: distrubutedAmount(address)(uint256)
  args:
  - '0x1582018eFf5F6101aB20cD4a3834539e3Cf3a2f5'
  is: '0'
  says: nothing has been distributed to the current cash-flow contract
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e4f2af9e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VACPrivateSavingBook: distrubute sends USDT only when a plain ecrecover result equals the one
    stored signer, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the
    signer''s account takes real code, and the admin (live, 148 transactions) can install a new signer with updateSigner.
    Dormant at the block: it holds no USDT; the admin''s withdraw moves funds without a signature, so nothing is
    locked. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: distrubute requires recover(signature)==signer (VACPrivateSavingBook.sol:2382-2387), no ERC-1271; admin EOA (nonce 148) can call updateSigner (2298) and withdraw (2314)"
  claims: "3beb26046fb46f28c521e4746c5110cc65744bf3655e8d7890a3326dc58e0166"
related: []
---

## What happens

This savings book sends USDT to its cash-flow contract when an operator presents an ECDSA signature from one stored signer key. If the signer's account takes real code, distributions stop until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [distrubute](https://etherscan.io/address/0xe4f2af9ee22ae0e264217d95f71f38a03c915799#code) requires the ECDSA-recovered address to equal the stored signer; the admin replaces it with updateSigner.
- It holds no USDT and has distributed nothing to its current [cash-flow contract](https://etherscan.io/address/0x1582018eff5f6101ab20cd4a3834539e3cf3a2f5).
- The [admin](https://etherscan.io/address/0xab219949c71b82d96366819e9d649ec8a5e0003e) is an account without code that has sent 148 transactions; it can also withdraw tokens directly.

## Reviewer notes

### Mechanism

distrubute (onlyRole(OPERATOR_ROLE), lines 2376-2397) hashes cashFlow, amount, expiry, the per-recipient nonce and this address, applies the Ethereum signed-message prefix, recovers it with OpenZeppelin ECDSA (ecrecover with all gas forwarded, line 936) and requires the result to equal the stored signer (lines 2382-2387). It then approves and deposits USDT into the cash-flow contract. updateSigner (lines 2298-2302, DEFAULT_ADMIN_ROLE) calls _updateSigner (lines 2349-2352), which stores a new signer only if that address has no code at all (line 2273), so a replacement signer must be an account with neither real code nor an EIP-7702 delegation. At the block the signer 0x8f10...85de has no code and nonce 0. The single DEFAULT_ADMIN_ROLE member 0xab21...003e has no code and nonce 148. withdraw (lines 2314-2332, admin only) sends ETH or any ERC-20 without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: distrubute only compares the recovered address with the stored signer (lines 2382-2387).
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin, which forwards all gas (line 936), so nothing breaks under the change with nobody migrating.
- Ruled out: funds locked by a migrated signer: the admin's withdraw moves ETH or any ERC-20 out without a signature (lines 2314-2332), and the contract holds no USDT at the block.
- Ruled out: other copies: the dossier lists no copies or dependents of this code.
- Ruled out: an unset key: signer() returns 0x8f106ca6ffe07d63d3fea1d4568b3d3fdcf285de, an address without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
