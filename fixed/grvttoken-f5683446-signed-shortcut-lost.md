---
id: grvttoken-f5683446-signed-shortcut-lost
format: 2
title: GRVT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  name: GRVTToken
  code: verified
  code_url: https://etherscan.io/address/0xf568344695bd7eafb51f5d862dd3bcf550e4acac#code
  copies: 4
  family: 8370d60d1415d74d23b9c8093ce027ed
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  file: npm/@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xf568344695bd7eafb51f5d862dd3bcf550e4acac'
  fn: symbol()(string)
  is: GRVT
  says: the token's symbol is GRVT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5683446, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. GRVTToken is an immutable OpenZeppelin ERC20Permit
    with no admin: permit requires the plain ecrecover signer to equal the holder, with no ERC-1271 path, while
    approve sets the caller''s allowance with no signature; supply is 1e27. It breaks only if a holder moves its
    own account to code, so the old LOW becomes an INFORMATIONAL migration notice. Activity comes from the tool''s
    read (0 calls in 90 days), not the old row''s count. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers with ECDSA and requires signer==owner (ERC20Permit.sol:59-60) beside direct approve (ERC20.sol:120); no 1271 selector; PQ-19 fits"
  claims: "d68ae5e3e93bdea1a550b2e0e88cf3087de14d39fbd2f55abceba409cda5e843"
related: []
---

## What happens

The GRVT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf568344695bd7eafb51f5d862dd3bcf550e4acac#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf568344695bd7eafb51f5d862dd3bcf550e4acac#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

GRVTToken (project/contracts/GRVTToken.sol) inherits OpenZeppelin 5.6.1 ERC20, ERC20Burnable and ERC20Permit and adds only a constructor that mints the fixed supply. permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 59 and requires it to equal the named owner on line 60 before _approve. approve (ERC20.sol, line 120) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: only ERC20Permit.permit calls ECDSA.recover in the verified source (no votes or delegateBySig).
- Ruled out: an unused address: totalSupply() at this address is 1,000,000,000 GRVT (1e27 base units) at the block.
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through the library; the scan lists no fixed gas amount and no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
