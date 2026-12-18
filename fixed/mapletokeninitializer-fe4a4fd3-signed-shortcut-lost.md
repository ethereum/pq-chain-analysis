---
id: mapletokeninitializer-fe4a4fd3-signed-shortcut-lost
format: 2
title: MapleTokenInitializer holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  name: MapleTokenInitializer
  code: verified
  code_url: https://etherscan.io/address/0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; calling approve directly keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 64
  has: function permit(address owner_, address spender_, uint256 amount_, uint256 deadline_, uint8 v_, bytes32 r_,
    bytes32 s_)
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 87
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: permit recovers the signer
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 89
  has: require(recoveredAddress_ == owner_ && owner_ != address(0), "ERC20:P:INVALID_SIGNATURE");
  says: permit requires the signer to be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 49
  has: function approve(address spender_, uint256 amount_) public virtual override returns (bool success_) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  file: modules/erc20/contracts/ERC20Proxied.sol
  line: 50
  has: _approve(msg.sender, spender_, amount_);
  says: approve sets the caller's allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply at this address
  for:
  - notes
- id: symbol
  call: '0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc'
  fn: name()(string)
  is: ''
  says: symbol or name at this address
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-fe4a4fd3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MapleTokenInitializer, the SYRUP token implementation: permit (ERC20Proxied.sol 64) recovers
    the signer with ecrecover (87) and requires the recovered address to be the holder and not zero (89); approve
    (49) sets the allowance of msg.sender (50), so a holder whose account takes real code loses only permit. No
    ERC-1271 selector in the runtime code; name() is empty and totalSupply is 0 at block 26438999, and an implementation
    address is filed like any other. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified
    source; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Proxied.sol 64) recovers the signer with ecrecover (87) and requires it to be the holder (89); approve (49) sets the allowance of msg.sender (50), so a holder with real code loses only permit"
  claims: "6024ddb0936f50dec5acd6031503f4896f128a153a5cdf52de75a411320cab99"
related: []
---

## What happens

MapleTokenInitializer, the SYRUP token implementation lets a holder approve a spender by permit, an ECDSA-signed approval, or by calling approve directly. A holder whose account takes real code loses permit, but can still call approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc#code) recovers the signer with the ecrecover precompile and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfe4a4fd3bd2e0eb400355aef5aa1752bc54b30fc#code) sets the allowance of the caller, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Proxied.sol, line 64) recovers the signer with ecrecover (87) and requires the recovered address to be the holder and not zero (89) before the allowance is set (92). approve (49) sets the allowance of msg.sender (50). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused implementation: MapleTokenInitializer sets the constructor flag pattern only through initialize, and name() is empty at this address with totalSupply 0; an implementation address is filed like any other, and the proxy that runs this code is judged on its own row if it has one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
