---
id: depositadapter-bd4458cf-signed-shortcut-lost
format: 2
title: VaultCraft adapter share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  name: DepositAdapter
  project: vaultcraft
  code: verified
  code_url: https://etherscan.io/address/0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f#code
  copies: 1
  admin: '0x22f5413c075ccd56d575a54763831c4c27a37bdb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any direct depositor that share permit stops once its account takes real code; a direct approve call
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 490
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  lines:
  - 514
  - 517
  has: if (recoveredAddress == address(0) || recoveredAddress != owner)
  says: permit reverts unless the recovered address equals the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: withdraw
  source: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  lines:
  - 148
  - 150
  has: IERC20(asset()).safeTransfer(receiver, assets);
  says: 'withdraw burns the holder''s shares and sends the asset to the receiver: deposits belong to share holders'
  for:
  - whose
- id: supply
  call: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: totalSupply()(uint256)
  is: 20019626500003119000000000
  says: the adapter has shares outstanding at the block
  for:
  - evidence-3
  - what
- id: asset
  call: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: asset()(address)
  is: '0x6ef3D766Dfe02Dc4bF04aAe9122EB9A0Ded25615'
  says: the adapter's underlying asset is primeETH
  for:
  - what
- id: name
  call: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: name()(string)
  is: VaultCraft Prime Staked ETH Adapter
  says: the share token's name on chain
  for:
  - what
- id: name-src
  source: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  file: src/vault/adapter/abstracts/DepositAdapter.sol
  lines:
  - 41
  - 45
  has: '"VaultCraft ",'
  says: the verified source names the share token after VaultCraft
  for:
  - project
- id: init
  storage: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the adapter was initialized at this address
  for:
  - notes
- id: vault-bal
  call: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  is: 20019626500003119000000000
  says: the VaultCraft vault holds every adapter share
  for:
  - evidence-3
  - what
  - whose
- id: vault-adapter
  call: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  fn: adapter()(address)
  is: '0xBD4458CfA154eA9ADE45BaF4dA6136cbC3A70f9f'
  says: the vault's adapter is this address
  for:
  - evidence-3
  - what
- id: vault-name
  call: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  fn: name()(string)
  is: Popcorn Prime Staked ETH Vault
  says: the holder is the Popcorn Prime Staked ETH Vault
  for:
  - evidence-3
  - whose
- id: vault-code
  code: '0x59fd900ca80bf914374aafb1d16ab12ae1234f77'
  is: contract
  says: the only holder is a contract
  for:
  - what
- id: paused
  call: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: paused()(bool)
  is: false
  says: the adapter is not paused
  for:
  - what
- id: open
  call: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: deposits are open to any receiver
  for:
  - what
- id: deposit-fn
  source: '0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC4626Upgradeable.sol
  lines:
  - 194
  - 201
  has: function deposit(uint256 assets, address receiver) public virtual returns (uint256) {
  says: anyone can deposit and receive shares directly, up to maxDeposit
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bd4458cf-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live VaultCraft adapter: ECDSA-only share permit, direct approve stays; only holder is vault
    0x59fd900c (a contract), so the notice is for direct depositors (deposits open). Card revised after the first
    refuter''s objection; second refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit (AdapterBase.sol:490,514) ecrecovers and requires owner match, no 1271 selector; approve (ERC20Upgradeable.sol:155) stays; open deposits, not paused, in use (supply, init); no duplicate."
  claims: "676d1b89f0f18fba87976d4a6fde76ae30a0a439b65ee1f6620ce1afe942ac04"
related: []
---

## What happens

This VaultCraft adapter issues primeETH vault shares; a holder approves a spender by signed permit or by approve. Its only holder is a VaultCraft vault, a contract. Deposits are open: a direct depositor whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f#code) recovers the signer with ecrecover and reverts unless it equals the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xbd4458cfa154ea9ade45baf4da6136cbc3a70f9f#code) sets an allowance for the caller's own shares without a signature.
- [Popcorn Prime Staked ETH Vault](https://etherscan.io/address/0x59fd900ca80bf914374aafb1d16ab12ae1234f77) holds every share and names this adapter as its adapter.

## Reviewer notes

### Mechanism

permit (AdapterBase.sol, lines 476-519) builds the EIP-712 Permit digest with the holder's nonce, calls ecrecover (line 490) and reverts with InvalidSigner unless the recovered address is non-zero and equals the owner argument (lines 514-515); then it sets the allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; an EIP-7702 delegated account still recovers. Neither ERC-1271 selector is in the runtime code. approve (ERC20Upgradeable.sol, lines 155-159) sets the caller's own allowance with no signature. The address is in use on its own: it was initialized (Initializable slot = 1), owner is an EOA, asset() is primeETH, totalSupply is 20,019,626,500,003,119,000,000,000 (27 decimals) and it holds 20,019,626,500,003,119 wei of primeETH, not paused, no strategy set. At the block every share is held by the VaultCraft vault 0x59fd900ca80bf914374aafb1d16ab12ae1234f77 (balanceOf equals totalSupply), whose adapter() is this address and which has the same owner; a contract signs no permit, so no current holder uses it. deposit and mint (ERC4626Upgradeable.sol, lines 194-214) are open to anyone while not paused, and maxDeposit is the maximum.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused implementation: the Initializable slot is 1, totalSupply() is 20,019,626,500,003,119,000,000,000 and asset() is primeETH at the block, so this address runs on its own; it is not a proxy or clone.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and permit has no such branch (lines 476-519).
- Ruled out: a fixed gas amount to the precompile: permit uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: a break with nobody migrating: the dossier lists no replays or recoveries for this code; nothing here fails under the change unless a holder moves to real code.
- Ruled out: a stored operator key: the recovered address is compared with the owner argument, the holder itself, not a stored key.
- Ruled out: a current holder that signs permits: the only holder is the vault 0x59fd900ca80bf914374aafb1d16ab12ae1234f77, a contract; the notice applies to future direct depositors.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
