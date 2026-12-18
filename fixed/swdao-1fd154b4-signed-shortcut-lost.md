---
id: swdao-1fd154b4-signed-shortcut-lost
format: 2
title: SWDAO holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed path, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  name: SWDAO
  code: verified
  code_url: https://etherscan.io/address/0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c#code
  copies: 3
  family: e4c15e2f424b21216f086e169e7106d2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: contract-source
  source: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  file: contracts/1_Storage.sol
  line: 851
  has: contract SWDAO is ERC20Permit, ERC20Burnable {
  says: the token contract is SWDAO, an ERC-20 with permit and burnable extensions
  for:
  - what
- id: permit-fn
  selector: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: permit-ecrecover
  source: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  file: contracts/1_Storage.sol
  line: 826
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with the ECDSA precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-require
  source: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  file: contracts/1_Storage.sol
  line: 827
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''permit: invalid signature'');'
  says: permit requires the recovered address to equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  file: contracts/1_Storage.sol
  line: 829
  has: _approve(owner, spender, value);
  says: permit sets the named holder's allowance for the spender
  for:
  - what
- id: approve-fn
  selector: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: approve-direct
  source: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  file: contracts/1_Storage.sol
  lines:
  - 551
  - 552
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance from msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: an account calls approve for itself and it succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-reverts
  call: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 999999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'permit: invalid signature'
  says: a permit with a mismatched signature reverts
  for:
  - notes
- id: no-1271
  bytecode: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  fn: totalSupply()(uint256)
  is: 985358000000000000000000
  says: 'the token has a supply at the block: it is in use here'
  for:
  - notes
- id: code
  code: '0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c'
  is: contract
  bytes: 4217
  says: the address runs 4,217 bytes of contract code at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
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
- who: r-1fd154b4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SWDAO (SWD) at 0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c: permit recovers the signer with ecrecover
    (lines 804-830, ecrecover at 826) and requires the recovered address to equal the named owner (line 827); there
    is no ERC-1271 path and no fixed-gas cap. approve (lines 551-552) sets the caller''s own allowance via _msgSender
    with no signature. A holder whose account takes real code loses permit, while an EIP-7702 delegation keeps working
    and approve remains open directly. LOW -> INFORMATIONAL PQ-19, liveness. The token has 985,358 SWD total supply
    at the block and is not a proxy. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers via ecrecover and requires equality with the named holder, approve sets the caller's own allowance directly, no ERC-1271 selector exists, and the token has 985,358 SWD supply at the block."
  claims: "310f49c66172b9ed5c0245da797f5d041bfb34787fb5f0f50322f7da68099357"
related: []
---

## What happens

The SWDAO token lets a holder set a spender's allowance with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works directly.

## Evidence

- [permit](https://etherscan.io/address/0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c#code) recovers the signer with ECDSA and requires the recovered address to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1fd154b4d0e3753b714b511a53fe1fb72dc7ae1c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/1_Storage.sol, lines 804-830) builds the EIP-712 digest with the holder's current nonce, recovers the signer with Solidity's ecrecover on line 826, and requires the recovered address to be non-zero and equal to the owner argument on line 827 before _approve(owner, spender, value) sets the allowance on line 829. The source has no other ecrecover call and never calls the holder's account: neither ERC-1271 selector is in the bytecode. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit reverts for that holder; an EIP-7702 delegation still recovers. approve (lines 551-554) calls _approve(_msgSender(), spender, amount), so the holder can set the same allowance with a direct call that takes no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: Not an unused implementation or copy: this address is the SWDAO token itself, with totalSupply 985,358,000,000,000,000,000,000 base units at the block (supply); the address runs 4,217 bytes of contract code (code).
- Ruled out: No ERC-1271 or code-size path for a holder with code: permit only calls ecrecover and the source never calls the holder's account; neither isValidSignature selector is in the code (permit-ecrecover, no-1271, no-1271-legacy).
- Ruled out: Not a stored-signer or own-exit-only pattern: the recovered address is compared with the owner argument named in the call, not a stored key, and approve sets the caller's own allowance (permit-require, approve-direct, approve-call).
- Ruled out: Not rechecked later: permit checks the signature and sets the allowance in the same call, so a signer cannot void a signature another party already relied on (permit-ecrecover, permit-approve).
- Ruled out: Nothing breaks with nobody migrating: permit uses Solidity's builtin ecrecover, not a fixed-gas call, so the price change alone does not fail it for accounts without code (permit-ecrecover).
- Ruled out: No fault usable today: a permit with a mismatched signature reverts with 'permit: invalid signature' (permit-reverts), and approve only sets the caller's own allowance (approve-direct, approve-call).
- Ruled out: The verified source has no other signature check: permit is its only ecrecover call (permit-ecrecover).
- Ruled out: Re-rated from the study's LOW to INFORMATIONAL: a migration notice for a signed path beside a direct call, with nothing locked (eip, approve-direct).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
