---
id: shredvault-0d23d937-signed-shortcut-lost
format: 2
title: shUSD holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d23d9376fd636b7ae6b85c089414e97caf1af2e'
  name: ShredVault
  code: verified
  code_url: https://etherscan.io/address/0xc54247bdef8c8e5ec5764715e6e2418f387cb40a#code
  proxy_of: '0xc54247bdef8c8e5ec5764715e6e2418f387cb40a'
  copies: 3
  family: 7ee2f9980d6b668368f7d4529a332b75
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell shUSD holders that permit stops working once their account takes real code, and to use approve instead.
evidence_level: source
checks:
- id: permit
  source: '0xc54247bdef8c8e5ec5764715e6e2418f387cb40a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc54247bdef8c8e5ec5764715e6e2418f387cb40a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xc54247bdef8c8e5ec5764715e6e2418f387cb40a'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xc54247bdef8c8e5ec5764715e6e2418f387cb40a'
  file: src/core/ShredVault.sol
  lines:
  - 275
  - 276
  has: _mint(receiver, shares);
  says: a deposit takes the depositor's USDC and mints shUSD to the receiver
  for:
  - what
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d23d9376fd636b7ae6b85c089414e97caf1af2e'
  is: '1000000'
  says: the vault holds 1 USDC of deposits at the block
  for:
  - whose
- id: supply
  call: '0x0d23d9376fd636b7ae6b85c089414e97caf1af2e'
  fn: totalSupply()(uint256)
  is: '999978931234157993'
  says: about 1 shUSD is outstanding at the block
  for:
  - what
- id: symbol
  call: '0x0d23d9376fd636b7ae6b85c089414e97caf1af2e'
  fn: symbol()(string)
  is: shUSD
  says: the proxy is initialized as the shUSD token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d23d937, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Shred USD (shUSD) is an EIP-1967 proxy vault token over USDC whose OpenZeppelin permit accepts only
    an ECDSA signature recovering to the holder, with no ERC-1271 path; approve sets the same allowance directly.
    Kept as an INFORMATIONAL PQ-19 migration notice: a holder loses only the signed shortcut after moving its account
    to real code. Fix: holders use approve. The refuter agreed on every part; no correction. The row stands for
    3 addresses running this code.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit is ECDSA-only with no ERC-1271 branch (ERC20PermitUpgradeable.sol:64-69, ecrecover ECDSA.sol:190) and approve sets the same allowance directly (ERC20Upgradeable.sol:143-147); all node checks ok"
  claims: "6c871398a9759918fc30261c4e438f32c4c91344c791651a10c8eb0a129cff5e"
related: []
---

## What happens

Shred USD (shUSD) is a vault token minted for USDC deposits. Its permit sets an allowance when the holder's ECDSA signature recovers the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Calling approve directly still works.

## Evidence

- [permit](https://etherscan.io/address/0xc54247bdef8c8e5ec5764715e6e2418f387cb40a#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to ShredVault 1.5.1, initialized as Shred USD (shUSD) with USDC as the asset; it holds 1 USDC and about 1 shUSD is outstanding, and it is not paused at the block. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 190) and reverts unless it equals owner, then calls _approve. There is no ERC-1271 branch. approve (ERC20Upgradeable, lines 143-147) sets the same allowance for msg.sender without a signature. ShredVault's _approve override only adds the blocklist check, which applies to both paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable lines 47-70).
- Ruled out: a lock: approve gives the same allowance by a direct call, and transfer and requestWithdrawal take no signature.
- Ruled out: depositWithPermit: it calls USDC's permit, not this contract's recovery, inside try/catch, then checks the USDC allowance; deposit() is the direct path. Whether USDC's permit is affected belongs to USDC's own card.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all gas.
- Ruled out: an unused address: name, supply, the USDC slot and the USDC balance are read at the block; the address is initialized and holds deposits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
