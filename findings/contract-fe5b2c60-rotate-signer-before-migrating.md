---
id: contract-fe5b2c60-rotate-signer-before-migrating
format: 2
title: Vault payouts stop if two signers move to real code unprepared
status: candidate
severity: INFORMATIONAL
justification: At least two of three signers authorize payouts; a signer with real code stops recovering and no
  third party can vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Rotate each signer key whose account will take real code by an update signed by the current signer set,
  before that account migrates.
evidence_level: bytecode
checks:
- id: sel-pay
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 6307a1d61d146101d3
  says: the dispatcher has selector 0x07a1d61d, the signed payout
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery call gives the ecrecover precompile all remaining gas
  for:
  - evidence-1
  - what
- id: signer-loop
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 600186821c16156116df5783821080156116b4
  says: the payout loops over signer bits and signatures by index
  for:
  - evidence-1
  - what
- id: signer-list
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 60018181548110611634576116346139c3565b5f918252602090912001546001600160a01b0316
  says: the loop reads each stored signer from the array at slot 1
  for:
  - evidence-1
  - what
- id: signer-match
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 9190915250612b1a92505050565b6001600160a01b0316145b
  says: each signature is recovered by the ECDSA helper and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: threshold-read
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 808314801561170057505f54610100900460ff168110155b
  says: the matched count is compared with the threshold in slot 0 bits 8 to 15
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the code
  for:
  - what
- id: signers-call
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  fn: signerList()(address[])
  is:
  - '0x2D9AdbE827b8501DFb71e1b740f443cf38337b83'
  - '0x5B1eA69c8d8e909d6BeD3E2363cAe89614C1f78f'
  - '0x8972724215d38e6b8bd3b82b4737221F9945aF34'
  says: three signers are stored at the block
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  fn: threshold()(uint256)
  is: 2
  says: the threshold is two signatures
  for:
  - evidence-1
  - justification
  - what
- id: paused
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - what
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  is: 0
  says: the vault holds no USDC at the block
  for:
  - what
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  is: 0
  says: the vault holds no USDT at the block
  for:
  - what
- id: signer0-code
  code: '0x2d9adbe827b8501dfb71e1b740f443cf38337b83'
  is: empty
  says: the first stored signer has no code at the block
  for:
  - notes
- id: signer1-code
  code: '0x5b1ea69c8d8e909d6bed3e2363cae89614c1f78f'
  is: empty
  says: the second stored signer has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x8972724215d38e6b8bd3b82b4737221f9945af34'
  is: empty
  says: the third stored signer has no code at the block
  for:
  - notes
- id: pay-two
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  data: '0x07a1d61d00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b27c73f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041dd3a772accccd83b946f4b08734c20aebe67d04e232dbbee6cd5dcba949a346d79b8203033fd958fd5677a548eebb7cbfd4f94697209bca9c3d688c652ea0f471b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041dd3a772accccd83b946f4b08734c20aebe67d04e232dbbee6cd5dcba949a346d79b8203033fd958fd5677a548eebb7cbfd4f94697209bca9c3d688c652ea0f471b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with the signer list replaced by a test key, a third-party call with two signatures passes
  for:
  - evidence-1
  - justification
  - what
- id: pay-one
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  data: '0x07a1d61d00000000000000000000000000000000000000000000000000000000075bcd150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b27c73f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dd3a772accccd83b946f4b08734c20aebe67d04e232dbbee6cd5dcba949a346d79b8203033fd958fd5677a548eebb7cbfd4f94697209bca9c3d688c652ea0f471b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x66cadbb4'
  says: with the same test key, one signature reverts with the invalid-signature error
  for:
  - evidence-1
  - justification
  - what
- id: paid-logs
  logs: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  topic: '0x37db9851b6c9a32f8ddcf4734e6526de7c85268ef735f7883ea70dc8a39c9c85'
  from: 26443496
  to: 26445495
  count: 3
  has: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the contract emitted three Paid events in its first 2,000 blocks, one in USDT
  for:
  - evidence-2
  - what
- id: deposited-logs
  logs: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  topic: '0x87d4c0b5e30d6808bc8a94ba1c4d839b29d664151551a31753387ee9ef48429b'
  from: 26443496
  to: 26445495
  count: 7
  says: the contract emitted seven Deposited events in its first 2,000 blocks
  for:
  - evidence-2
- id: paid-tx
  tx: '0x3a665ccb68254b06d841a76ae1e43785968e204a812f1c685e26d570e75bd8cb'
  to: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  ok: true
  says: a real transaction called the vault and succeeded
  for:
  - evidence-2
  - justification
  - what
- id: sel-update
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 63cab8004414610548
  says: the dispatcher has selector 0xcab80044, the signer update
  for:
  - action
  - evidence-3
- id: update-writes
  bytecode: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  has: 60016124698382613b3d565b505f805460ff9092166101000261ff0019909216919091179055
  says: the update writes the new signer list to slot 1 and the new threshold to slot 0
  for:
  - action
  - evidence-3
- id: update-two
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  data: '0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411cda5ab785228310883c7069e4e9bb329783ecc25c74e82bb468d956292b552b0a0754e2d75d727f191adc727a83823bf12e6c744b13049d486a088aa7130ce51c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411cda5ab785228310883c7069e4e9bb329783ecc25c74e82bb468d956292b552b0a0754e2d75d727f191adc727a83823bf12e6c744b13049d486a088aa7130ce51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with the signer list replaced by a test key, an update signed by two current signers passes
  for:
  - action
  - evidence-3
