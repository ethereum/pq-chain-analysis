---
id: pendlekarakvaultusdesy-fe2d3791-signed-shortcut-lost
format: 2
title: Pendle SY Karak USDe holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  name: PendleKarakVaultUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xd63a351dae6523a65a9d8c8291da80579785b0e8#code
  proxy_of: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that they can call approve
  directly.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d63a351dae6523a65a9d8c8291da80579785b0e8'
  says: the proxy's EIP-1967 implementation slot names 0xd63a351dae6523a65a9d8c8291da80579785b0e8, the address with
    the verified Pendle code
  for:
  - notes
- id: admin-impl
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  is: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  says: the proxy's admin contract confirms the proxy runs 0xd63a351dae6523a65a9d8c8291da80579785b0e8
  for:
  - notes
- id: admin-owner
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: owner()(address)
  is: '0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1'
  says: the proxy admin has an owner that can upgrade the implementation
  for:
  - notes
- id: permit-recover
  source: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the owner named in the call, then the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 121
  - 125
  has: _transfer(owner, to, amount);
  says: each holder moves its own token balance
  for:
  - whose
- id: no-erc1271
  bytecode: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector appears nowhere in the token's runtime code, so owners whose accounts have code
    are never asked through it
  for:
  - notes
- id: ecrecover-builtin
  source: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: 'the recovery is the ecrecover builtin, which forwards all remaining gas: no fixed gas amount is involved'
  for:
  - notes
- id: not-paused
  call: '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  fn: totalSupply()(uint256)
  is: '3043838450117036071618'
  says: the token has a supply held by its holders at the block
  for:
  - evidence-3
  - what
  - whose
- id: name
  call: '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  fn: name()(string)
  is: SY Karak USDE
  says: the token names itself SY Karak USDE
  for:
  - notes
- id: market-sy
  call: '0x6c06bbfa3b63ed344ceb3312df795edc8d29bdd5'
  fn: readTokens()(address,address,address)
  is:
  - '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  - '0x946d5dcC9705A31C2C51bdeDd895527f3BBEbDBe'
  - '0x20D2281b90C7611726d7BfD1b07C3Ea9f438F7F3'
  says: the Karak USDe market reads this address as its SY at the block
  for:
  - evidence-3
- id: stake-token
  call: '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  fn: stakeToken()(address)
  is: '0x4c9EDD5852cd905f086C759E8383e09bff1E68B3'
  says: the token staked through this SY is at 0x4c9EDD5852cd905f086C759E8383e09bff1E68B3
  for:
  - what
- id: usde-symbol
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: symbol()(string)
  is: USDe
  says: that stake token's symbol is USDe
  for:
  - what
- id: vault-kusde
  call: '0xbe3ca34d0e877a1fc889bd5231d65477779aff4e'
  fn: symbol()(string)
  is: KUSDe
  says: the vault whose shares this SY takes is Karak's KUSDe vault
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  is: 0
  says: this address holds no ETH
  for:
  - notes
- id: usde-balance
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  is: 0
  says: this address holds no USDe
  for:
  - notes
- id: kusde-balance
  call: '0xbe3ca34d0e877a1fc889bd5231d65477779aff4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe2d379117895fa6144b209c13894a17ab18c86c'
  is: 0
  says: this address holds no KUSDe
  for:
  - notes
- id: impl-unused
  call: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the implementation has no supply at its own address: it is not used alone'
  for:
  - notes
- id: impl-owner
  call: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation has no owner at its own address
  for:
  - notes
- id: impl-locked
  source: '0xd63a351dae6523a65a9d8c8291da80579785b0e8'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Karak/PendleKarakVaultERC20SY.sol
  lines:
  - 12
  - 14
  has: _disableInitializers();
  says: the implementation's constructor disables its initializers, so it cannot be initialized at its own address
  for:
  - notes
