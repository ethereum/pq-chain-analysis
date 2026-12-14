---
id: uniswapv2pair-6afe35e9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit rests on ecrecover alone, so holders whose account takes real code lose it; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x6afe35e9f842963957f02bbcf174a8a296fbdaad#code
  copies: 2
  family: 39344dde47c29cff2e6889145fed751f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve directly from the holder's own account instead of signing a permit before moving that account to
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  file: contracts/core/UniswapV2ERC20.sol
  lines:
  - 81
  - 82
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers with ecrecover and requires the result to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  fn: name()(string)
  is: SweepnFlip LPs
  says: the token's name
  for:
  - what
- id: supply
  call: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0 at the block
  for:
  - what
- id: good
  call: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x00000000000000000000000000000000000000c1'
  - '1'
  - '4102444800'
  - '27'
  - '0x0807eb515812123cd29ee81d05709834cda454852a5764c6adbf2abdf3190722'
  - '0x768a41942fc488c224085a242d2383baa9535108fbfa35238f852c7e4274350f'
  says: permit passes for the owner's own signature
  is: ''
  for:
  - what
- id: bad
  call: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x00000000000000000000000000000000000000c1'
  - '1'
  - '4102444800'
  - '28'
  - '0x405536aa2f0d2f56e956518aca523e47b9a015bc6fd30b98032dc25b9ac03db9'
  - '0x155e1ab001e0615ed1320007d834cf57627a75c5baf7236cb74b1ad43ccfe995'
  reverts_with: 'SweepnFlip: INVALID_SIGNATURE'
  says: permit reverts for another key's signature
  for:
  - what
- id: stub-bad
  call: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x00000000000000000000000000000000000000c1'
  - '1'
  - '4102444800'
  - '28'
  - '0x405536aa2f0d2f56e956518aca523e47b9a015bc6fd30b98032dc25b9ac03db9'
  - '0x155e1ab001e0615ed1320007d834cf57627a75c5baf7236cb74b1ad43ccfe995'
  override:
    '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'SweepnFlip: INVALID_SIGNATURE'
  says: the same call reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x6afe35e9f842963957f02bbcf174a8a296fbdaad'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000c1'
  - '1'
  from: '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  is: 'true'
  says: approve works from the holder directly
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
reviews:
- who: r-0x6afe35e9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner (UniswapV2ERC20.sol:81-82); stub-bad reverts with an ERC-1271 stub; approve works; supply 0 read; permit live (good passes)."
  claims: "e2848cc181de84d4cc4011ed2561526a65c21d54e416c1f63864377deb8eecd2"
related: []
---

## What happens

Permit on the SweepnFlip LPs token sets an allowance only when ecrecover returns the named owner. An owner with code answering ERC-1271 is not asked: the call reverts. approve from the holder works. Total supply is 0 at the block, so no account holds a balance.

## Evidence

- [permit](https://etherscan.io/address/0x6afe35e9f842963957f02bbcf174a8a296fbdaad#code) recovers with ecrecover and requires the result to equal the owner.

## Reviewer notes

### Mechanism

rec shows permit recovers with ecrecover and compares to the owner. good passes for the owner's signature; bad and stub-bad revert for another key's signature with and without an ERC-1271-answering stub at the owner. approve shows the direct path works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: stub-bad reverts like bad although the stub at the owner answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
