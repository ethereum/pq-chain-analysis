---
id: mortgageconversionvaultbyoe-4e4bb6e9-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  name: mortgageconversionvaultbyoe
  project: mortgagefi
  code: verified
  code_url: https://etherscan.io/address/0x4e4bb6e919dde458a4d30dd12527cb240e240ba8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Approve spenders by a direct approve call, not a permit signature, once your account runs real code.
evidence_level: source
checks:
- id: recover
  source: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  file: contracts/protocol/ciabv2erc20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  file: contracts/protocol/ciabv2erc20.sol
  lines:
  - 154
  - 156
  has: recoveredAddress == owner
  says: the recovered address must equal the owner, and then the owner's allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  file: contracts/protocol/ciabv2erc20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  file: contracts/protocol/mortgageconversionvaultbyoe.sol
  lines:
  - 69
  - 73
  has: _mint(receiver, assets);
  says: deposit takes the entry coin from the caller and mints shares 1:1
  for:
  - what
- id: entry
  call: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: entryCoin()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the entry coin is WETH
  for:
  - what
- id: supply
  call: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares are outstanding at the block
  for:
  - what
  - whose
- id: team
  call: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: name()(string)
  is: mortgagefi-conversion-usdc-weth
  says: the token's on-chain name names MortgageFi
  for:
  - project
  - what
- id: no1271
  selector: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - notes
- id: no-proxy
  storage: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  is: '8899497'
  says: the vault holds about 8.9 USDC, its conversion reserve paid out on withdraw and redeem
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  is: '0'
  says: the vault holds no WETH deposited by users
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  is: '0'
  says: the vault holds no ETH
  for:
  - whose
- id: no-upgrade
  selector: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-owner
  selector: '0x4e4bb6e919dde458a4d30dd12527cb240e240ba8'
  fn: owner()
  absent: true
  says: the code has no owner, so no admin can change its settings
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e4bb6e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: left not established on a confirmed card; the 8.9 USDC is the operator''s conversion reserve
    (no shares outstanding, no WETH held), so whose should be operator; facts: Upgradeable shows not established;
    the address is no proxy and its code has no owner, upgrade or setter, so upgradeable should be no (the card
    was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MortgageFi conversion vault: share permit by ECDSA only; approve works directly. INFORMATIONAL
    PQ-19 notice, not LOW; no shares exist at the block but anyone can deposit. Refuter objected on two facts: reader
    set whose operator (0 shares, ~8.9 USDC conversion reserve, no WETH or ETH) and upgradeable no (no proxy slot,
    no upgrade or owner function), both with checks.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ciabv2erc20.sol:130,154) with no ERC-1271 path, while approve (lines 68-69) sets the same allowance by direct call; supply 0 on node"
  claims: "1a8422855ad2c32cc6d8ff2834ffb0dbdb5121d6ab21a9ee9c1fc23bae7002fa"
related: []
---

## What happens

This MortgageFi conversion vault issues shares for deposited WETH, and its permit sets a share allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; a direct approve still works, and no shares are outstanding at this block.

## Evidence

- [permit](https://etherscan.io/address/0x4e4bb6e919dde458a4d30dd12527cb240e240ba8#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the same allowance by direct call.

## Reviewer notes

### Mechanism

permit (ciabv2erc20.sol, lines 116-160) recovers an EIP-712 Permit digest with ecrecover (line 130), requires the recovered address to be non-zero and equal to owner (line 154), and writes allowance[owner][spender] (line 156). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with INVALID_SIGNER for that owner; an EIP-7702 delegation still recovers. approve (lines 68-69) writes the same allowance for msg.sender with no signature, so the holder keeps the act. Shares are minted 1:1 for WETH (entryCoin) in deposit/mint and burned in withdraw/redeem, which pay USDC (asset). totalSupply is 0 at the block, so no holder currently has shares to approve; deposits stay open to anyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 130-156), and the selector isValidSignature(bytes32,bytes) is absent from the runtime code.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas forwarded by the compiler, and no other party holds and acts on a permit signature later on chain.
- Ruled out: an upgrade or admin path: the EIP-1967 implementation slot is empty, the code has no upgradeTo, upgradeToAndCall or owner function, and the source sets tickets, mortgagePoolContract, entryCoin and CLoracle only in the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
