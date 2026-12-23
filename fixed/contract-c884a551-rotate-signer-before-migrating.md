---
id: contract-c884a551-rotate-signer-before-migrating
format: 2
title: Vault stops paying out if two of its four signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer that takes real code stops counting, and two such signers leave too few to pay out or replace
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  code: bytecode
  code_url: https://etherscan.io/address/0xc884a55146d8aac61982bab13bb505dbc7b8d3cc#code
  copies: 11
  family: 9869e9cf792e2f7920cacc188e65a91d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
action: Replace each signer through the signer-set update before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  is: contract
  bytes: 12236
  says: the address holds 12,236 bytes of runtime code
  for:
  - evidence-1
- id: signers
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: signerList()(address[])
  is:
  - '0x6cf409702a788df8463a3d54ab5f3f792d907478'
  - '0x93b9c646213536eba7ac080a44c2247563fccd8b'
  - '0x10d640cc762248235b4f1751ae5aa96267c53ccb'
  - '0x938504cc7be070f96d6d3549f55a4432afacb4d9'
  says: four signer addresses are stored at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: threshold()(uint256)
  is: 3
  says: a payout needs three signatures
  for:
  - evidence-1
  - justification
  - what
- id: guardian
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: guardian()(address)
  is: '0xC4e5bB484F97a99169732931fcc0B5Ab503a798D'
  says: the guardian is an EOA at 0xC4e5…798D
  for:
  - notes
- id: paused
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: asset-usdc
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: assets(uint256)(address)
  args:
  - 0
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the first listed asset is USDC
  for:
  - what
- id: asset-usdt
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: assets(uint256)(address)
  args:
  - 1
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the second listed asset is USDT
  for:
  - what
- id: asset-usdg
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: assets(uint256)(address)
  args:
  - 2
  is: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  says: the third listed asset is USDG
  for:
  - what
- id: payout-no-sig
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  data: '0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x66cadbb4'
  says: a payout with no signature is refused
  for:
  - evidence-1
  - justification
  - what
- id: payout-threshold-zero
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  data: '0x07a1d61d1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the stored threshold replaced by zero, the same payout goes through
  for:
  - what
- id: update-no-sig
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  data: '0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x66cadbb4'
  says: the signer-set update with no signature is refused
  for:
  - action
  - justification
  - what
- id: update-threshold-zero
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  data: '0xcab8004400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the stored threshold replaced by zero, the same update goes through
  for:
  - action
  - what
- id: payout-tx
  tx: '0x19c3c65de8d878e36ee2d9cdb43c7817244f579595aee46021df65c36105c53e'
  to: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  ok: true
  says: a real payout from this vault, in a transaction that succeeded
  for:
  - notes
- id: replay-code
  replay: '0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da'
  run: eip8151_signer_code
  ok: false
  says: the same code reverts under EIP-8151 with real code at a signer
  for:
  - evidence-3
  - justification
  - what
- id: replay-delegated
  replay: '0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da'
  run: eip8151_signer_delegated
  ok: true
  says: the same code still recovers a signer that holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: ecrecover
  bytecode: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the ecrecover precompile on a 65-byte signature
  for:
  - what
- id: no-1271
  bytecode: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: signer-0
  code: '0x6cf409702a788df8463a3d54ab5f3f792d907478'
  is: empty
  says: signer 0 is an EOA at the block
  for:
  - notes
- id: signer-1
  code: '0x93b9c646213536eba7ac080a44c2247563fccd8b'
  is: empty
  says: signer 1 is an EOA at the block
  for:
  - notes
- id: signer-2
  code: '0x10d640cc762248235b4f1751ae5aa96267c53ccb'
  is: empty
  says: signer 2 is an EOA at the block
  for:
  - notes
- id: signer-3
  code: '0x938504cc7be070f96d6d3549f55a4432afacb4d9'
  is: empty
  says: signer 3 is an EOA at the block
  for:
  - notes
- id: pause-guard
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xef6d0f02'
  says: another account cannot pause the vault
  for:
  - notes
- id: pause-guardian
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xC4e5bB484F97a99169732931fcc0B5Ab503a798D'
  is: 0x
  says: the guardian can pause the vault
  for:
  - notes
- id: epoch
  call: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  fn: epoch()(uint64)
  is: 0
  says: the signer-set epoch is zero at the block
  for:
  - notes
- id: payout-eth
  tx: '0x19c3c65de8d878e36ee2d9cdb43c7817244f579595aee46021df65c36105c53e'
  to: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  ok: true
  says: a payout of ETH from this vault, in a transaction that succeeded
  for:
  - evidence-2
  - what
- id: payout-usdc
  tx: '0xc21588494ff3dd82b8cbf575720ea32d4680cfcf92f3cda3df7fab2ff4dbe98a'
  to: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  ok: true
  says: a payout of USDC from this vault, in a transaction that succeeded
  for:
  - evidence-2
  - what
- id: payout-usdt
  tx: '0x1711fa4a87a57bd3c11dab5b45b204960ca71a5ea6d992414990b1c1238de974'
  to: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  ok: true
  says: a payout of USDT from this vault, in a transaction that succeeded
  for:
  - evidence-2
  - what
