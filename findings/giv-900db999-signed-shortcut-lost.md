---
id: giv-900db999-signed-shortcut-lost
format: 2
title: GIV permits and signed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed paths of holders who move to real code stop; approve and transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x900db999074d9277c5da2a43f252d74366230da0'
  name: GIV
  project: giveth
  code: verified
  code_url: https://etherscan.io/address/0x900db999074d9277c5da2a43f252d74366230da0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 167
impact: liveness
action: Tell GIV holders to use approve and transfer directly, not permit or signed transfers, once their accounts
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0x900db999074d9277c5da2a43f252d74366230da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 75
  - 80
  has: recoveredAddress != address(0) && recoveredAddress == signer
  says: a signature counts only if ecrecover returns the signer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-validate
  source: '0x900db999074d9277c5da2a43f252d74366230da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 214
  - 215
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the owner's signature before it sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: auth-validate
  source: '0x900db999074d9277c5da2a43f252d74366230da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 244
  - 249
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the holder's signature before it moves the tokens
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x900db999074d9277c5da2a43f252d74366230da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 162
  - 169
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x900db999074d9277c5da2a43f252d74366230da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 171
  - 178
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: team
  source: '0x900db999074d9277c5da2a43f252d74366230da0'
  file: contracts/Tokens/Token.sol
  line: 40
  has: string public constant name = "Giveth";
  says: the verified source names the token Giveth
  for:
  - project
  - what
- id: supply
  call: '0x900db999074d9277c5da2a43f252d74366230da0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 GIV exist at the block, held by its holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-900db999, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Giveth GIV token (verified, no proxy or pause): permit and transferWithAuthorization accept a
    signature only when ecrecover returns the holder (Token.sol 75-80), no ERC-1271; approve, transfer and transferFrom
    stay open. PQ-19, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithAuthorization require ecrecover == named signer (Token.sol:65-81, 214, 244); approve/transfer/transferFrom act for msg.sender (162-192); no 1271 path, no proxy"
  claims: "84b4aaf70a2fe9970a371ede8234d492552affea244285d15174450835ecd7f4"
related: []
---

## What happens

Giveth's GIV token lets holders approve by an ECDSA-signed permit and move tokens by a signed authorization, beside approve and transfer. A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x900db999074d9277c5da2a43f252d74366230da0#code) accept a signature only when ecrecover returns the named holder.
- [approve and transfer](https://etherscan.io/address/0x900db999074d9277c5da2a43f252d74366230da0#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

_validateSignedData (Token.sol, lines 65-81) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to the signer named in the call. permit (lines 194-216) passes owner and then sets the allowance; transferWithAuthorization (lines 218-250) passes from and then moves the tokens. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so both revert with GIV:INVALID_SIGNATURE. approve (lines 162-169) and transfer (lines 171-178) act for msg.sender without a signature, and transferFrom (lines 180-192) works on an allowance set by approve, so every act stays open by a direct call. The contract is not a proxy and has no upgrade path; the minter (a contract at 0x4d93...c2cd at the block) can only mint and change the minter. At the block the total supply is 1,000,000,000 GIV.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: _validateSignedData has none (lines 65-81).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no party holds a signature that the token checks later on chain; nothing breaks with nobody migrating, and the dossier lists no replay.
- Ruled out: a closed path: the token is in use (167 transactions in the 90 days to the block per the dossier) and both signed functions have no pause or switch.
- Ruled out: an upgrade or admin path that changes verification: the contract is not a proxy; minter can only mint and changeMinter (lines 144-155).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
