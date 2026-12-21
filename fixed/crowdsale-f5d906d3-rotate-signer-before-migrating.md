---
id: crowdsale-f5d906d3-rotate-signer-before-migrating
format: 2
title: Adora token sale stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the admin can grant the signer role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  name: Crowdsale
  code: verified
  code_url: https://etherscan.io/address/0xf5d906d3c5bace6d799b518942c38dab8f288aad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  file: contracts/Crowdsale.sol
  lines:
  - 88
  - 106
  has: ECDSA.recover(
  says: buyTokens requires the ECDSA-recovered signer of the purchase terms to hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is plain ecrecover, with no ERC-1271 fallback
  for:
  - what
- id: rotate
  source: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 130
  - 146
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant and revoke a role
  for:
  - action
  - evidence-2
  - justification
- id: role-admin
  call: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of SIGNER_ROLE is DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-holds
  call: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4946764e97abec7091d2b6f3d3f1e0a3381a6a10'
  is: 'true'
  says: the deployment's admin still holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: signer-holds
  call: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x64bccca1c70ead892f6b0b7cc532ec36316c43f9'
  is: 'true'
  says: the deployment's signer still holds SIGNER_ROLE
  for:
  - action
- id: ara
  call: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  fn: ARA()(address)
  is: '0x9ac5c63ddcb93612e316ab31dfc8192bc8961988'
  says: the token sold is ARA (Adora)
  for:
  - what
- id: wl-usdc
  call: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  fn: whiteListed(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 'true'
  says: USDC is an accepted payment token
  for:
  - what
- id: ara-balance
  call: '0x9ac5c63ddcb93612e316ab31dfc8192bc8961988'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  is: '10000000000000000000000'
  says: the sale holds 10,000 ARA (18 decimals)
  for:
  - what
  - whose
- id: distributed
  call: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  fn: distributed()(uint256)
  is: '0'
  says: no ARA has been distributed
  for:
  - what
- id: distributed-line
  source: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  file: contracts/Crowdsale.sol
  line: 134
  has: distributed += getAmount;
  says: every sale adds its positive getAmount to distributed
  for:
  - what
- id: sweep
  source: '0xf5d906d3c5bace6d799b518942c38dab8f288aad'
  file: contracts/Crowdsale.sol
  lines:
  - 59
  - 75
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: getTokens lets the admin take out the ETH or any token the sale holds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f5d906d3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Adora (ARA) Crowdsale accepts a purchase only when the ECDSA-recovered signer holds the signer
    role; no ERC-1271 path. The admin grants and revokes that role, so it breaks only if the signer migrates unprepared:
    a migration notice, PQ-17 INFORMATIONAL (was LOW). Signer and admin come from the deployment logs; neither has
    code or has sent a transaction (presumed live). Nothing was ever sold; it holds 10,000 ARA (unpriced), which
    the admin can sweep. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokens requires ECDSA.recover signer to hold SIGNER_ROLE (Crowdsale.sol:88-106); admin holds DEFAULT_ADMIN_ROLE, the SIGNER_ROLE admin, so can rotate"
  claims: "08f5a28363e147d3b5235471095db7310d0478a703bb5a9f0270d018023fd467"
related: []
---

## What happens

This contract sells its ARA token for ETH or whitelisted tokens when a holder of the signer role signs the purchase with ECDSA. If that key's account moves to real code, its signatures stop counting and sales stop; an EIP-7702 delegation keeps working. It holds 10,000 ARA and has sold none so far.

## Evidence

- [buyTokens](https://etherscan.io/address/0xf5d906d3c5bace6d799b518942c38dab8f288aad#code) requires the address recovered from the signature to hold the signer role.
- [grantRole and revokeRole](https://etherscan.io/address/0xf5d906d3c5bace6d799b518942c38dab8f288aad#code) let the admin replace the signer key.

## Reviewer notes

### Mechanism

buyTokens (Crowdsale.sol, lines 77-148) hashes token, payAmount, getAmount and expirationTime, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 173) and requires hasRole(SIGNER_ROLE, recovered). It then pays ARA to the buyer (and 3% to a referrer). The SIGNER_ROLE admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), so the admin can grantRole and revokeRole the signer (AccessControl.sol lines 130-146). The deployment transaction 0xf7f6a07ece2aa8e8f5104430fded314a4b14c9ba3f5e737c9ee61067e0e68780 (block 14,126,706) granted DEFAULT_ADMIN_ROLE to 0x4946764e97abec7091d2b6f3d3f1e0a3381a6a10 and SIGNER_ROLE to 0x64bccca1c70ead892f6b0b7cc532ec36316c43f9; both still hold them at the block, both are EOAs without code and have never sent a transaction (nonce 0), so they are presumed live. distributed is 0: no purchase ever succeeded. The admin can sweep ETH or any token with getTokens without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: OpenZeppelin ECDSA.recover only calls ecrecover (ECDSA.sol line 173), and buyTokens has no other check.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all gas.
- Ruled out: a closed path: there is no pause or sale window in the code; expiry is per signed purchase, and the contract holds 10,000 ARA to sell.
- Ruled out: a proxy or upgrade: no proxy slots and no delegatecall; the code cannot change.
- Ruled out: other holders of the signer role: AccessControl here is not enumerable; only the deployment's grants were read, so other grants after deployment are not excluded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
