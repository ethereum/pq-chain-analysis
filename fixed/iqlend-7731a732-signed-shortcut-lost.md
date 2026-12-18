---
id: iqlend-7731a732-signed-shortcut-lost
format: 2
title: IQLend users whose accounts take real code lose signed authorizations
status: confirmed
severity: INFORMATIONAL
justification: Signed authorizations stop for accounts with real code; setAuthorization by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  name: IQLend
  code: verified
  code_url: https://etherscan.io/address/0x7731a73252371de56fb37f7f428abd9f0e54c737#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98c41750f292ac7730f50ea8e9f24dd0cfed2957'
value:
  usd: 20
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users who move their accounts to real code to call setAuthorization directly instead of signing authorizations.
evidence_level: source
checks:
- id: ecrecover
  source: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  file: src/IQLend.sol
  line: 490
  has: address signatory = ecrecover(digest, signature.v, signature.r, signature.s);
  says: setAuthorizationWithSig recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  file: src/IQLend.sol
  line: 492
  has: require(signatory != address(0) && authorization.authorizer == signatory, ErrorsLib.INVALID_SIGNATURE);
  says: the recovered address must be the authorizer named in the message
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  file: src/IQLend.sol
  lines:
  - 474
  - 477
  has: isAuthorized[msg.sender][authorized] = newIsAuthorized;
  says: setAuthorization sets the same authorization for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  file: src/IQLend.sol
  lines:
  - 504
  - 506
  has: return msg.sender == onBehalf || isAuthorized[onBehalf][msg.sender];
  says: an authorized address may manage the user's positions, and the user may act itself
  for:
  - what
- id: no1271
  selector: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: credit
  source: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  file: src/IQLend.sol
  line: 200
  has: position[id][onBehalf].supplyShares += shares;
  says: supplied assets are credited to the supplier's position
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  is: '19946455'
  says: the contract holds 19.946455 USDC
  for:
  - whose
- id: owner
  call: '0x7731a73252371de56fb37f7f428abd9f0e54c737'
  fn: owner()(address)
  is: '0x98c41750f292ac7730f50ea8e9f24dd0cfed2957'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x98c41750f292ac7730f50ea8e9f24dd0cfed2957'
  is: 201
  says: the owner has a nonce of 201
  for:
  - notes
- id: owner-code
  code: '0x98c41750f292ac7730f50ea8e9f24dd0cfed2957'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7731a732, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IQLend setAuthorizationWithSig: ecrecover only, setAuthorization stays open; PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setAuthorizationWithSig recovers with bare ecrecover and requires the authorizer (lines 490-492), no ERC-1271; setAuthorization stays open to the caller (474-477). Deadline and nonce are the only guards, so the path is live; PQ-19 INFORMATIONAL fits. whose users is backed by the supplier credit at line 200 and the USDC held."
  claims: "6636c1d31cb8ba8d1b8c2001b704113073c6e2845bafa9e0fb23199890845972"
related: []
---

## What happens

IQLend, a Morpho Blue based lending contract, lets a user authorize another address to manage its positions by an ECDSA signature or by a direct call. A user whose account takes real code loses the signed path only; an EIP-7702 delegation keeps working.

## Evidence

- [setAuthorizationWithSig](https://etherscan.io/address/0x7731a73252371de56fb37f7f428abd9f0e54c737#code) recovers the signer with ecrecover and requires it to be the authorizer; there is no ERC-1271 path.
- [setAuthorization](https://etherscan.io/address/0x7731a73252371de56fb37f7f428abd9f0e54c737#code) sets the same authorization for the caller without a signature.

## Reviewer notes

### Mechanism

setAuthorizationWithSig (src/IQLend.sol, lines 483-501) checks the deadline and the authorizer's nonce, builds an EIP-712 digest, recovers the signer with the raw ecrecover precompile (line 490, no signature library) and requires it to be non-zero and equal to authorization.authorizer (line 492); it then sets isAuthorized[authorizer][authorized]. No ERC-1271 call exists, so under EIP-8151 an authorizer whose account has real code cannot use it. setAuthorization (lines 474-480) sets isAuthorized[msg.sender][authorized] directly, and _isSenderAuthorized (lines 504-506) also lets the user act on its own positions (withdraw, borrow, withdrawCollateral) as msg.sender. Guards on the signed path: only the signer-chosen deadline and the per-authorizer nonce; there is no pause, so the path is live at the block. The contract has no proxy and the tool reads it as not upgradeable; the owner (an EOA with an EIP-7702 delegation, a nonce of 201) can set IRMs, LLTVs, fees and caps, not the authorization logic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the code holds no isValidSignature(bytes32,bytes) selector and the function has none (lines 483-501); no library such as OpenZeppelin or Solady is used, so the code-first exception does not apply.
- Ruled out: A rated issue: the recovery forwards all gas through the precompile call by Solidity's ecrecover, not a fixed amount, and the signature is checked in the same call that uses it, so it is not a voucher re-checked later; PQ-19 step 3 applies because the same act is open by a direct call.
- Ruled out: Path closed: the signed path has only a deadline and a nonce chosen by the signer, no pause or owner switch, so it is live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
