---
id: contract-75bd4bdb-signed-shortcut-lost
format: 2
title: SuperEarn QA vault holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder who moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75bd4bdb50925b2e3ff5748cb2a629463338e82d'
  project: superearn
  code: bytecode
  code_url: https://etherscan.io/address/0x75bd4bdb50925b2e3ff5748cb2a629463338e82d#code
  proxy_of: '0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d'
  copies: 2
  family: df45d21b3e7f7640f26c789cc8bd3ef2
  upgradeable: 'yes'
  admin: '0xcd85408e3ba9eb859b790055ca9e1a86cd017f50'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders with a direct approve call before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x75bd4bdb50925b2e3ff5748cb2a629463338e82d'
  fn: name()(string)
  is: QA SuperEarn USDC Cooldown Vault
  says: the vault names itself QA SuperEarn USDC Cooldown Vault on chain
  for:
  - project
  - what
- id: sel-permit
  selector: '0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation holds the ERC-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks an owner through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the implementation holds the OpenZeppelin revert text ''ERC20Permit: invalid signature'', raised when the
    recovered signer is not the owner'
  for:
  - what
- id: approve
  call: '0x75bd4bdb50925b2e3ff5748cb2a629463338e82d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xb5037AEB6414d4AC95DFE2F9E1372F8c8bDE0e05'
  is: true
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x75bd4bdb50925b2e3ff5748cb2a629463338e82d'
  fn: totalSupply()(uint256)
  is: '59645846'
  says: the vault has 59,645,846 share units outstanding, so it is initialized and in use
  for:
  - notes
- id: proxy-fwd
  source: '0x75bd4bdb50925b2e3ff5748cb2a629463338e82d'
  file: src/superearn/periphery/TransparentUpgradeableProxy.sol
  lines:
  - 95
  - 103
  has: if (msg.sender == _proxyAdmin()) {
  says: calls from holders are forwarded to the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75bd4bdb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Vault proxy with an unverified implementation whose code was read at the block (candidate); shares outstanding,
    holders not identified, whose empty. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Impl bytecode has permit, the Permit typehash, ecrecover with all gas and no 1271 selector; a holder's direct approve returns true at the block; proxy forwards non-admin calls (lines 95-103)"
  claims: "ecbdf24f672833c18173b52b8ba3ecce1b119a2aae13b6077712a3cebb58dbb1"
related: []
---

## What happens

This SuperEarn USDC vault lets a share holder approve a spender with a permit signature, which it recovers with ECDSA and compares with the owner. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- The vault's [code](https://etherscan.io/address/0x75bd4bdb50925b2e3ff5748cb2a629463338e82d#code) has an ERC-2612 permit that recovers the signer with ECDSA and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy (verified proxy source) whose calls from holders are forwarded to an unverified implementation 0xfb0f50e6180e2a6269fad1dc61c91b3ae07c9f1d (20,101 bytes). The implementation reads as an OpenZeppelin ERC-4626-style vault with ERC20Permit: it holds the permit selector, the ERC-2612 Permit typehash, the revert texts 'ERC20Permit: invalid signature' and 'ECDSA: invalid signature', and one call to the ecrecover precompile forwarding all gas (PUSH1 0x01 GAS STATICCALL). The name on chain is 'QA SuperEarn USDC Cooldown Vault' and 59,645,846 share units are outstanding at the block. Under EIP-8151 ecrecover returns nothing for an owner with real code, the ECDSA library reverts, and permit fails for that holder; approve(address,uint256) called directly by the holder returns true and sets the same allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount: the only recovery forwards all gas (GAS before STATICCALL to address 1), so nothing fails for everyone under EIP-8151.
- Ruled out: an unused address: name() answers 'QA SuperEarn USDC Cooldown Vault' and totalSupply() is 59,645,846 share units at the block.
- Ruled out: a recovery in the proxy itself: the proxy runtime has no STATICCALL, only DELEGATECALLs to the implementation.
- Ruled out: a second signed path: the only typed-data typehash recognised in the implementation is ERC-2612 Permit, and the scanner counts one recovery site.
- Ruled out: the test-permit calls drafted offline were not run: the bytecode checks show the permit path, and the owner comparison rests on the OpenZeppelin revert text.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