- id: payout-usdg
  tx: '0x63a397aca8bab755ce633fc609e263c22ba9e2b715d98bb98a31791b32f2c6d2'
  to: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  ok: true
  says: a payout of USDG from this vault, in a transaction that succeeded
  for:
  - evidence-2
  - what
- id: replay-eip8151
  replay: '0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da'
  run: eip8151
  ok: true
  says: the same code still pays out under EIP-8151 with the signer a key
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  is: 0
  says: the vault holds no USDC at the block
  for:
  - notes
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  is: 0
  says: the vault holds no USDT at the block
  for:
  - notes
- id: usdg-balance
  call: '0xe343167631d89b6ffc58b88d6b7fb0228795491d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  is: 0
  says: the vault holds no USDG at the block
  for:
  - notes
- id: guardian-gate
  bytecode: '0xc884a55146d8aac61982bab13bb505dbc7b8d3cc'
  has: 336001600160a01b037f000000000000000000000000c4e5bb484f97a99169732931fcc0b5ab503a798d1614
  says: the code compares the caller with the guardian's address, the gate on its pause
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c884a551, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The vault pays out four assets only on a certificate signed by three of its four signers, and the
    signer-set update is gated by the same three of four, so two signers that take real code leave it unable to
    pay or rotate. The refuter agreed after re-running 49 checks and recorded three refinements: the EIP-8151 replay
    is tx 0xa957f078 on 0x0d628b, another address of the same family whose payout path is byte-identical and whose
    code differs only in the factory immutable; a certificate carrying four signatures reverts if any one signer
    has code, so the operator must re-issue it with three, which the card''s ''stops counting'' already implies;
    and the permissionless update needs the current threshold''s signatures, which the refuter proved by signing
    a Rotate digest with a throwaway key. The code is unverified, the vault holds nothing at the block, and no source
    names a team. PQ-17, INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four signers with threshold three, a payout and a signer-set update that both refuse without signatures and pass only with the threshold overridden to zero, plus no ERC-1271 selector, show two code-bearing signers leave too few."
  claims: "3f5eceb00f9b2a81030e40fb92ac759f9669db2a7110ff2c42ea449efed568a1"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers send the payout or signer-set update and first call each other's wallets to vouch, as neither has a caller gate (payout-threshold-zero, update-threshold-zero); the only caller check is the guardian's pause (guardian-gate, pause-guard, pause-guardian)."
related: []
---

## What happens

This vault pays out ETH, USDC, USDT and USDG with a payout signed by three of its four signers. A signer whose account takes real code stops counting; an EIP-7702 delegation still works. If two signers take real code first, it can neither pay out nor replace them, so rotate each before that.

## Evidence

- [The code](https://etherscan.io/address/0xc884a55146d8aac61982bab13bb505dbc7b8d3cc#code) stores four signers and a threshold of three, and refuses a payout with no signature.
- Real [payouts](https://etherscan.io/tx/0xc21588494ff3dd82b8cbf575720ea32d4680cfcf92f3cda3df7fab2ff4dbe98a) of USDC, USDT, USDG and ETH from this vault went to its guardian.
- The same code [reverts](https://etherscan.io/tx/0xa957f0787b72c3718af0907f64fc80f686e2d321cdfb02e5460cab0d031187da) under EIP-8151 when a signer has real code, and passes with a delegation.

## Reviewer notes

### Mechanism

The code has no verified source; this is read from the 12,236-byte runtime at block 26,438,999. The payout (selector 0x07a1d61d) builds the EIP-712 struct Payout(bytes32 id,address asset,address to,uint256 amount,uint64 expiry) from its arguments, recovers each signature with the ecrecover precompile, matches signer i by the bits of a signer bitmap, and requires as many signatures as the threshold in slot 0, byte 1. The signer-set update (selector 0xcab80044) takes a new address[] and uint8 threshold, signs over the current epoch plus one, and is gated by the same threshold; it writes the new threshold, the incremented epoch and the signer list in slot 1. The guardian can pause and unpause. No ERC-1271 selector is present, so a signer with real code is not asked.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: No verified source on Etherscan or Sourcify; the reading is the runtime bytecode, its disassembly and calls at the block.
- Ruled out: The replay is tx 0xa957f0… on 0x0D628bE1…, another address running the same code; the payouts cited above are this address's own.
- Ruled out: An ERC-1271 path for signers with real code: the bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: A fixed signer set: the update function takes a new list and is gated by the same threshold, so a migrated signer can be replaced while three signers remain.
- Ruled out: The guardian as an escape: setPaused from another account reverts NotGuardian, and the guardian's call only pauses.
- Ruled out: The vault holds 0 ETH, 0 USDC, 0 USDT and 0 USDG at the block.
- Ruled out: The study's one replay succeeds under EIP-8151 with the signer still a key and fails only with real code at the signer.

### Questions

- Which team runs this vault? No verified source or explorer tag names it; the guardian 0xC4e5bB…798D deployed it and the four signers are EOAs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: anyone may send the payout and the signer-set update, so the signers send them and vouch for each other.
