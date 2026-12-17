---
id: yieldvault-06122881-signed-shortcut-lost
format: 2
title: YieldVault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x061228819741d96b1407cb8253cb6c6c58df90ab'
  name: YieldVault
  code: verified
  code_url: https://etherscan.io/address/0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54#code
  proxy_of: '0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54'
  copies: 4
  family: eab29300b77ed1fed92ed72af230f287
  upgradeable: 'yes'
  admin: '0xdf826ff6518e609e4cee86299d40611c148099d5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to call approve directly before their accounts take real code; permit then stops working
  for them.
evidence_level: source
checks:
- id: permit-recover
  source: '0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the share owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: asset
  call: '0x061228819741d96b1407cb8253cb6c6c58df90ab'
  fn: asset()(address)
  args: []
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
- id: supply
  call: '0x061228819741d96b1407cb8253cb6c6c58df90ab'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no vault shares exist at the block
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x061228819741d96b1407cb8253cb6c6c58df90ab'
  is: 0
  says: the vault holds no USDC at the block
  for:
  - notes
- id: not-paused
  call: '0x061228819741d96b1407cb8253cb6c6c58df90ab'
  fn: paused()(bool)
  args: []
  is: false
  says: the vault is not paused
  for:
  - notes
- id: not-shutdown
  call: '0x061228819741d96b1407cb8253cb6c6c58df90ab'
  fn: isShutdown()(bool)
  args: []
  is: false
  says: the vault is not shut down
  for:
  - notes
- id: ecrecover-all-gas
  source: '0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no fixed gas amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-06122881, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: YieldVault (ERC-1967 proxy of 0xfa391eb3): the share permit accepts only ECDSA, beside a direct approve:
    PQ-19, INFORMATIONAL. Set up with a USDC asset, not paused, but no shares and 0 USDC at the block; the owner
    can upgrade it. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA.recover only, signer==owner, no ERC-1271 (ERC20PermitUpgradeable.sol:64-69); approve stays direct (ERC20Upgradeable.sol:143-145); YieldVault overrides neither"
  claims: "c8c3d7c83602ea5487737632a5368e59f8bca36c7a15c5d2d634f604c9d687c4"
related: []
---

## What happens

YieldVault is a USDC vault whose shares accept an ECDSA permit from their holder. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x061228819741d96b1407cb8253cb6c6c58df90ab#code) recovers the signer with ECDSA and approves only when it is the share owner.
- [approve](https://etherscan.io/address/0x061228819741d96b1407cb8253cb6c6c58df90ab#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable, lines 47-70) checks the deadline, hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover with all gas forwarded, ECDSA.sol line 148) and requires it to equal owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (ERC20Upgradeable lines 143-146) calls the same _approve for msg.sender. Under EIP-8151 a share holder whose account has real code recovers nothing, so its permit reverts; it keeps approve. At the block the proxy is initialized (asset USDC, owner a live EIP-7702-delegated account), not paused and not shut down, but totalSupply is 0 and it holds 0 USDC, so no holder is affected today. The owner can upgrade the implementation (UUPS, _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 64-69).
- Ruled out: a fixed gas budget: ECDSA.recover uses Solidity's ecrecover, which forwards all gas (ECDSA.sol line 148); nothing fails with nobody migrating.
- Ruled out: an unused implementation: this address is the initialized ERC-1967 proxy (owner and asset set at the block); the implementation 0xfa391eb336aa3094e701e7bdb1ed0cd96ae0fc54 is a separate address.
- Ruled out: a signature checked later: permit uses the signature in the same call, so no party relies on it afterwards.
- Ruled out: a closed path: paused() and isShutdown() are false at the block; the vault simply has no shares yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
