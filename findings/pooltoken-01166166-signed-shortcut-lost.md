---
id: pooltoken-01166166-signed-shortcut-lost
format: 2
title: Pool token permit is lost for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for such a holder; approve still works, and no tokens exist yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  name: PoolToken
  code: verified
  code_url: https://etherscan.io/address/0x01166166778aa6957c7b2ee8d42b8534c51ece3c#code
  copies: 11
  family: 442ca850f678afb02e8dd1a5c20ac0f9
  upgradeable: 'no'
  admin: '0x1b514df3413da9931eb31f2ab72e32c0a507cad5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: ecr
  source: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit compares the recovered address with the owner argument and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cd4fe7004f00f7fdc141ba937b2ea02cab01b7580bb8a8d59002ce9b154b8026f650f97c7526935a15c7690d4148e9950189a0c4fe8aff65de82395ee6f132125'
  is: ''
  says: permit with the owner's valid signature does not revert
  for:
  - notes
- id: permit-bad
  call: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c25e9fdd7e627de890eb380a13ab36085ebf1bfe0ccea64ed5ed686b1b2c397db500fe714ddf1bb8db802749260131a9c2cbfbf9aa39c8b89bff1b2e2ee68cf25'
  reverts_with: '0xddafbaef'
  says: permit with another key's signature reverts
  for:
  - notes
- id: bad-stub
  call: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c25e9fdd7e627de890eb380a13ab36085ebf1bfe0ccea64ed5ed686b1b2c397db500fe714ddf1bb8db802749260131a9c2cbfbf9aa39c8b89bff1b2e2ee68cf25'
  reverts_with: '0xddafbaef'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner address still reverts
  for:
  - justification
  - what
- id: approve
  call: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - 1
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve from an account with that code returns true
  for:
  - justification
  - what
- id: supply
  call: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  fn: totalSupply()(uint256)
  is: 0
  says: the supply is zero
  for:
  - justification
  - what
- id: pool
  storage: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  slot: 2
  is: '0x12'
  says: slot 2 holds only the decimals, so the pool address field is zero
  for:
  - what
- id: mintguard
  source: '0x01166166778aa6957c7b2ee8d42b8534c51ece3c'
  file: src/PoolToken.sol
  lines:
  - 43
  - 45
  has: _checkCallerIsPool();
  says: mint first requires the caller to be the pool address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x01166166, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the pool token''s permit uses ecrecover only and never asks the owner''s
    account, approve still works; dormant (supply 0, mint needs the unset pool address); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-only signer check is settled by ERC20.sol:448,454 and bad-stub (code at owner still reverts); supply 0 and pool slot 2 = 0x12 back the no-holder state."
  claims: "8cb46a3265b63965b8a715c9686b5a5f499b99b2c74cf25c9fe49289305aea10"
related: []
---

## What happens

The token's permit checks the signer with the ecrecover precompile only; it never asks the owner's account. A holder whose account takes real code loses permit; approve from it still works. Supply is zero and mint needs the pool address, which is unset, so no holder exists yet.

## Evidence

- [permit](https://etherscan.io/address/0x01166166778aa6957c7b2ee8d42b8534c51ece3c#code) recovers with ecrecover and compares the result with the owner argument.

## Reviewer notes

### Mechanism

ecr and cmp: permit calls the precompile and compares its answer with the owner argument, with no other branch. permit-ok and permit-bad: a valid signature passes, another key's signature reverts. bad-stub: with an account at the owner address that has code returning the ERC-1271 magic value, the other key's signature still reverts, so the account is not asked. approve: approve from that account runs. supply, pool, mintguard: supply is zero and mint needs the pool address, which is unset.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 branch: bad-stub changes only the code at the owner address and the revert stays.
- Ruled out: a path that mints now: supply and pool show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
