---
id: vault-01ba6972-signed-shortcut-lost
format: 2
title: ynRWAx holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  name: Vault
  project: yieldnest
  code: verified
  code_url: https://etherscan.io/address/0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b#code
  proxy_of: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x90ae998b7920f7c5eb27d792f710ac5eacf5c7dc'
value:
  usd: 4703
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell ynRWAx holders whose accounts will take real code to approve spenders by a direct call instead of a
  signed permit.
evidence_level: source
checks:
- id: impl
  storage: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  says: the proxy runs implementation 0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b
  for:
  - evidence-1
- id: name
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: name()(string)
  is: YieldNest RWA MAX
  says: its name is YieldNest RWA MAX
  for:
  - project
  - what
- id: sym
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: symbol()(string)
  is: ynRWAx
  says: its symbol is ynRWAx
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  is: '4704518742'
  says: the vault holds 4,704.52 USDC
  for:
  - what
- id: supply
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: totalSupply()(uint256)
  is: '8428502445105811346587407'
  says: 8,428,502.45 ynRWAx shares are in supply
  for:
  - what
  - whose
- id: hold-f05b
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf05bc5c38a8f5e3d98c72f11bc59e713f8a32228'
  is: '54450691733521174252633'
  says: 0xf05bc5c3…2228 holds 54,450.69 ynRWAx
  for:
  - whose
- id: f05b-code
  code: '0xf05bc5c38a8f5e3d98c72f11bc59e713f8a32228'
  is: contract
  says: that holder is a contract
  for:
  - notes
- id: last-transfer
  logs: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26419160
  to: 26419160
  count: 1
  says: a Transfer of ynRWAx between holders was logged at block 26,419,160 (2026-11-15)
  for:
  - whose
- id: paused
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: inherits
  source: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  file: src/BaseVault.sol
  line: 62
  has: abstract contract BaseVault is IVault, ERC20PermitUpgradeable, AccessControlUpgradeable, ReentrancyGuardUpgradeable
    {
  says: the vault inherits OpenZeppelin's ERC-2612 permit
  for:
  - what
- id: permit
  source: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: spend
  source: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  file: src/BaseVault.sol
  lines:
  - 592
  - 594
  has: _spendAllowance(owner, caller, shares);
  says: a withdrawal by someone other than the owner spends the owner's allowance
  for:
  - notes
- id: no1271
  selector: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - justification
  - what
- id: permit-sel
  selector: '0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code holds permit
  for:
  - notes
- id: admin-owner
  call: '0x90ae998b7920f7c5eb27d792f710ac5eacf5c7dc'
  fn: owner()(address)
  is: '0x0971628c7d3c6009d309165fedcc47a12e5158f1'
  says: the proxy admin is owned by 0x0971628c…58f1
  for:
  - notes
- id: admin-delay
  call: '0x0971628c7d3c6009d309165fedcc47a12e5158f1'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: that owner is a timelock with a one-day delay
  for:
  - notes
- id: assets-list
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: getAssets()(address[])
  is:
  - '0xda7d2025c7f1f1a1d34ab3f4df01102d0428e574'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xf6e1443e3f70724cec8c0a779c7c35a8dcda928b'
  says: the vault's assets are WUSDC, USDC and the ynFlex strategy share
  for:
  - what
- id: strategy-sym
  call: '0xf6e1443e3f70724cec8c0a779c7c35a8dcda928b'
  fn: symbol()(string)
  is: ynFlex-USDC-ynRWAx-SPV1
  says: the third asset is YieldNest's USDC flex strategy share
  for:
  - what
- id: strategy-bal
  call: '0xf6e1443e3f70724cec8c0a779c7c35a8dcda928b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  is: '8412477575828'
  says: the vault itself holds 8,412,477.58 strategy shares
  for:
  - what
- id: total-assets
  call: '0x01ba69727e2860b37bc1a2bd56999c1afb4c15d8'
  fn: totalAssets()(uint256)
  is: '9244283355873'
  says: the vault reports 9,244,283.36 USDC of total assets
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01ba6972, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 / value: the sentence leaves the reader with a vault holding 4,704.52 USDC behind 8.43
    million shares, but the vault itself also holds 8,412,477.58 ynFlex-USDC-ynRWAx-SPV1 strategy shares and totalAssets()
    is 9,244,283.36 USDC. Fix: ''The YieldNest RWA MAX vault (ynRWAx) has 8.43 million shares in supply and reports
    9.24 million USDC of assets, held almost entirely as 8.41 million ynFlex-USDC-ynRWAx-SPV1 strategy shares, plus
    4,704.52 USDC.'' (checks: totalAssets()(uint256) = 9244283355873; (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (YieldNest RWA MAX, the Vault family''s richest copy in use): OZ5 permit,
    ECDSA only, no ERC-1271, beside approve; 8.43M shares, 9.24M USDC of reported assets held mostly as flex strategy
    shares plus 4,704.52 USDC; users'' shares (two thirds queued in YieldNest''s withdrawal contract); timelocked
    proxy admin. INFORMATIONAL PQ-19, liveness. Refuter objected that what-1 understated the assets; the reader
    applied its fix with its checks and resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team yieldnest rests on `name`: YieldNest RWA MAX"
  claims: "766bf0a99851511471fabe7f89bd9be42bcd4f5b742a7f1afd127969503e4c9a"
related: []
---

## What happens

ynRWAx has 8.43M shares and reports 9.24M USDC of assets, nearly all as 8.41M flex strategy shares, plus 4,704.52 USDC. Its permit takes only an ECDSA signature of the owner named in the call; an owner whose account has real code loses it but keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs Vault 0xb46d7014c1a29b6a82d8ecde5ad29d5b09ac7a1b (BaseVault inherits OpenZeppelin ERC20PermitUpgradeable v5). permit hashes the EIP-712 Permit struct, calls ECDSA.recover (plain ecrecover, all gas but 1/64 forwarded) and reverts unless the recovered address equals owner; then _approve. The allowance lets a spender withdraw or redeem a holder's shares (_withdraw spends it when caller != owner). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner; approve sets the same allowance for msg.sender, and the holder can also withdraw itself. The implementation has no isValidSignature selector. The vault is not paused. The proxy admin 0x90ae998b…c7dc is owned by 0x0971628c…58f1, a contract with getMinDelay 86,400 (a timelock). The latest Transfer found before the block, scanning back in 2,000-block ranges, is at block 26,419,160 (2026-11-15), 54.38 ynRWAx moved to 0xf05bc5c3…2228, a contract holding 54,450.69 ynRWAx.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An unused address: 8,428,502.45 ynRWAx are in supply, held by others, and shares moved on 2026-11-15.
- Ruled out: An ERC-1271 route for owners with code: the implementation has no isValidSignature(bytes32,bytes) selector and permit calls ECDSA.recover only.
- Ruled out: A break with nobody migrating: ECDSA.recover calls ecrecover with all but 1/64 of the gas; no fixed gas amount.
- Ruled out: Another signature path: the vault's own source has no other recovery; permit is inherited from OpenZeppelin.
- Ruled out: Copies: the ABDY vault 0x9965d20cf82e9f60fe5457322fb3594eeddec7c1 runs implementation 0xcdde0318…ab00 with the same source and has its own card; the implementation 0xb46d7014…7a1b is used behind this proxy.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
