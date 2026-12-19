---
id: contract-baca3d4b-signed-shortcut-lost
format: 2
title: THUG.TV holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  code: decompiled
  code_url: code/0xa82d8954714df2b39a43109e77b715328bdb24662e6b4d1f29a72102eca28ea5.sol
  copies: 12
  family: f9668f01355fb69024dba43f1656b940
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: symbol
  call: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  fn: symbol()(string)
  is: THUGTV
  says: the token's symbol is THUGTV
  for:
  - what
- id: supply
  call: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  fn: totalSupply()(uint256)
  is: '20000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-ok
  call: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2975894a1d12537e4db342634807ccfe47bed4b21e1659422a26ba1eae84d39a65f26244453d1f29f17ecc9854952a0ecb0419fc74b65a0d6a84510be8b3046c'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key (a public test key) succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2975894a1d12537e4db342634807ccfe47bed4b21e1659422a26ba1eae84d39a65f26244453d1f29f17ecc9854952a0ecb0419fc74b65a0d6a84510be8b3046c'
  reverts_with: '0x4b800e4600000000000000000000000035227e87326a27525e3c7aa022736162ee741a59000000000000000000000000000000000000000000000000000000000000dead'
  says: a signature whose recovered address is not the named holder reverts with ERC2612InvalidSigner(recovered,
    owner)
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 'true'
  says: a holder sets an allowance by a direct approve call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbaca3d4b310b3541cf84a810513f4ef56559066d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-baca3d4b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The unverified THUG.TV token (2e28 supply at this
    address) accepts a permit only from the holder''s ECDSA signature: a holder-signed permit succeeds and a mismatched
    signer reverts with ERC2612InvalidSigner, executed by calls at the block, and the code has no ERC-1271 selector,
    while a direct approve works. It breaks only if a holder moves its own account to code, so the old LOW becomes
    an INFORMATIONAL migration notice. The code is unverified; it is confirmed because the refuter re-ran those
    calls independently, the second check unverified code needs. whose stays empty. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit needs recovered==named holder with no ERC-1271 path (permit-ok, permit-bad, no-1271, no-1271-legacy) while direct approve works (approve-ok): PQ-19 fits"
  claims: "848420eb89e58cda37a1f3c0e8396592a3f3b8557a8b7fa2b562d46c210b7d4d"
related: []
---

## What happens

The THUG.TV token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xbaca3d4b310b3541cf84a810513f4ef56559066d#code) accepts a signature only when the recovered address is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xbaca3d4b310b3541cf84a810513f4ef56559066d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code is unverified; a decompiler reading and calls at the block show an OpenZeppelin 5 style ERC20Permit. permit recovers the signer from (v, r, s) over the EIP-712 digest and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address is the owner named in the call. A permit signed by a test key for its own address succeeds in a call at the block; the same signature with another owner reverts with ERC2612InvalidSigner. approve sets the caller's allowance directly. Neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: an unused address: totalSupply() is 20,000,000,000 tokens at this address, and DOMAIN_SEPARATOR() returns the separator built for this address.
- Ruled out: a fixed gas amount: the one STATICCALL in the code forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: the family's replay 0x028e66ab... calls 0xdef1b2d9..., not this address, and succeeds under EIP-8151; it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
