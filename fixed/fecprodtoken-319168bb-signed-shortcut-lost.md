---
id: fecprodtoken-319168bb-signed-shortcut-lost
format: 2
title: FEC holders whose accounts take real code lose permit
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
  address: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  name: FecProdToken
  code: verified
  code_url: https://etherscan.io/address/0x319168bbcceabfc810627701588fcf60fd95cde8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xacbaf8fd0d5515c4f0d666a1626e56c7ec24cef5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: permit-body
  source: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  file: FecProdToken.sol
  line: 3584
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  file: FecProdToken.sol
  line: 3601
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  file: FecProdToken.sol
  line: 3602
  has: if (signer != owner) {
  says: the recovered address must equal the holder argument
  for:
  - evidence-1
  - justification
- id: approve-selector
  selector: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  file: FecProdToken.sol
  line: 3030
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at this block
  for:
  - evidence-3
  - what
- id: owner
  call: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  fn: owner()(address)
  is: '0xAcbaF8fD0D5515C4F0D666a1626E56C7EC24cef5'
  says: the owner is a non-zero account at this block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xacbaf8fd0d5515c4f0d666a1626e56c7ec24cef5'
  is: empty
  says: the owner is an externally owned account
  for:
  - evidence-3
  - what
- id: mint
  source: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  file: FecProdToken.sol
  line: 3638
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint new tokens
  for:
  - evidence-3
  - what
- id: inherits
  source: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  file: FecProdToken.sol
  line: 3627
  has: contract FecProdToken is ERC20, Ownable, ERC20Permit {
  says: the token inherits only ERC-20, Ownable and ERC-20 Permit
  for:
  - notes
- id: no-proxy
  storage: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x319168bbcceabfc810627701588fcf60fd95cde8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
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
- who: r-319168bb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FecProdToken at 0x319168bbcceabfc810627701588fcf60fd95cde8 has an ERC-2612 permit that recovers
    only with ECDSA and requires signer == owner, with no ERC-1271 path, beside a direct approve call. A holder
    whose account takes real code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness). Total supply
    is zero at the block; the owner is an EOA that can mint via onlyOwner mint; the contract is not a proxy and
    has no upgrade path. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires signer == owner, approve is the direct path, no ERC-1271 selector exists, totalSupply is 0 and the owner EOA can mint; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "79fc69303abc6772818d20fdc5ebbada6dd988a80782673dcb6daca0eb5c7f57"
related: []
---

## What happens

FecProdToken lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Total supply is zero at this block; the owner can mint.

## Evidence

- [permit](https://etherscan.io/address/0x319168bbcceabfc810627701588fcf60fd95cde8#code) recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x319168bbcceabfc810627701588fcf60fd95cde8#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x319168bbcceabfc810627701588fcf60fd95cde8#readContract) is zero at this block; the owner can mint.

## Reviewer notes

### Mechanism

permit (FecProdToken.sol, line 3584) builds the EIP-712 digest and recovers the signer with ECDSA.recover (line 3601); the recovered address must equal the owner argument (line 3602) before _approve sets the allowance (line 3606). approve (line 3030) sets the caller's own allowance through _msgSender(). Nothing calls the holder's account: both ERC-1271 selectors are absent from the bytecode. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permit signature is refused; an account with an EIP-7702 delegation still recovers. Total supply is zero at the block, and the owner can mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the bytecode, and permit makes no call to the holder's account.
- Ruled out: another signed function: permit is the only function in the token that recovers a signature; the ECDSA library holds the recovery helpers.
- Ruled out: a proxy, clone or upgrade path: the EIP-1967 implementation slot is empty, the code has no upgrade function, and copies is 1, so this is the deployed token itself, not an unused implementation.
- Ruled out: a closed or paused path: the contract inherits only ERC-20, Ownable and ERC-20 Permit, with no pause or disable function; permit's guards are the per-call deadline, the owner's nonce, the match with the holder argument and non-zero addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
