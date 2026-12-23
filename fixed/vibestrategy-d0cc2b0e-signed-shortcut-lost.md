---
id: vibestrategy-d0cc2b0e-signed-shortcut-lost
format: 2
title: VIBESTR holders whose accounts take real code lose permit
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
  address: '0xd0cc2b0efb168bfe1f94a948d8df70fa10257196'
  name: VibeStrategy
  code: verified
  code_url: https://etherscan.io/address/0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260#code
  proxy_of: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  copies: 1
  upgradeable: 'yes'
  admin: '0x019817ad02a31b990433542097be29d97613e8cb'
value:
  usd: 251
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  call: '0xd0cc2b0efb168bfe1f94a948d8df70fa10257196'
  fn: getImplementation()(address)
  is: '0x0f8DEfAe8F0aad5FdCdB813ff04434A55Eb9A260'
  says: the proxy runs the VibeStrategy implementation
  for:
  - what
- id: owner
  call: '0xd0cc2b0efb168bfe1f94a948d8df70fa10257196'
  fn: owner()(address)
  is: '0x019817aD02a31B990433542097bE29D97613E8Cb'
  says: the proxy has its own owner
  for:
  - notes
- id: owner-live
  nonce: '0x019817ad02a31b990433542097be29d97613e8cb'
  min: 1715
  says: the owner has sent at least 1,715 transactions
  for:
  - notes
- id: symbol
  call: '0xd0cc2b0efb168bfe1f94a948d8df70fa10257196'
  fn: symbol()(string)
  is: VIBESTR
  says: the token's symbol is VIBESTR
  for:
  - what
- id: supply
  call: '0xd0cc2b0efb168bfe1f94a948d8df70fa10257196'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has its supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d0cc2b0e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VIBESTR proxy: the token''s Solady permit is ECDSA-only and a direct approve does the same: INFORMATIONAL
    under PQ-19. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 and reverts unless it equals owner (ERC20.sol:448,454), no 1271 selector in code; approve (ERC20.sol:186) stays as the direct path; no other card"
  claims: "c47a04fdb6132ad3cf4236343ab71624d3925ee6717079d02ff63227612a2774"
related: []
---

## What happens

The VIBESTR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x0f8defae8f0aad5fdcdb813ff04434a55eb9a260#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is VibeStrategy (getImplementation() returns 0x0f8defae). The token is Solady's ERC20. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all gas on line 448, and reverts with InvalidPermit unless the result equals the holder (line 454); only then is the allowance set. approve (line 186) sets the caller's own allowance. Neither isValidSignature selector is in the implementation's code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers. The recovery forwards all gas, so the higher price breaks nothing by itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: the strategy source (NFTStrategy.sol, VibeStrategy.sol) recovers no signature; its Seaport listings are validated on chain with an empty signature (NFTStrategy.sol line 758-760), not by a key.
- Ruled out: an unused address: this proxy holds the token's state, with totalSupply() of 1,000,000,000,000,000,000,000,000,000 base units and a live owner (nonce at least 1,715); its implementation 0x0f8defae was removed earlier as not used alone.
- Ruled out: a fixed gas amount: the precompile call passes gas() (line 448).
- Ruled out: Permit2 keeps a fixed infinite allowance (ERC20.sol lines 171-172), a second signed path whose handling of signers with code is Permit2's own and was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
