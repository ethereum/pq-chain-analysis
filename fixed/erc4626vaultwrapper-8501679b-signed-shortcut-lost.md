---
id: erc4626vaultwrapper-8501679b-signed-shortcut-lost
format: 2
title: BTCu holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  name: ERC4626VaultWrapper
  project: lombard-finance
  code: verified
  code_url: https://etherscan.io/address/0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2#code
  proxy_of: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  copies: 2
  family: 86fb7c1ce827b8dcac19c3309f5c3a7c
  upgradeable: 'yes'
  admin: '0x89963f51c59166a740936888aca72c911f3fe10d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell BTCu holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  says: the proxy runs the ERC4626VaultWrapper code at 0x9a7ca5e9
  for:
  - what
- id: name
  call: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  fn: name()(string)
  is: Bitcoin Underwriting Strategy
  says: the token's name at this address is Bitcoin Underwriting Strategy
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  fn: symbol()(string)
  is: BTCu
  says: the token's symbol at this address is BTCu
  for:
  - evidence-3
  - what
- id: supply
  call: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  fn: totalSupply()(uint256)
  is: 14053
  says: BTCu has 14,053 base units of supply at the block
  for:
  - evidence-3
- id: asset
  call: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  fn: asset()(address)
  is: '0xe26c57f9c23f2f385bdb98886ec4e598f7f5a44c'
  says: the wrapper's asset is the capBTCv vault token 0xE26c57F9C23F2F385BdB98886EC4E598f7F5a44c
  for:
  - evidence-3
- id: asset-symbol
  call: '0xe26c57f9c23f2f385bdb98886ec4e598f7f5a44c'
  fn: symbol()(string)
  is: capBTCv
  says: the asset token's symbol is capBTCv
  for:
  - evidence-3
- id: asset-bal
  call: '0xe26c57f9c23f2f385bdb98886ec4e598f7f5a44c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  is: 14053
  says: the wrapper holds 14,053 base units of its asset at the block
  for:
  - evidence-3
- id: total-assets
  call: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  fn: totalAssets()(uint256)
  is: 14053
  says: the wrapper's total assets equal its supply, 14,053 base units
  for:
  - evidence-3
- id: permit-fn
  selector: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  fn: approve(address,uint256)
  says: the implementation code has approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: ecrecover
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: empty-recovery
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 144
  has: if (signer == address(0)) {
  says: an empty ecrecover result is treated as address(0) and an invalid signature
  for:
  - what
- id: revert
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts when the recovery returns no address
  for:
  - what
- id: approve-direct
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: team
  source: '0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2'
  file: contracts/stakeAndBake/depositor/veda/ERC4626VaultWrapper.sol
  line: 19
  has: This contract is part of the Lombard.Finance protocol
  says: 'the verified source names the team: Lombard.Finance'
  for:
  - project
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
- who: r-8501679b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BTCu wrapper proxy: permit recovers with ECDSA and requires the signer to equal the owner (ERC20PermitUpgradeable
    66-69), while approve sets the caller''s allowance directly (ERC20Upgradeable 155-158). No ERC-1271 selector;
    supply is 14,053 base units backed 1:1 by capBTCv. Re-rated LOW to INFORMATIONAL (PQ-19): only permit stops
    when a holder''s account takes real code; approve remains. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: The initialized BTCu wrapper proxy runs ERC4626VaultWrapper; permit recovers with ECDSA and compares to the owner, approve sets the caller's allowance directly, no ERC-1271 selector is present, and supply is nonzero."
  claims: "230a34e8e4a97b45d197d8611e2abc549dd7596badc69816c56c52192b5e592b"
related: []
---

## What happens

This proxy is Lombard's BTCu wrapper token; its permit approves a spender from an ECDSA signature by the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation still recovers. The holder can still set the same allowance by calling approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2#code) recovers the signer with ECDSA and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x9a7ca5e9d6713e9844c073bfe288a8c87b080ed2#code) sets the caller's own allowance without a signature.
- [Proxy](https://etherscan.io/address/0x8501679bba4cb64aa77b2f3fa9c2c5cff2659c4e) is initialized and in use: BTCu has 14,053 base units of supply, backed 1:1 by its capBTCv asset.

## Reviewer notes

### Mechanism

The proxy runs ERC4626VaultWrapper at 0x9a7ca5e9 (EIP-1967 implementation slot). permit is OpenZeppelin's ERC20PermitUpgradeable (lines 49-72): it checks the deadline, hashes the EIP-712 Permit struct with the owner's nonce, requires ECDSA.recover(hash, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). ECDSA.tryRecover (ECDSA.sol line 142) calls the ecrecover precompile and treats an empty result as address(0) (lines 143-144), which _throwError turns into ECDSAInvalidSignature (lines 166-167). Under EIP-8151 the precompile returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable lines 155-159, not overridden) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Neither permit nor approve checks the transfer pause, and the token is not paused at the block. The wrapper is initialized: name Bitcoin Underwriting Strategy, symbol BTCu, total supply 14,053 base units, and it holds 14,053 base units of its capBTCv asset (asset 0xE26c57F9C23F2F385BdB98886EC4E598f7F5a44c). No other function in the verified source recovers a signature, and the implementation code holds neither ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a permit owner with code: permit calls only ECDSA.recover (ERC20PermitUpgradeable line 66), and neither isValidSignature selector is in the implementation bytecode (checks no-1271, no-1271-legacy).
- Ruled out: another signed function left out of this card: read the verified source of ERC4626VaultWrapper and its inherited contracts; only ERC20PermitUpgradeable calls ECDSA.recover, inside permit.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover calls Solidity's ecrecover builtin (ECDSA.sol line 142), which forwards all gas; this is not a fixed-gas finding.
- Ruled out: a pause closing the path: paused() is false at the block (check not-paused), and neither permit nor approve checks the pause.
- Ruled out: an unused implementation or retired copy: this address is an initialized proxy in use, with a name, symbol, supply and its asset held (checks name, symbol, supply, asset-bal).
- Ruled out: the wrapper's deposit, mint, withdraw and redeem functions: they take no signature and are direct calls, not a signed path.
- Ruled out: other copies: the row counts 2 addresses running this code; this card is about this address's own state and use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