- id: update-one
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  data: '0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000411cda5ab785228310883c7069e4e9bb329783ecc25c74e82bb468d956292b552b0a0754e2d75d727f191adc727a83823bf12e6c744b13049d486a088aa7130ce51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf8': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x66cadbb4'
  says: the same update with one signature reverts with the invalid-signature error
  for:
  - action
  - evidence-3
- id: no-owner
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  data: '0x8da5cb5b'
  reverts: true
  says: owner() does not answer at the block
  for:
  - notes
- id: no-admin
  call: '0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6'
  data: '0xf851a440'
  reverts: true
  says: admin() does not answer at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe5b2c60, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Filed at block 26,671,451 per the #3803 ruling (the pinned block 26,438,999 has no code; code first
    appears at 26,443,496; the census saw 66 recoveries through 26,449,182). Unverified 15,442-byte vault (not a
    proxy, no upgrade, no owner): selector 0x07a1d61d builds an EIP-712 digest, loops over the stored signer list
    (three signers, slot 1), recovers each signature with ECDSA (ecrecover, all gas) and requires it to equal signerList[i],
    needing threshold 2 (slot 0 bits 8-15), then marks the id used and transfers the asset or ETH to the recipient;
    a zero recovery reverts. Selector 0xcab80044 rewrites the signer set and threshold only on signatures of the
    current signer set (epoch+1). A signer whose account takes real code stops recovering and the third party submitting
    the payout cannot make it vouch (unfixed: third-party). No ERC-1271 selector; not paused; the vault holds no
    ETH, USDC or USDT at the block; a real transaction emitted Paid. PQ-17 INFORMATIONAL, impact liveness, candidate
    (bytecode evidence). Earlier removal at the pinned block was reopened for a redo per #3803; fresh author wrote
    the card and a fresh refuter agreed with no objection. Card checked and accepted.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,671,451: selector 0x07a1d61d recovers signatures with ecrecover and matches two of three stored signers, and selector 0xcab80044 rewrites the set only on current-signer signatures."
  claims: "5ac92f95c12f58eb09253372b1516d3762933dd8cfac9401dc3aee0f255c1cea"
related: []
---

## What happens

This vault holds no ETH, USDC or USDT at the block; it pays a recipient on ECDSA signatures from at least two of its three stored signers. A signer with real code stops recovering under EIP-8151; a payment using its signature fails, and the submitting third party cannot make it vouch.

## Evidence

- The [code](https://etherscan.io/address/0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6#code) has payout selector 0x07a1d61d: it recovers signatures with ECDSA, matches them to the stored signer list and needs two of three.
- A [real transaction](https://etherscan.io/tx/0x3a665ccb68254b06d841a76ae1e43785968e204a812f1c685e26d570e75bd8cb) called the vault and emitted Paid for a USDT transfer; 3 Paid and 7 Deposited events fell in its first 2,000 blocks.
- The [code](https://etherscan.io/address/0xfe5b2c6060bc39b9b65fce4d8b175e7357b7fcf6#code) has selector 0xcab80044, an update signed by the current signers that writes the new set and threshold.

## Reviewer notes

### Mechanism

At block 26,671,451 the address is a 15,442-byte contract with no proxy or delegation. Selector 0x07a1d61d decodes (uint256 id, address asset, address recipient, uint256 amount, uint64 deadline, uint256 bitmap, bytes[] signatures). It rejects a used id, expired deadline, disabled asset and over-limit amount, builds an EIP-712 digest (typehash 0x26f8ac19... over id, asset, recipient, amount and deadline), then loops over the signers in slot 1: for each set bit of the bitmap it calls ECDSA.recover(digest, signatures[i]) and requires the result to equal signerList[i]; the matched count must reach threshold 2 from slot 0 bits 8-15. It marks the id used, adds the amount to spent, emits Paid(bytes32,address,address,uint256), and sends the asset (ERC20 transfer) or ETH to the recipient. The ecrecover call at 0x3001 forwards all GAS. Under EIP-8151 a signer with real code makes ecrecover return nothing, so recover reverts with 0x66cadbb4. Selector 0xcab80044 takes (address[] signers, uint8 threshold, uint256 bitmap, bytes[] signatures), hashes typehash 0x7d7bc7d2... over keccak(packed new signers), new threshold and epoch+1, verifies the current signer set through the same 0x15dd check, then writes the new signer array to slot 1 and threshold to slot 0. No owner exists; changing the set requires the current signers' signatures.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: not a proxy or clone: the dossier's EIP-1967, EIP-1822, beacon and ZeppelinOS slots are empty and no DELEGATECALL or upgrade selector is in the code; the 15,442 bytes run at this address.
- Ruled out: the precompile call forwards GAS (ecrecover), so no fixed-gas path applies; the dossier has no replay or sender-gas-limit transaction for this address.
- Ruled out: no ERC-1271 path: 0x1626ba7e is absent (no-1271); a signer with code is not asked another way.
- Ruled out: the payout can be called by another account: a call from 0x...1234 with the signer list replaced by a test key passes with two signatures (pay-two) and fails with one (pay-one); the signer does not send it and its code cannot run in it to vouch.
- Ruled out: the stored signers have no code at the block (signer0-code, signer1-code, signer2-code), and none is migrated yet.
- Ruled out: owner() and admin() revert (no-owner, no-admin); the code that writes slot 1 or the threshold is 0xcab80044 (update-writes), and it requires the current signer set (update-two, update-one).
- Ruled out: the address is in use: it holds no ETH, USDC or USDT (eth-balance, usdc-balance, usdt-balance), took seven deposits and emitted three Paid events in its first 2,000 blocks (deposited-logs, paid-logs), and a real transaction succeeded (paid-tx).
- Ruled out: the dossier has one copy and no family; no other address runs this code.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
