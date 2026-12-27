---
id: usdxtoken-040f79f3-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit on USDX Stablecoin
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop, for holders who move to real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  name: USDXToken
  code: verified
  code_url: https://etherscan.io/address/0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly, not sign permits, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  fn: name()(string)
  is: USDX Stablecoin
  says: the token's name at the block
  for:
  - what
- id: recover
  source: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  file: src/USDXToken.sol
  lines:
  - 115
  - 116
  has: if (recovered == address(0) || recovered != owner) revert InvalidSignature();
  says: permit recovers the signer with ecrecover and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  file: src/USDXToken.sol
  lines:
  - 79
  - 89
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: registry
  source: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  file: src/USDXToken.sol
  lines:
  - 206
  - 210
  has: if (!complianceRegistry.canApprove(owner, spender)) {
  says: both approval paths ask the compliance registry
  for:
  - what
- id: supply
  call: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mint
  source: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  file: src/USDXToken.sol
  lines:
  - 121
  - 124
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) whenNotPaused {
  says: a MINTER_ROLE holder can mint
  for:
  - what
- id: paused
  call: '0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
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
- who: r-040f79f3, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open behind the same registry check; no supply at the block: PQ-19, INFORMATIONAL."
  claims: "7699ddf880f97b741bfb818f0bfb2c51deb5aadda124df92dddbe94d7b1aefbe"
related: []
---

## What happens

This token lets holders approve a spender by ECDSA signature (permit) or by direct call; a compliance registry gates both. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. It has no supply at this block and is not paused; a minter can mint.

## Evidence

- [permit](https://etherscan.io/address/0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5#code) recovers the signer with ecrecover and requires it to be the owner.
- [approve](https://etherscan.io/address/0x040f79f35f7a3f49b809612d2fb3b7fe158cdfc5#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (USDXToken.sol, lines 104-119) checks the deadline, asks the compliance registry canApprove(owner, spender) (line 111), builds the EIP-712 digest, recovers the signer with the ecrecover precompile (line 115) and reverts unless it is the owner (line 116), then sets the allowance. Under EIP-8151 the recovery returns nothing for an account with real code, so permit fails for such a holder; an EIP-7702 delegation still recovers. approve (lines 79-89) sets the allowance of msg.sender after the same registry check (line 86), with no signature, so the holder keeps the act. Under the amended text a holder's wallet can vouch for its own signature in the transaction that uses it. At the block totalSupply is 0 and the contract is not paused; mint (lines 121-124) lets a MINTER_ROLE holder mint to a registry-approved recipient. The roles are a private mapping; who holds them is known only from logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none, and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: permit calls the compiler's ecrecover, which forwards all gas.
- Ruled out: a rechecked signature: a permit approves at once; nobody holds a signature that the contract checks later.
- Ruled out: a locked balance: the token has no supply at the block; the signed path guards no exit.
- Ruled out: a proxy or copies: the dossier lists no copies, no proxy slot is set, and no proxy or clone ever named this address up to block 26,720,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
