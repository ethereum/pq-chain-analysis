---
id: laredo-satellite-dc071e4f-signed-shortcut-lost
format: 2
title: cosigo_laredo permit would stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder would lose only the signed approval, and only by moving its account to real code; approve
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  name: laredo_Satellite
  project: cosigo
  code: verified
  code_url: https://etherscan.io/address/0xdc071e4f26a0e5006d35337e301f9b96cc3cec48#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the token ever has holders, tell them that permit stops once their account takes real code; a direct
  approve call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: '@openzeppelin/contracts@4.9.6/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: '@openzeppelin/contracts@4.9.6/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: '@openzeppelin/contracts@4.9.6/utils/cryptography/ECDSA.sol'
  lines:
  - 140
  - 141
  has: if (signer == address(0)) {
  says: a zero result of the precompile is reported as an invalid signature
  for:
  - what
- id: throw
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: '@openzeppelin/contracts@4.9.6/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 154
  has: _throwError(error);
  says: recover reverts on an invalid signature
  for:
  - what
- id: approve
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: '@openzeppelin/contracts@4.9.6/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: '@openzeppelin/contracts@4.9.6/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: 'the caller is msg.sender: a direct call acts for its sender'
  for:
  - action
  - what
- id: permit-fn
  selector: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - notes
- id: no-1271
  bytecode: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply
  for:
  - evidence-2
  - what
- id: paused
  call: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  fn: paused()(bool)
  is: 'true'
  says: the token is paused
  for:
  - evidence-2
  - what
- id: deposits
  call: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  fn: depositsLength()(uint256)
  is: '0'
  says: no silver deposit is registered
  for:
  - evidence-2
  - what
- id: redemptions
  call: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  fn: redemptionIdsLength()(uint256)
  is: '0'
  says: no redemption was requested
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  is: '0'
  says: the address holds no ether
  for:
  - evidence-2
  - what
- id: guardian-approval
  call: '0x23d62338959d1f2ad9fa8a49c6d12f572a0f0b20'
  fn: isSatelliteApproved(address)(bool)
  args:
  - '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  is: 'true'
  says: the guardian contract has this satellite approved
  for:
  - notes
- id: gates
  source: '0xdc071e4f26a0e5006d35337e301f9b96cc3cec48'
  file: laredo_Satellite.sol
  lines:
  - 500
  - 506
  has: whenNotPaused notBlacklisted(from) notBlacklisted(to) guardianChecks(from, to, amount)
  says: the pause, blacklist and guardian gates sit on the transfer override
  for:
  - notes
- id: team
  ref: https://github.com/cosigo/laredo.cosigo.io/blob/c950611b12b11c1768f3181edb3bf6bf9b28aa81/public/index.html
  says: 'the project''s own site for this satellite, at a pinned commit: the page names this address its contract
    and the guardian'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-dc071e4f-2, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: cosigo_laredo satellite token: permit is OpenZeppelin''s ECDSA-only path with no ERC-1271 branch,
    so a holder whose account takes real code loses permit and keeps the direct approve; nothing locks, INFORMATIONAL
    PQ-19 migration notice. Dormant at the block: paused, no supply, no deposits, no redemptions, no ETH, no calls
    in 90 days; project cosigo backed by the team''s pinned site page. Card verified (verifier accepted every claim)
    after two agreeing refuters.'
- who: "reader-139"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. The source reads show permit is OpenZeppelin's ECDSA-only path (recover at ERC20Permit.sol line 64, owner match at line 65) with no ERC-1271 selector in the 23,853-byte runtime, and approve sets the allowance from msg.sender with no signature, which is exactly the surviving direct act a PQ-19 notice requires. The state reads at the block (paused true, supply 0, deposits 0, redemptions 0, ETH 0) back the dormancy sentences, and the block timestamp matches as_of. Severity INFORMATIONAL with impact liveness fits the migration-notice rubric: nothing locks, the loser is the signer itself. The wording is neutral: no access claims, no setup calls, the only non-chain read (Blockscout balance, dated) is marked as such and nothing relies on it. The project claim is backed by the pinned team-page ref, which is an allowed check kind for project."
  claims: "dedba55794ae6030a6bf2b8698008483bcad63640c79883ef59fc69e7fab4501"
related: []
---

## What happens

cosigo_laredo is a paused token with no supply, no registered deposits and no redemptions; it holds no ether. Permit takes only the holder's ECDSA signature: a holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xdc071e4f26a0e5006d35337e301f9b96cc3cec48#code) accepts a signature only when ECDSA recovers the holder; approve sets the caller's allowance without one.
- [The token](https://etherscan.io/address/0xdc071e4f26a0e5006d35337e301f9b96cc3cec48#code) is paused with no supply, no registered deposits and no redemptions, and holds no ether.

## Reviewer notes

### Mechanism

Permit is OpenZeppelin's ERC20Permit.permit, which laredo_Satellite does not override: it checks the deadline, hashes the permit struct with the owner's nonce and the EIP-712 domain, calls ECDSA.recover (ERC20Permit.sol line 64) and requires the recovered address to equal the owner named in the call (line 65) before setting the allowance. ECDSA.tryRecover runs the precompile with all gas (ECDSA.sol line 139); a zero result is an invalid signature (lines 140-141) and recover reverts (lines 151-154). Under EIP-8151 the precompile returns no address for an owner whose account holds real code, so its permit reverts; an EIP-7702 delegation still recovers. There is no ERC-1271 branch. approve (ERC20.sol lines 136-140) sets the allowance of _msgSender(), which Context returns as msg.sender (line 18), with no signature. The pause, blacklist and guardian gates in laredo_Satellite sit on its transfer override and on redemption (laredo_Satellite.sol lines 410-418 and 500-506); permit and approve carry none. State at the block: the token is paused, totalSupply is 0, no deposit is registered and no redemption was requested; the address holds 0 ETH, and Blockscout listed no token balance for it on 2026-12-18 (not a chain read); the guardian contract returns this satellite as registered by slug and approved; the study's row records no transaction calling it in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed path: no function in the verified source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a rated issue beside the notice: the recovery is given all gas, not a fixed amount, and a permit is spent when it is submitted, so no other party holds a signature this contract checks later; the study's row records no transaction calling the address in the 90 days to the block.
- Ruled out: a closed path: the token's pause, blacklist and guardian gates sit on the transfer override and on redemption, not on permit or approve, and the token could still be set up later.
- Ruled out: an unused or retired copy: this address is the only one running this code, and the project's own page for the Laredo satellite names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
