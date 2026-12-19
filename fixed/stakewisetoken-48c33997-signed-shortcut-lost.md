---
id: stakewisetoken-48c33997-signed-shortcut-lost
format: 2
title: SWISE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48c3399719b582dd63eb5aadf12a40b4c3f52fa2'
  name: StakeWiseToken
  code: verified
  code_url: https://etherscan.io/address/0xa28c2d79f0c5b78cec699dab0303008179815396#code
  proxy_of: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3eb0175dcd67d3ab139aa03165e24aa2188a4c22'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x48c3399719b582dd63eb5aadf12a40b4c3f52fa2'
  fn: symbol()(string)
  is: SWISE
  says: the token at this address is SWISE
  for:
  - what
- id: supply
  call: '0x48c3399719b582dd63eb5aadf12a40b4c3f52fa2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has 1,000,000,000 SWISE in supply at this address
  for:
  - what
- id: paused
  call: '0x48c3399719b582dd63eb5aadf12a40b4c3f52fa2'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: permit-fn
  selector: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-def
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 50
  has: function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) public virtual override {
  says: permit is defined here, with no whenNotPaused modifier
  for:
  - evidence-1
  - what
- id: permit-guard
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 52
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time guard on permit is the deadline the signer picks
  for:
  - what
- id: recover
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 67
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/ERC20PermitUpgradeable.sol
  line: 68
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-def
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/ERC20Upgradeable.sol
  line: 124
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct function with no pause modifier
  for:
  - evidence-2
- id: approve-body
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/ERC20Upgradeable.sol
  line: 125
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-scope
  source: '0xa28c2d79f0c5b78cec699dab0303008179815396'
  file: contracts/tokens/StakeWiseToken.sol
  line: 51
  has: function _transfer(address sender, address recipient, uint256 amount) internal override whenNotPaused {
  says: the pause guards transfers only
  for:
  - what
- id: proxyadmin-owner
  call: '0x3eb0175dcd67d3ab139aa03165e24aa2188a4c22'
  fn: owner()(address)
  is: '0x144a98cb1CdBb23610501fE6108858D9B7D24934'
  says: the proxy admin contract is owned by the Safe 0x144a98cb
  for:
  - notes
- id: role-admin
  call: '0x48c3399719b582dd63eb5aadf12a40b4c3f52fa2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x144a98cb1CdBb23610501fE6108858D9B7D24934'
  says: the Safe 0x144a98cb holds the token's admin role
  for:
  - notes
- id: safe-threshold
  call: '0x144a98cb1cdbb23610501fe6108858d9b7d24934'
  fn: getThreshold()(uint256)
  is: '4'
  says: the admin Safe needs four signatures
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
- who: r-48c33997, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: SWISE proxy''s permit requires the recovered ECDSA signer to be the holder,
    no ERC-1271 path; approve stays open. Live at the block: deadline and nonce only, pause off and covers transfers
    only. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA only, no 1271; approve direct; step 6: live, paused() false and pause covers transfers only"
  claims: "0a3f70ba46ab0da44776e02499a354ef739533eea73e4fbb98ba5e6e6a7c9a3e"
related: []
---

## What happens

The SWISE token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call; permit is open at this block, with no pause on it. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa28c2d79f0c5b78cec699dab0303008179815396#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa28c2d79f0c5b78cec699dab0303008179815396#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to the StakeWiseToken implementation. permit (ERC20PermitUpgradeable.sol, line 50) checks only the caller-given deadline (line 52) and the holder's own nonce, recovers the signer with ECDSA (line 67), requires it to equal the holder (line 68), increments the nonce and calls _approve (line 71). _approve (ERC20Upgradeable.sol, lines 217-221) checks only non-zero addresses. approve (line 124) calls _approve for msg.sender. The pause (whenNotPaused) guards only _transfer (StakeWiseToken.sol, line 51), never permit or approve; paused() is false at the block anyway. No flag, window, cap or other contract's check is on the permit path, so nothing a setter controls can close or reopen it; only an implementation upgrade changes it. The proxy's EIP-1967 admin is a ProxyAdmin contract whose owner() is the Safe 0x144a98cb (version 1.3.0, threshold 4), which is also the only DEFAULT_ADMIN_ROLE and PAUSER_ROLE member. Under EIP-8151 the recovery returns no address for a holder with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation code, and permit has no such branch (lines 50-71).
- Ruled out: a dormant or closed signed path: paused() is false at the block, and the pause guards only transfers (StakeWiseToken.sol line 51), not permit; permit has no other flag, window or cap.
- Ruled out: an override of approve or permit in StakeWiseToken: the contract (StakeWiseToken.sol lines 12-59) defines only initialize, totalSupply, balanceOf and _transfer, so ERC20PermitUpgradeable.permit and ERC20Upgradeable.approve are the most derived.
- Ruled out: an unused address: totalSupply() through the proxy is 1,000,000,000 SWISE (1e27 base units).
- Ruled out: a team name for project: the source names only the token (StakeWise, SWISE), no @author or copyright line of the team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
