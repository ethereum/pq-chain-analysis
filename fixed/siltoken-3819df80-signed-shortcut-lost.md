---
id: siltoken-3819df80-signed-shortcut-lost
format: 2
title: SIL Finance holders who move to real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves their account to real code loses delegation by signature; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3819df80dec87845f956e7830340ab40432a70ef'
  name: SilToken
  code: verified
  code_url: https://etherscan.io/address/0x3819df80dec87845f956e7830340ab40432a70ef#code
  copies: 3
  family: 4815fee91b4f2b21ecd08badd5308836
  upgradeable: 'no'
  admin: '0xff72fd7bea8f50d6f0fdc11ec55fba22c6b0d9d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate by calling delegate() from the account itself; the signed path stops working once the account takes
  real code.
evidence_level: source
checks:
- id: sig
  source: '0x3819df80dec87845f956e7830340ab40432a70ef'
  file: SilToken.sol
  line: 136
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x3819df80dec87845f956e7830340ab40432a70ef'
  file: SilToken.sol
  line: 137
  has: require(signatory != address(0)
  says: the signed call requires the recovered address to be set, so a recovery that returns nothing reverts it
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3819df80dec87845f956e7830340ab40432a70ef'
  file: SilToken.sol
  lines:
  - 87
  - 89
  has: return _delegate(msg.sender, delegatee);
  says: delegate() delegates from the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x3819df80dec87845f956e7830340ab40432a70ef'
  file: SilToken.sol
  lines:
  - 17
  - 27
  has: function mint(address _to, uint256 _amount) public onlyOwner
  says: only the owner mints, and only while the supply stays under the maxMint cap
  for:
  - what
- id: supply
  call: '0x3819df80dec87845f956e7830340ab40432a70ef'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'the token''s supply is 0 at the block: nothing was ever minted and no holder exists'
  for:
  - what
- id: cap
  call: '0x3819df80dec87845f956e7830340ab40432a70ef'
  fn: maxMint()(uint256)
  is: '30000000000000000000000'
  says: the mint cap is 30,000 tokens, not reached
  for:
  - what
- id: owner
  call: '0x3819df80dec87845f956e7830340ab40432a70ef'
  fn: owner()(address)
  is: '0xff72fd7bea8f50d6f0fdc11ec55fba22c6b0d9d8'
  says: owner() is set, so the mint authority exists
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3819df80, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SilToken (verified source): delegateBySig recovers with plain ecrecover (SilToken.sol 136-137,
    zero-address reject) beside the signature-free delegate() (lines 87-89) — the PQ-19 shape, with no ERC-1271
    selector in either form in the deployed code (the CYZ::delegateBySig revert string and c3cda520 selector confirm
    the described code runs). Re-rated LOW to INFORMATIONAL: PQ-19 migration notice — a holder whose account takes
    real code loses delegation-by-signature while direct delegation keeps working; an EIP-7702 delegation keeps
    the signed path working. State at the block: totalSupply 0 (nothing ever minted, no holder exists today) against
    the 30,000-token cap; the live owner EOA (nonce 83) can mint under the cap; 0 calls to this address in the 90
    days before the block (the row''s 5 transactions are the 3-address family figure); 0 ETH. The other two same-code
    copies are unnamed in the registry''s data and would need their own rows. project left empty (the source path
    and symbol suggest SIL Finance, but no check names this address''s team). Author and refuter agree (12 re-run
    checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled: source lines 136-137, 87-89, 17-27 match; node re-runs give supply 0, cap 30000e18, owner set; one ecrecover, no ERC-1271; no duplicate for this address."
  claims: "0c42e8ce7cfd44d66f0647e2a2d2f8ecbfd93e0a16da0ac9132cf43767c639da"
related: []
---

## What happens

Holders delegate votes by signature or by a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The direct call still works; nothing is locked. Nobody holds the token yet (supply 0); the owner can still mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x3819df80dec87845f956e7830340ab40432a70ef#code) recovers the signer with ecrecover and rejects the zero address.
- [delegate()](https://etherscan.io/address/0x3819df80dec87845f956e7830340ab40432a70ef#code) takes the caller as the delegator and needs no signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 100-141) builds the EIP-712 digest from the token's name, chain id and address plus a Delegation struct, recovers the signatory with ecrecover (line 136), requires the address to be set (line 137), the nonce to match and the expiry to hold, then _delegate records _delegates[signatory] = delegatee and moves the signatory's balance between vote checkpoints. This is the only ecrecover in the code; nothing asks a signer's code to validate a signature (no ERC-1271). Under EIP-8151 the precompile returns empty output when the recovered account holds real code, so signatory is the zero address and line 137 reverts; an account that holds an EIP-7702 delegation still recovers. delegate() (lines 87-89) does the same recording from msg.sender, with no signature. State at block 26,438,999: totalSupply() is 0 (nothing was ever minted; the token has no burn), mint() is owner-only and mints only under maxMint, 30,000 tokens, with mintOver() false; owner() is 0xff72fd7bea8f50d6f0fdc11ec55fba22c6b0d9d8, an EOA whose transaction count is 83. The contract holds 0 ETH and no tokens. The row counts 5 transactions in 90 days across the 3 addresses of this code family; this address's own count is 0. The recipe for this shape says what an address holds and whether anything called it do not matter (the owner, 2026-12-07).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 or a second recovery: the code has one ecrecover call, in delegateBySig, and never asks a signer's code to validate a signature; there is no permit.
- Ruled out: An implementation or proxy: the address runs its own 7,422-byte verified code; the scan lists no proxy slot, delegatecall, clone or 7702 account running this code, and the contract's transaction count is 1 (it deployed nothing).
- Ruled out: The path closed for good: no - supply is 0 under the 30,000 maxMint, mintOver() is false and owner() is a set EOA, so the owner can still mint tokens and create holders; nothing called this address in the 90 days before the block, and the family's 3 addresses hold $0 between them (the study's read), but that does not close it.
- Ruled out: Other copies: 2 more addresses run this same code (the study's scan). This card is this address alone; each copy in use would be its own row.
- Ruled out: A rated finding instead of a notice: no replay exists for this family, no fixed gas amount is given to the precompile, and with nobody migrating nothing fails - only a holder who moves its own account to real code loses the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
