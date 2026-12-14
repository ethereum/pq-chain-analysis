---
id: rebalancer-585b8e41-signed-shortcut-lost
format: 2
title: Vault share permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve stays open by a direct call, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x585b8e4160607339ff425baf75b22506c1779fc2'
  name: Rebalancer
  code: verified
  code_url: https://etherscan.io/address/0x133c32b6a0ef2e091a11fe7234a14ebfe3dde21f#code
  proxy_of: '0x133c32b6a0ef2e091a11fe7234a14ebfe3dde21f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4299a750e30d48edbeb0eb18ace2ce5f68df19b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve with a direct call, not a signed permit, before moving the account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x133c32b6a0ef2e091a11fe7234a14ebfe3dde21f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x133c32b6a0ef2e091a11fe7234a14ebfe3dde21f'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: function approve(address spender, uint256 value)
  says: approve sets an allowance from the caller with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x585b8e4160607339ff425baf75b22506c1779fc2'
  fn: totalSupply()(uint256)
  is: 2985184
  says: the token has a nonzero share supply at the block
  for:
  - what
- id: impl
  storage: '0x585b8e4160607339ff425baf75b22506c1779fc2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000133c32b6a0ef2e091a11fe7234a14ebfe3dde21f'
  says: the EIP-1967 implementation slot names the Rebalancer implementation
  for:
  - name
  - proxy_of
  - upgradeable
- id: adminslot
  storage: '0x585b8e4160607339ff425baf75b22506c1779fc2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004299a750e30d48edbeb0eb18ace2ce5f68df19b2'
  says: the EIP-1967 admin slot names an admin that can upgrade
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-585b8e41, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: permit recovers the signer with ECDSA only, no ERC-1271 branch;
    approve stays a direct call.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:47-70) requires ECDSA signer == owner, no ERC-1271 or override; approve is a direct path; proxy, admin and nonzero supply read; Rebalancer.sol:19 calls it a vault"
  claims: "b060f36ba9698cf6d8d4295d8b82575d39adac4fcefafe70fada2b85a1b26150"
related: []
---

## What happens

The contract is an ERC-20 share token with permit: a holder can set an allowance with an ECDSA signature. A holder whose account takes real code can no longer sign a permit, because the recovered address must equal the owner; an EIP-7702 delegation keeps working. A direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x133c32b6a0ef2e091a11fe7234a14ebfe3dde21f#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

The address is a proxy whose implementation slot names the verified Rebalancer, which inherits ERC20PermitUpgradeable. permit (lines 47-70) hashes the typed data, recovers the signer with ECDSA.recover and reverts unless it equals owner; there is no ERC-1271 branch. approve (ERC20Upgradeable line 143) sets an allowance from msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: permit has no branch for owners with code.
- Ruled out: Unused implementation: this row is the proxy, initialized and with a share supply at the block.
- Ruled out: Rebalancer's own source has no permit override and no other recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
