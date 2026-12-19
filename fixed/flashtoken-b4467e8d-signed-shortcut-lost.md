---
id: flashtoken-b4467e8d-signed-shortcut-lost
format: 2
title: FLASH holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: the signed paths are live, and approve and transfer still work by
  a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  name: FlashToken
  code: verified
  code_url: https://etherscan.io/address/0xb4467e8d621105312a914f1d42f10770c0ffe3c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: Tell holders to call approve or transfer directly once their accounts take real code; their signed permits
  stop working.
evidence_level: source
checks:
- id: name
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  line: 47
  has: contract FlashToken is IERC20 {
  says: the verified contract is named FlashToken
  for:
  - name
- id: recover
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  lines:
  - 106
  - 108
  has: require(recoveredAddress != address(0) && recoveredAddress == signer
  says: a signature counts only if ecrecover returns the named holder; there is no other scheme
  for:
  - action
  - evidence-1
  - what
- id: permit
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  lines:
  - 202
  - 206
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit sets an allowance only on the owner's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  line: 200
  has: 'require(deadline >= block.timestamp, "FlashToken:: AUTH_EXPIRED");'
  says: permit's only guard besides the signature is the signer's own deadline
  for:
  - justification
- id: twa
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  lines:
  - 224
  - 230
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves tokens only on the holder's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  lines:
  - 167
  - 169
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  lines:
  - 172
  - 174
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's tokens directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balances
  source: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  file: FlashToken.sol
  line: 141
  has: balanceOf[from] = balanceOf[from].sub(value);
  says: the tokens at stake are each holder's own balance
  for:
  - whose
- id: supply
  call: '0xb4467e8d621105312a914f1d42f10770c0ffe3c8'
  fn: totalSupply()(uint256)
  is: '28490545817761185229910124'
  says: the token has 28.49M FLASH in circulation at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4467e8d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlashToken: permit and transferWithAuthorization ECDSA only, approve and transfer direct; no
    admin or pause, live. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified FlashToken: permit and transferWithAuthorization accept only the holder's ECDSA signature, no 1271; approve and transfer direct; no admin or pause, live. PQ-19 INFORMATIONAL."
  claims: "d8926991affe8fbe379345222d6ee2032dd5564cb9aaf5b0ff4b5011e25eff02"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithAuthorization both recover by ecrecover to the named holder (recover, permit, twa) beside direct approve and transfer (approve, transfer); the paths are live (supply)"
  claims: "d8926991affe8fbe379345222d6ee2032dd5564cb9aaf5b0ff4b5011e25eff02"
related: []
---

## What happens

Flash Token lets a holder approve a spender or send tokens with an ECDSA signature (permit, transferWithAuthorization), or by calling approve or transfer directly. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xb4467e8d621105312a914f1d42f10770c0ffe3c8#code) accept a signature only if ecrecover returns the named holder.
- [approve and transfer](https://etherscan.io/address/0xb4467e8d621105312a914f1d42f10770c0ffe3c8#code) act for the caller directly, with no signature.

## Reviewer notes

### Mechanism

permit (lines 191-207) checks only the deadline, builds the EIP-712 Permit hash with the owner's nonce and calls _validateSignedData(owner, ...), then sets the allowance. transferWithAuthorization (lines 209-231) checks validAfter, validBefore and the unused nonce, calls _validateSignedData(from, ...), then moves from's balance. _validateSignedData (lines 98-109) requires ecrecover(digest, v, r, s) to be non-zero and equal to the named holder; there is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so both functions revert for that holder. approve (167-170) and transfer (172-175) act for msg.sender with no signature, and transferFrom spends allowances set either way, so the holder keeps every right. The contract has no owner, pause or upgrade path; the only role is minters, fixed in the constructor. totalSupply at the block is 28,490,545.8 FLASH, held by users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: _validateSignedData (lines 98-109) compares ecrecover's result with the holder only; no isValidSignature call.
- Ruled out: path-closed: permit and transferWithAuthorization have no pause flag or owner guard, only the signer's own deadline and validity window (lines 200, 220-222); the token has 28.49M supply at the block, so the paths are live.
- Ruled out: breaks-by-itself: the recovery is Solidity's ecrecover builtin, which forwards all remaining gas to the precompile; no fixed gas amount.
- Ruled out: unused-implementation: the EIP-1967 implementation slot is empty and the address is the token itself (50 calls in 90 days per the dossier), not an implementation behind a proxy.
- Ruled out: flashMint (lines 233-245) takes no signature and is unaffected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
