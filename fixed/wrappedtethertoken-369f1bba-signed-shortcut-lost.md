---
id: wrappedtethertoken-369f1bba-signed-shortcut-lost
format: 2
title: Wrapped USDT holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x369f1bba78f32fc23a3f7873d646747cb5bb6d8d'
  name: WrappedTetherToken
  code: verified
  code_url: https://etherscan.io/address/0x67caa506fc599896f1f9cee829416156fa952a40#code
  proxy_of: '0x67caa506fc599896f1f9cee829416156fa952a40'
  copies: 3
  family: fdbcfe63dd4cbe4621f75eab58bf8dd5
  upgradeable: 'yes'
  admin: '0xf4a4c45ae73a44807eb6b67604b51d3e1bb2751d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders with approve, not permit, before moving a holder account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x67caa506fc599896f1f9cee829416156fa952a40'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and accepts only the owner's recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x67caa506fc599896f1f9cee829416156fa952a40'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool)
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: wrap
  call: '0x369f1bba78f32fc23a3f7873d646747cb5bb6d8d'
  fn: originalToken()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the token wraps USDT
  for:
  - what
- id: supply
  call: '0x369f1bba78f32fc23a3f7873d646747cb5bb6d8d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: deposit
  source: '0x67caa506fc599896f1f9cee829416156fa952a40'
  file: contracts/tokens/WrappedTetherToken.sol
  lines:
  - 43
  - 50
  has: _mint(msg.sender, _amount);
  says: deposit mints the wrapper to any caller that is not blocked, against USDT it pulls
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-369f1bba-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs WrappedTetherToken, which inherits ERC20PermitUpgradeable. permit (lines 56-75)
    recovers the signer of the EIP-712 hash with ECDSAUpgradeable.recover and requires signer == owner, then calls
    _approve. ERC20Upgradeable.approve (line 141) sets the same allowance from msg.sender with no signature. deposit
    mints the wrapper against USDT pulled from the caller; totalSupply is 0 at the block. INFORMATIONAL PQ-19 (was
    LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: permit accepts only the ECDSA-recovered owner, approve offers a direct path, the token wraps USDT and its supply is 0. That makes it a PQ-19 migration notice rated INFORMATIONAL, with liveness impact."
  claims: "eabf75ffb85485fa4a779089170806f81280e7f8f07670f7c6b7bc8d14f22fa8"
related: []
---

## What happens

This wrapped USDT token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Its supply is zero at the block, and anyone can deposit USDT to mint it.

## Evidence

- [permit](https://etherscan.io/address/0x67caa506fc599896f1f9cee829416156fa952a40#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The proxy runs WrappedTetherToken, which inherits ERC20PermitUpgradeable. permit (lines 56-75) recovers the signer of the EIP-712 hash with ECDSAUpgradeable.recover and requires signer == owner, then calls _approve. ERC20Upgradeable.approve (line 141) sets the same allowance from msg.sender with no signature. deposit mints the wrapper against USDT pulled from the caller; totalSupply is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path in permit: lines 71-72 compare the recovered address with the owner only.
- Ruled out: fixed gas: the recovery is a plain ecrecover through ECDSAUpgradeable, with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
