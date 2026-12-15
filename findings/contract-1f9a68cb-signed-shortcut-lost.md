---
id: contract-1f9a68cb-signed-shortcut-lost
format: 2
title: WETH/USDT pair token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f9a68cbda029201b131ae54aad6484927eca0fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: approve(address,uint256)
  says: the code has the direct approve function
  for:
  - what
- id: no-1271
  selector: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: ec-call
  bytecode: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  has: 60015afa156105b05773ffffffffffffffffffffffffffffffffffffffff8551169081151591826105a6575b50501561054857
  says: permit calls the ecrecover precompile at 0x01 with all remaining gas and requires a non-zero recovered address
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  has: 5b149050388061053556
  says: the recovered address must equal the owner named in the call before the approval is written
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-err
  bytecode: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the code carries the ''UniswapV2: INVALID_SIGNATURE'' error text'
  for:
  - evidence-1
- id: typehash
  bytecode: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - evidence-1
- id: approve-code
  bytecode: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  has: 5b6024359033612ae756
  says: approve passes the caller as owner to the internal approve, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: an account approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the pair's total supply is the 1,000-unit minimum
  for:
  - evidence-3
  - what
- id: bal0
  call: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the whole supply sits at the zero address, so no holder exists
  for:
  - evidence-3
  - what
- id: token0
  call: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: token0()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pair's first token is WETH
  for:
  - what
- id: token1
  call: '0x1f9a68cbda029201b131ae54aad6484927eca0fa'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the pair's second token is USDT
  for:
  - what
- id: not-uni
  call: '0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f'
  fn: getPair(address,address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: '0x0d4a11d5EEaaC28EC3F61d100daF4d40471f1852'
  says: Uniswap V2's WETH/USDT pair is another address, not this one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f9a68cb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Not Uniswap''s pair (getPair). Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the minimum supply; getPair shows it is not Uniswap's"
  claims: "9211d7383c7c7562b377e232a43557b06e5803bb8c3cb5c3a8ce0b7c0a30b9b4"
related: []
---

## What happens

This WETH/USDT pair token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve. It is dormant: its only supply is the 1,000-unit minimum at the zero address. A holder whose account takes real code would lose permit but keep approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x1f9a68cbda029201b131ae54aad6484927eca0fa#code) recovers the signer with ecrecover and needs it non-zero and equal to the named owner.
- [approve](https://etherscan.io/address/0x1f9a68cbda029201b131ae54aad6484927eca0fa#code) sets the caller's allowance with no signature.
- [The pair](https://etherscan.io/address/0x1f9a68cbda029201b131ae54aad6484927eca0fa#code) has a total supply of 1,000 units, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (0xd505accf, at 0x039f) requires deadline >= block.timestamp, increments nonces[owner], hashes the EIP-2612 Permit typehash with owner, spender, value, nonce and deadline under 0x1901 and the stored DOMAIN_SEPARATOR, and calls the precompile at 0x01 with all remaining gas (0x050a). It requires the recovered address to be non-zero and equal to the owner argument (0x0513-0x0539, 0x05a6), else reverts 'UniswapV2: INVALID_SIGNATURE', then runs the internal approve at 0x2ae7 (allowance mapping in slot 2, Approval event). approve (0x095ea7b3, at 0x18fa) calls the same 0x2ae7 with CALLER as owner and no other guard. At the block totalSupply and balanceOf(0x0) are both 1000: only the minimum liquidity at the zero address exists, so no holder can use permit today; a new mint would reopen it. initialize and sync answer only to the slot-10 address; the token-out helper (0x2533, used by swap, burn and skim) consults a list set by the slot-8 address through 0x44d931c2 and checks the execution environment at 0x2bef. These are deployer-set paths, not signed ones.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature(bytes32,bytes) (0x1626ba7e) nor the legacy (bytes,bytes) (0x20c13b0b) selector is in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call at 0x050a forwards GAS (5a fa), so no rated gas finding stands beside this notice.
- Ruled out: no copies and no proxies run this code (dossier copies: [], scan.proxy: null); this address is not a proxy and has no upgrade path in the bytecode (no DELEGATECALL).
- Ruled out: that this is Uniswap's WETH/USDT pair: Uniswap V2's factory getPair(WETH, USDT) returns 0x0d4a11d5eeaac28ec3f61d100daf4d40471f1852, not this address, although this code stores that factory as factory().
- Ruled out: paths open only to deployer-set addresses (initialize, sync, the list setter 0x44d931c2 and the token-out routing) are not signed paths and are left out of the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
