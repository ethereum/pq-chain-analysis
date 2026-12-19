---
id: token-0ec1118d-signed-shortcut-lost
format: 2
title: TANSSI permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses permit, and approve stays open to it by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  name: Token
  project: tanssi
  code: verified
  code_url: https://etherscan.io/address/0x0ec1118d52a2e9b622046c5e0ee0263577721d02#code
  copies: 4
  family: af8b44767f5242d9984f8d9fde330550
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell TANSSI holders whose accounts will take real code to call approve directly; permit stops working for
  them.
evidence_level: source
checks:
- id: name
  call: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  fn: name()(string)
  is: Tanssi
  says: the token's name is Tanssi
  for:
  - project
  - what
- id: symbol
  call: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  fn: symbol()(string)
  is: TANSSI
  says: the token's symbol is TANSSI
  for:
  - what
- id: supply
  call: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  fn: totalSupply()(uint256)
  is: '10950000000010'
  says: 10.95 TANSSI (12 decimals) are in supply, held by its holders
  for:
  - whose
- id: team-path
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  line: 396
  has: lib/tanssi-bridge-relayer/snowbridge/contracts/src/Token.sol
  says: the verified source is Tanssi's bridge relayer code
  for:
  - project
- id: permit-lib
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  line: 566
  has: token.permit(DOMAIN_SEPARATOR, issuer, spender, value, deadline, v, r, s);
  says: the token's permit runs TokenLib.permit
  for:
  - what
- id: recover
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  line: 306
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  line: 308
  has: if (recoveredAddress != issuer) revert IERC20Permit.InvalidSignature();
  says: permit reverts unless the recovered address is the issuer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  line: 311
  has: _approve(token, issuer, spender, value);
  says: a valid permit sets the issuer's allowance for the spender
  for:
  - evidence-1
  - what
- id: owner-nonzero
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  line: 350
  has: if (owner == address(0) || spender == address(0)) {
  says: a zero owner reverts, so an empty recovery never matches
  for:
  - notes
- id: approve
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  lines:
  - 508
  - 510
  has: return token.approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  file: Token.sol
  lines:
  - 489
  - 491
  has: return token.transfer(msg.sender, recipient, amount);
  says: holders move their own balances; the tokens are users' funds
  for:
  - whose
- id: approve-call
  call: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a plain address can call approve directly at the block
  for:
  - evidence-2
  - justification
  - what
- id: lib-linked
  bytecode: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  has: f887310a5d1edee69c153eee83287b7b2f2c63d3
  says: the token's code links the TokenLib library at 0xf887310a
  for:
  - notes
- id: no-1271-token
  bytecode: '0x0ec1118d52a2e9b622046c5e0ee0263577721d02'
  has: 1626ba7e
  absent: true
  says: the token has no ERC-1271 selector
  for:
  - what
- id: no-1271-lib
  bytecode: '0xf887310a5d1edee69c153eee83287b7b2f2c63d3'
  has: 1626ba7e
  absent: true
  says: the TokenLib library has no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ec1118d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x0ec1118d is the verified Tanssi token (TANSSI, supply 10.95 at the
    block) whose permit accepts a signature only when ecrecover returns the holder (lines 306-311), with no ERC-1271
    path in the token or its linked library; a holder whose account takes real code loses permit but approve and
    increaseAllowance still work directly, and a delegation keeps working: PQ-19, INFORMATIONAL, liveness. The project
    tanssi rests on the on-chain name and the verified source path (Tanssi''s bridge relayer code). The refuter
    agreed with no objections and found permit open (not expired or paused). No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to equal the issuer (Token.sol:306-308) with no ERC-1271 path, and approve (Token.sol:508-510) stays open by a direct call; all checks pass at the block"
  claims: "fb3962054facd625c7534aa9c9f76ed0aa7c9de84a4e9f6863b6b86d3e147567"
related: []
---

## What happens

The Tanssi token (TANSSI) lets a holder approve a spender by signing a permit, checked with ECDSA against the holder's address. A holder whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working, and approve stays open by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x0ec1118d52a2e9b622046c5e0ee0263577721d02#code) recovers the signer with ecrecover and requires it to equal the issuer before setting the allowance.
- [approve](https://etherscan.io/address/0x0ec1118d52a2e9b622046c5e0ee0263577721d02#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

Token.permit (lines 563-567) delegates to the linked TokenLib library (code at 0xf887310a, linked in the token's bytecode). TokenLib.permit (lines 279-312) checks the deadline, s and v, builds the EIP-712 digest with the issuer's nonce, recovers the signer with the ecrecover precompile (line 306) and reverts unless it equals the issuer (line 308), then sets the allowance (line 311). _approve reverts for a zero owner (line 350), so an empty recovery never matches. Under EIP-8151 the recovery returns nothing for an issuer whose account has real code, so permit reverts for it. Token.approve (lines 508-510) sets the caller's allowance with no signature, so the same act stays open by a direct call. The token is not upgradeable: GATEWAY and DOMAIN_SEPARATOR are immutables and only the gateway mints and burns.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for issuers with code: neither the token nor the TokenLib library has the ERC-1271 selector 0x1626ba7e in its bytecode.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards all available gas, and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: an unused address: the token has 10.95 TANSSI in supply at the block, minted by its gateway.
- Ruled out: copies: the dossier lists no copies of this address's Token code to judge here; the four TokenLib addresses are library code, not separate tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
