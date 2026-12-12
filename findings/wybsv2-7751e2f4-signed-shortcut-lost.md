---
id: wybsv2-7751e2f4-signed-shortcut-lost
format: 2
title: wUSDL holders moving to real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops for a holder that moves to real code; direct calls still approve,
  move and redeem.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7751e2f4b8ae93ef6b79d86419d42fe3295a4559'
  name: wYBSV2
  project: paxos
  code: verified
  code_url: https://etherscan.io/address/0x3805d01aae11c21c9b44fe027960b3474ec21d59#code
  proxy_of: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  copies: 1
  upgradeable: 'yes'
  admin: '0x60be07b68214d49af3ec8fa89c7fc0970de0a94e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; direct approve and
  transfer keep working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 5175
  has: if (EIP712.recover(DOMAIN_SEPARATOR(), v, r, s, data) != owner)
  says: permit accepts only a signature that recovers the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-ecdsa
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 5454
  has: if (EIP712.recover(DOMAIN_SEPARATOR(), v, r, s, data) != from)
  says: a signed transfer runs only when the signature recovers the payer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth-transfer
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 5460
  has: _transfer(from, to, value);
  says: after the check, the signed transfer moves the payer's shares
  for:
  - evidence-2
- id: ecrecover
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  lines:
  - 5004
  - 5005
  has: address signer = ecrecover(digest, v, r, s);
  says: recovery is plain ecrecover and a zero result reverts
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 5686
  has: function approve(address spender, uint256 amount)
  says: a holder can approve directly, without a signature
  for:
  - action
  - justification
  - what
- id: direct-transfer
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 4187
  has: function transfer(address to, uint256 amount) public virtual override returns (bool)
  says: a holder can transfer directly, without a signature
  for:
  - action
  - justification
  - what
- id: redeem
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 4879
  has: function redeem(uint256 shares, address receiver, address owner)
  says: a holder can redeem shares directly, without a signature
  for:
  - justification
  - what
- id: redeem-pays
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 6048
  has: SafeERC20Upgradeable.safeTransfer(_newAsset, receiver, assets);
  says: redeeming burns a holder's shares and pays out the backing asset the contract holds
  for:
  - whose
- id: not-paused
  call: '0x7751e2f4b8ae93ef6b79d86419d42fe3295a4559'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x7751e2f4b8ae93ef6b79d86419d42fe3295a4559'
  fn: totalSupply()(uint256)
  is: '84820459971468850350511'
  says: holders hold shares at the block
  for:
  - evidence-3
  - whose
- id: team
  source: '0x3805d01aae11c21c9b44fe027960b3474ec21d59'
  file: wYBSV2.sol
  line: 5481
  has: '@custom:security-contact smart-contract-security@paxos.com'
  says: the verified source names Paxos as the contract's security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7751e2f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped USDL proxy (Paxos, verified): permit and the EIP-3009 transfers (transferWithAuthorization,
    receiveWithAuthorization, cancelAuthorization) accept only ECDSA, no ERC-1271; direct approve, transfer and
    redeem stay open; live (not paused). Holds about 88,554 USDG for its holders (unpriced, so value 0). PQ-19,
    INFORMATIONAL, confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (wYBSV2.sol:5175) and _transferWithAuthorization (5454) need ecrecover (5004) to equal the holder, no 1271; approve (5686), transfer (4187), redeem (4879) stay direct; paused() false"
  claims: "44a1ea991b64f2ab5f5436b853ada5b86501b718e2f633c44be941a157357abb"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit and the signed transfer recover with plain ecrecover and no ERC-1271, while direct approve, transfer and redeem stay open and the token is not paused"
  claims: "44a1ea991b64f2ab5f5436b853ada5b86501b718e2f633c44be941a157357abb"
related: []
---

## What happens

Wrapped USDL lets holders approve or move shares with an ECDSA signature (permit, signed transfers) or by a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working, and nothing is locked. Transfers are not paused.

## Evidence

- [permit](https://etherscan.io/address/0x3805d01aae11c21c9b44fe027960b3474ec21d59#code) accepts only an ECDSA signature that recovers the owner; the code has no ERC-1271 check.
- [transferWithAuthorization](https://etherscan.io/address/0x3805d01aae11c21c9b44fe027960b3474ec21d59#code) moves shares only when the ECDSA signature recovers the payer.
- The [proxy](https://etherscan.io/address/0x7751e2f4b8ae93ef6b79d86419d42fe3295a4559#readProxyContract) is not paused, and its shares are in circulation.

## Reviewer notes

### Mechanism

permit (EIP2612, lines 5154-5179) and transferWithAuthorization, transferWithAuthorizationBatch, receiveWithAuthorization (EIP3009, via _transferWithAuthorization, lines 5425-5461) and cancelAuthorization (line 5405) hash an EIP-712 message and call EIP712.recover, which calls ECRecover.recover (lines 5003-5005): ecrecover, revert on address(0). The recovered address must equal owner, from or authorizer. Under EIP-8151 ecrecover returns nothing for an account with real code, so these revert with InvalidSignature for that holder. approve (line 5686), transfer (line 4187), transferFrom and redeem/withdraw (lines 4869-4879, paying the new asset at line 6048) take no signature. Guards on the signed path at block 26,438,999: whenNotPaused (paused() false; PAUSE_ROLE can pause and unpause), deadline and validity window (arguments), per-account blocklist, nonces. The path is live. Deposits and mints revert since the V2 migration, but transfers and redemptions run.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation bytecode does not contain the selector 0x1626ba7e, and the signed functions compare only the recovered address.
- Ruled out: a closed path: paused() is false at the block; deposits are disabled in V2 but permit, signed transfers and redeem stay open.
- Ruled out: an unused address: this is the EIP-1967 proxy that holders use, with a total supply of 84,820.46 shares (18-decimal internal units) at the block; the implementation itself is not in use.
- Ruled out: a rated issue: nothing here fails under EIP-8151 unless a holder moves to real code; ecrecover is a plain Solidity call with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
