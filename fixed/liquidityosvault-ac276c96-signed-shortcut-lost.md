---
id: liquidityosvault-ac276c96-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit needs a signature that recovers to the owner; approve still works, so only the signed way
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  name: LiquidityOSVault
  code: verified
  code_url: https://etherscan.io/address/0xac276c96b68609acdbf64468928f9b11dc4438b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc8c17de61ba4bfb9e812788964a9eed06c37d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: cname
  source: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  file: LiquidityOS_deploy/LiquidityOS.sol
  line: 5287
  has: contract LiquidityOSVault is ERC20
  says: the contract at this address is declared with this name and inherits the ERC20 that holds permit
  for:
  - name
- id: ec
  source: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  file: LiquidityOS_deploy/LiquidityOS.sol
  line: 339
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  file: LiquidityOS_deploy/LiquidityOS.sol
  line: 363
  has: recoveredAddress == owner, "INVALID_SIGNER"
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  file: LiquidityOS_deploy/LiquidityOS.sol
  line: 277
  has: function approve(address spender, uint256 amount) public virtual returns (bool)
  says: approve is a direct call
  for:
  - justification
  - what
- id: badplain
  call: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x45188d4f88435536eb5ca5c3e24fed190950cb50eeb9a0fe7695c1c73392beee'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: INVALID_SIGNER
  says: a bad signature for an owner with no code is refused
  for:
  - notes
- id: badstub
  call: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x45188d4f88435536eb5ca5c3e24fed190950cb50eeb9a0fe7695c1c73392beee'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: the same call with an owner whose code answers the ERC-1271 magic value is refused the same way
  for:
  - justification
  - what
- id: apprstub
  call: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an account with code can call approve directly
  for:
  - justification
  - what
- id: supply
  call: '0xac276c96b68609acdbf64468928f9b11dc4438b1'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xac276c96, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (LiquidityOS.sol:339,363); approve at :277 works for an owner with code; badstub equals badplain; totalSupply reads 0."
  claims: "cde0a5b7d9c962a8277b8afc3f853a042996add5032aa60785d797132173f9d5"
related: []
---

## What happens

The share token has permit, which accepts an ECDSA signature only if it recovers to the owner, and approve, which the holder can call directly. A holder whose account takes real code can no longer use permit; approve still works. Total supply is 0, so no one holds shares yet.

## Evidence

- [permit](https://etherscan.io/address/0xac276c96b68609acdbf64468928f9b11dc4438b1#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ec and req: permit recovers the signer with ecrecover and requires it to equal the owner. badstub: an owner with code that answers the ERC-1271 magic value gets INVALID_SIGNER for a bad signature, the same as with no code (badplain), so the owner is not asked. appr and apprstub: approve is a direct call that works for the same owner with code. supply: total supply reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch in permit: badstub and badplain show the same revert with and without answering code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
