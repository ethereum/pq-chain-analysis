---
id: vbtctoken-ff1c20e7-signed-shortcut-lost
format: 2
title: VbtcToken (VBTC) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  name: VbtcToken
  code: verified
  code_url: https://etherscan.io/address/0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2#code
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
  bytecode: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  file: contracts/VbtcToken.sol
  line: 315
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  file: contracts/VbtcToken.sol
  line: 332
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  file: contracts/VbtcToken.sol
  line: 333
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "VBTC: INVALID_SIGNATURE");'
  says: permit requires the signer to be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  file: '@openzeppelin/contracts-ethereum-package/contracts/token/ERC20/ERC20.sol'
  line: 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  file: '@openzeppelin/contracts-ethereum-package/contracts/token/ERC20/ERC20.sol'
  line: 146
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply at this address
  for:
  - notes
- id: symbol
  call: '0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2'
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
- who: r-ff1c20e7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VbtcToken, the Strudel BTC (VBTC) upgradeable implementation: permit (VbtcToken.sol 315) recovers
    the signer with ecrecover (332) and requires the recovered address to be the holder and not zero (333); approve
    (ERC20.sol 145) sets the allowance of _msgSender() (146), so a holder whose account takes real code loses only
    permit. StrudelToken.permit (StrudelToken.sol 99) belongs to a separate contract that VbtcToken references as
    a token address (38, 60). No ERC-1271 selector in the runtime code; name() is empty and totalSupply is 0 at
    block 26438999. INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified source; the
    refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (VbtcToken.sol 315) recovers the signer with ecrecover (332) and requires it to be the holder (333); approve (ERC20.sol 145) sets the allowance of _msgSender() (146), so a holder with real code loses only permit"
  claims: "5e9d6ea7d55e4dc3b7efde6aa1e8a46306315af45397a74f6cc43043b19a1760"
related: []
---

## What happens

VbtcToken, the Strudel BTC implementation lets a holder approve a spender by permit, an ECDSA-signed approval, or by calling approve directly. A holder whose account takes real code loses permit, but can still call approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2#code) recovers the signer with the ecrecover precompile and requires it to be the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xff1c20e7138afa7cf33e8e68318cf1567ab8f0b2#code) sets the allowance of the caller, with no signature.

## Reviewer notes

### Mechanism

permit (VbtcToken.sol, line 315) recovers the signer with ecrecover (332) and requires the recovered address to be the holder and not zero (333) before the allowance is set (334). approve (ERC20.sol 145) sets the allowance of _msgSender() (146). VbtcToken is an upgradeable implementation with initialize (53); name() is empty and totalSupply is 0 at this address. StrudelToken.permit (StrudelToken.sol 99) is a separate contract that VbtcToken imports and references as a token address (38, 60). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: an unused implementation: VbtcToken is upgradeable (initialize, 53), and name() is empty with totalSupply 0 at this address; an implementation address is filed like any other.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
