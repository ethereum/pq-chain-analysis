---
id: giv-900d1c03-signed-shortcut-lost
format: 2
title: GIV permits and signed transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed paths of holders whose accounts take real code stop; approve and transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  name: GIV
  code: verified
  code_url: https://etherscan.io/address/0x900d1c03b15f623d2c0ec1008a6c2813fed10da0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and transfer directly, not permit or signed transfers, once their accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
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
  source: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 214
  - 215
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit checks the owner's signature before it sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-validate
  source: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 244
  - 249
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization checks the holder's signature before it moves the tokens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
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
  source: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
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
- id: no-1271
  bytecode: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: supply
  call: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's total supply at the block is 1,000,000,000 GIV
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  fn: symbol()(string)
  is: GIV
  says: the token's symbol is GIV
  for:
  - what
- id: zero-sig
  call: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 9999999999
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: GIV:INVALID_SIGNATURE
  says: a permit whose recovery gives address zero reverts with GIV:INVALID_SIGNATURE
  for:
  - what
- id: proxy-slot
  storage: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: minter-fns
  source: '0x900d1c03b15f623d2c0ec1008a6c2813fed10da0'
  file: contracts/Tokens/Token.sol
  lines:
  - 144
  - 155
  has: function changeMinter(address newMinter) external onlyMinter
  says: the minter can only mint and change the minter
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-900d1c03, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GIV is an ERC-20 token with a 1,000,000,000 GIV supply at the block. A holder acts with an ECDSA
    permit or a signed transferWithAuthorization, both of which compare ecrecover''s answer with the holder named
    in the call and have no ERC-1271 path; a holder whose account takes real code loses those signed paths, while
    approve, transfer and transferFrom act for msg.sender and keep every act open. Migration notice, PQ-19, INFORMATIONAL
    (the study''s LOW is replaced: the holder acts first and nothing is locked). The fix is a notice: use approve
    and transfer directly once the account takes real code. Corrections to the author''s draft: none; the refuter
    agreed without objection. Ruled out: not a proxy and no upgrade path, the only privileged functions mint and
    changeMinter do not touch the signature check, no fixed gas on ecrecover, no signature checked later by another
    party, the signed paths are open at the block (supply exists, no pause).'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignedData recovers with ecrecover and requires the named holder (Token.sol 75-80), no ERC-1271 selector is in the code, and approve and transfer act for msg.sender (162-178); supply is 1e9 GIV and the permit path is open."
  claims: "76d63bde3da85e10dfe2ae2edc98203c7ed22fdaa53083660419949424a1ef5a"
related: []
---

## What happens

GIV is an ERC-20 token; holders rely on it. Holders approve by ECDSA permit or move tokens by signed authorization; both require recovery of the named holder. An account that takes real code loses both signed paths; direct approve and transfer still work, and an EIP-7702 delegation keeps working.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x900d1c03b15f623d2c0ec1008a6c2813fed10da0#code) accept a signature only when ecrecover returns the named holder, with no contract-signature path.
- [approve and transfer](https://etherscan.io/address/0x900d1c03b15f623d2c0ec1008a6c2813fed10da0#code) act for the caller with no signature.
- [The token](https://etherscan.io/address/0x900d1c03b15f623d2c0ec1008a6c2813fed10da0#code) has 1,000,000,000 GIV in supply at the block.

## Reviewer notes

### Mechanism

_validateSignedData (Token.sol, lines 65-81) builds the EIP-712 digest, calls ecrecover and requires a non-zero result equal to the signer named in the call. permit (lines 194-216) passes owner and then sets the allowance; transferWithAuthorization (lines 218-250) passes from, marks the nonce used and moves the tokens. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so both revert with GIV:INVALID_SIGNATURE. approve (lines 162-169) and transfer (lines 171-178) act for msg.sender without a signature, and transferFrom (lines 180-192) spends an allowance set by approve, so every act stays open by a direct call. The contract is not a proxy and has no upgrade path; the minter can only mint and change the minter (lines 144-155). At the block the total supply is 1,000,000,000 GIV.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: none; the token checks ecrecover directly and the ERC-1271 selectors are absent from the code (lines 65-81).
- Ruled out: a stored signer or admin key: the recovered address is compared with the owner or from named in the call, not with storage; the only privileged functions are mint and changeMinter (lines 144-155), which do not touch the signature check.
- Ruled out: a rated issue on this path: nothing breaks with nobody migrating; the recovery is a plain ecrecover with no fixed gas, and the signature is checked in the same call that uses it, so no party relies on a signature checked later. A separate quantum-exposure issue (ECDSA-only permit and signed transfers) is not this notice.
- Ruled out: a closed path: the token has a supply at the block and no pause or switch; permit and transferWithAuthorization are open. The contract is not a proxy (the EIP-1967 implementation slot is empty) and has no upgrade function.
- Ruled out: another copy in use: the study's table lists no copies of this code and no proxy points here; this address itself runs the code and holds the token supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