- id: team
  ref: https://github.com/pendle-finance/Pendle-SY-Public/blob/c3151a1737376bacba94a0298484b55953d8bc37/deployments/1-markets/KARAK-USDE-MAINNET-JAN2025.json
  says: Pendle's own deployment record names this address the SY of its Karak USDe market
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fe2d3791, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PendleKarakVaultUSDESY (live EIP-1967 proxy, supply 3,043.84 tokens, none self-held) approves spenders
    by EIP-2612 permit: permit''s sole recovery path is ecrecover with signer==owner (PermitUpg.sol 51-52), no ERC-1271
    selector in the 19,151-byte implementation, while direct approve (ERC20Upg.sol 144-148) sets the caller''s allowance
    signature-free; under EIP-8151 a holder whose account takes real code loses permit and keeps approve, so the
    PQ-19 migration notice at INFORMATIONAL stands, holders'' money. Fix: tell holders permit stops when their account
    takes real code, approve does not; no contract change needed. Project pendle pinned to Pendle''s own repository;
    refuter agreed (10 checks re-run, all 13 attempts made).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by re-run checks at block 26438999: the proxy's EIP-1967 slot names the verified PendleKarakVaultUSDESY, permit recovers through ECDSA.recover and requires equality with the owner named (lines 51-52) with the ecrecover builtin forwarding all remaining gas, neither ERC-1271 selector is in the runtime code, approve sets the caller's allowance signature-free, the token is not paused and has holders, and a live Pendle market still reads it as its SY. Nothing fails with nobody migrating, so the PQ-19 migration notice at INFORMATIONAL follows."
  claims: "cd9b6fb1fbef4a8daad85cca079272e36b64c75735612b3bb9f9050819a42c25"
related: []
---

## What happens

This Pendle token wraps USDe in Karak's vault; a holder approves a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve stays open. The token is not paused and has holders.

## Evidence

- [permit](https://etherscan.io/address/0xd63a351dae6523a65a9d8c8291da80579785b0e8#code) recovers the signer with ECDSA and requires it to be the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0xd63a351dae6523a65a9d8c8291da80579785b0e8#code) sets the same allowance for the caller with no signature.
- [A Pendle market](https://etherscan.io/address/0x6C06bBFa3B63eD344ceb3312Df795eDC8d29BDD5) still reads this token as its SY, and the token has holders.

## Reviewer notes

### Mechanism

The proxy runs PendleKarakVaultUSDESY (0xd63a351dae6523a65a9d8c8291da80579785b0e8), an SY token wrapping USDe deposited into Karak's vault: its stakeToken is USDe (0x4c9edd5852cd905f086c759e8383e09bff1e68b3) and its vault is the KUSDe share token (0xbe3ca34d0e877a1fc889bd5231d65477779aff4e). permit (PendleERC20PermitUpg.sol, lines 36-55) hashes the EIP-712 Permit struct, recovers the signer with ECDSA.recover (line 51), requires it to equal the owner in the call (line 52) and sets the allowance (line 54). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so the require fails; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol, lines 144-148) sets the same allowance for msg.sender with no signature; transfer moves a holder's balance (lines 121-125). ECDSA.recover uses the ecrecover builtin (ECDSA.sol, line 139), which forwards all remaining gas: no fixed amount. The final ERC-1271 selector appears nowhere in the runtime code, so owners with code are never asked through it. The proxy's admin (0xa28c08f165116587d4f3e708743b4dee155c5e64, owner 0x8119ec16f0573b7dac7c0cb94eb504fb32456ee1) can upgrade the implementation. At its own address the implementation has no supply, no owner and disabled initializers, so it is not used alone; the Karak USDe market reads this proxy as its SY.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners whose accounts have code: the final ERC-1271 selector appears nowhere in the token's runtime code, and permit's lines 36-55 have none, so the signed path is lost for them while approve remains.
- Ruled out: a closed path: paused() is false at the block and permit is not gated by the pause (only transfers are, through _beforeTokenTransfer).
- Ruled out: an unused address: the proxy is initialized (name SY Karak USDE, a supply held by holders) and the Karak USDe market reads it as its SY; at its own address the implementation has supply 0, owner 0x0 and disabled initializers.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through the ecrecover builtin with all remaining gas, so nothing fails under EIP-8151 alone; only an owner whose account takes real code loses permit.
- Ruled out: a signature held by another party and checked later: a permit is consumed at once by the transaction that carries it.
- Ruled out: wrong code: the proxy's EIP-1967 slot names 0xd63a351dae6523a65a9d8c8291da80579785b0e8 at the block and the proxy admin confirms it (other rows in this batch had an empty slot and token code at their own address; this one does not).
- Ruled out: value in this address: it holds no ETH, no USDe and no KUSDe at the block; the deposits moved on into the Karak vault system, and what holders rely on is the outstanding supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
