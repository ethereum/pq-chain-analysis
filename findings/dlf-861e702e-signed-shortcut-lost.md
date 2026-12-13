---
id: dlf-861e702e-signed-shortcut-lost
format: 2
title: DLF token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x861e702e9d0fa68eae8f8735080b6ad1f5878f54'
  name: DLF
  code: verified
  code_url: https://etherscan.io/address/0xf21920a6949a37afb43629bbcae658243f6e0c45#code
  proxy_of: '0xf21920a6949a37afb43629bbcae658243f6e0c45'
  copies: 2
  family: f4bd532921b33121d3de896801280808
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 137
impact: liveness
action: Tell holders to approve spenders directly instead of by permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf21920a6949a37afb43629bbcae658243f6e0c45'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xf21920a6949a37afb43629bbcae658243f6e0c45'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf21920a6949a37afb43629bbcae658243f6e0c45'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x861e702e9d0fa68eae8f8735080b6ad1f5878f54'
  fn: totalSupply()(uint256)
  is: '0'
  says: no DLF tokens exist at the block
  for:
  - what
- id: proxy-code
  code: '0x861e702e9d0fa68eae8f8735080b6ad1f5878f54'
  is: contract
  bytes: 225
  says: the proxy is a 225-byte delegating stub
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xf21920a6949a37afb43629bbcae658243f6e0c45'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - upgradeable
- id: no-upgrade-call
  selector: '0xf21920a6949a37afb43629bbcae658243f6e0c45'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - upgradeable
- id: admin-slot
  storage: '0x861e702e9d0fa68eae8f8735080b6ad1f5878f54'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-861e702e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DLF token (proxy over OZ ERC20PermitUpgradeable): permit accepts only the holder''s ECDSA signature,
    direct approve stays open; INFORMATIONAL PQ-19; not upgradeable on four checks. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20PermitUpgradeable permit recovers with ECDSA and requires the owner; approve needs no signature; 225-byte proxy, empty admin slot, no upgrade selectors back upgradeable no"
  claims: "e6506fff53dd9e2c73d5d2d47ac1cc2b8b3dd96a846c696d38dabc7157e146fb"
related: []
---

## What happens

The DLF token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Its supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xf21920a6949a37afb43629bbcae658243f6e0c45#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of 225 bytes that only delegates to DLF at 0xf219...0c45. DLF inherits OpenZeppelin ERC20PermitUpgradeable: permit (lines 56-75) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 71), requires signer == owner (line 72) and sets the allowance. No ERC-1271 path exists. ERC20Upgradeable.approve (lines 141-145) sets the same allowance for msg.sender without a signature. Transfers are limited by DLF's whitelist (transferState 1, whitelist enabled at the block); this is unchanged by EIP-8151. totalSupply is 0 at block 26,438,999, so no holder has a balance at the block, but the minter role can mint again. The implementation has no upgradeTo or upgradeToAndCall, and the proxy has no admin functions, so the code cannot be replaced.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 66-74 of ERC20PermitUpgradeable).
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover, and no replay of this code is listed.
- Ruled out: a closed path: the supply is zero at the block, but MINTER_ROLE can mint (DLF.sol line 179), so permit can matter again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
