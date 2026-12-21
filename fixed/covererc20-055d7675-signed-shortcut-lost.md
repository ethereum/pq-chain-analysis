---
id: covererc20-055d7675-signed-shortcut-lost
format: 2
title: Cover token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  name: CoverERC20
  code: verified
  code_url: https://etherscan.io/address/0x7e8b62b2ab8db3f3d085ba3437216fd10b6b4eb5#code
  proxy_of: '0x7e8b62b2ab8db3f3d085ba3437216fd10b6b4eb5'
  copies: 36
  family: e17a6648a9c439cdee0209e6813c4e4a
  upgradeable: 'no'
  admin: '0xd79a002d506c8f52af4bdfae5f513e4b8bee6c92'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not sign permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  file: contracts/ERC20/ERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  file: contracts/ERC20/ERC20Permit.sol
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  file: contracts/ERC20/ECDSA.sol
  line: 67
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, the only check of the signature
  for:
  - what
- id: approve
  source: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  file: contracts/ERC20/ERC20.sol
  lines:
  - 68
  - 71
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  fn: owner()(address)
  args: []
  is: '0xd79a002d506c8f52af4bdfae5f513e4b8bee6c92'
  says: 'the clone is initialized: its owner is set'
  for:
  - what
- id: supply
  call: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  fn: totalSupply()(uint256)
  args: []
  is: '20000000000000000000'
  says: the raw supply is 20 x 10^18, which is 20 tokens
  for:
  - what
- id: decimals
  call: '0x055d767569f49a92daef3422f9c8b5daf540fd93'
  fn: decimals()(uint8)
  args: []
  is: '18'
  says: the token has 18 decimals
  for:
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
- who: r-055d7675, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoverERC20 clone (EIP-1167 of 0x7e8b62b2): permit accepts only ECDSA, beside a direct approve: PQ-19,
    INFORMATIONAL. Initialized with an owner and 20 tokens in circulation at the block. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover and requires signer == owner (ERC20Permit.sol:56-57), no ERC-1271 or pause; approve sets msg.sender's allowance (ERC20.sol:68-71); owner and supply read"
  claims: "ec36bbb49e1ea3331973e2ea006e7c1ca6554a7b8ddc1285c887277b7a9498d6"
related: []
---

## What happens

This Cover token lets a holder set an allowance by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is initialized and has 20 tokens in circulation.

## Evidence

- [permit](https://etherscan.io/address/0x055d767569f49a92daef3422f9c8b5daf540fd93#code) recovers the signer with ECDSA and requires it to be the holder.
- [approve](https://etherscan.io/address/0x055d767569f49a92daef3422f9c8b5daf540fd93#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of CoverERC20. permit (ERC20Permit) hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer through ECDSA.recover, which calls ecrecover and rejects the zero address, requires the signer to equal the named owner, then increments the nonce and sets the allowance. There is no ERC-1271 branch. approve, increaseAllowance and decreaseAllowance set the caller's own allowance without a signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it, while its direct calls keep working. The owner (the Cover contract) can only mint and burn; it does not touch allowances.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit lines 39-61).
- Ruled out: an unused implementation: this clone is initialized (owner set) and has a supply of 20 tokens at the block.
- Ruled out: a gas budget fixed in code: ecrecover is called through Solidity with all remaining gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
