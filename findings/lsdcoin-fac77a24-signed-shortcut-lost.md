---
id: lsdcoin-fac77a24-signed-shortcut-lost
format: 2
title: LSD Coin permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account has real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfac77a24e52b463ba9857d6b758ba41ae20e31ff'
  name: LsdCoin
  code: verified
  code_url: https://etherscan.io/address/0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4#code
  proxy_of: '0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call before moving their accounts to real code; permit stops
  working for them.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfac77a24e52b463ba9857d6b758ba41ae20e31ff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4'
  says: the proxy runs LsdCoin at 0x2fa43a42
  for:
  - what
- id: permit-recover
  source: '0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the ECDSA-recovered signer to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, with all gas forwarded
  for:
  - what
- id: approve
  source: '0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfac77a24e52b463ba9857d6b758ba41ae20e31ff'
  fn: totalSupply()(uint256)
  is: '500000000000000000000000000'
  says: the token has 500,000,000 LSD held by its holders
  for:
  - whose
- id: not-paused
  call: '0xfac77a24e52b463ba9857d6b758ba41ae20e31ff'
  fn: paused()(bool)
  is: 'false'
  says: transfers and approvals are not paused at the block
  for:
  - notes
- id: initialized
  storage: '0xfac77a24e52b463ba9857d6b758ba41ae20e31ff'
  slot: '0x0'
  is: '1'
  says: the proxy was initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-fac77a24, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; LSD Coin proxy permit (LsdCoin 0x2fa43a42) is ECDSA only, approve
    direct; live, not paused, 500,000,000 LSD. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LsdCoin permit ECDSA only, approve direct; live proxy, not paused, 500,000,000 LSD"
  claims: "645bd2f506ea013a7a67b051ab253efeb805bd424b1937ca954cd3a73a2d6f92"
related: []
---

## What happens

LSD Coin, a token behind an upgradeable proxy, lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4#code) requires the ECDSA-recovered signer to equal the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0x2fa43a42883e941e38b62f0760d3a9e5b5abbef4#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to LsdCoin (EIP-1967 slot). permit (draft-ERC20PermitUpgradeable.sol lines 56-75) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover (line 152), requires signer == owner and calls _approve(owner, spender, value). Under EIP-8151 an owner whose account has real code recovers nothing, so permit reverts for it. approve (ERC20Upgradeable.sol lines 141-144) and increaseAllowance set the allowance of msg.sender with no signature, so the same act stays open by a direct call. The proxy is initialized (slot 0 is 1), not paused, and has a supply of 500,000,000 LSD.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 56-75).
- Ruled out: a gas amount fixed in code: ECDSAUpgradeable calls ecrecover through Solidity's built-in, which forwards all gas (line 152).
- Ruled out: the pause: paused() is false at the block, so permit is open.
- Ruled out: an unused address: the proxy is initialized and has a supply of 500,000,000 LSD; the implementation 0x2fa43a42 is not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
