---
id: draggableshares-631d1c2e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer use permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  name: DraggableShares
  code: verified
  code_url: https://etherscan.io/address/0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79#code
  copies: 6
  family: cc87ea61e82cc86c83e8cb25edada429
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve directly instead of signing a permit before their accounts take real code.
evidence_level: source
checks:
- id: decl
  source: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  file: src/shares/DraggableShares.sol
  line: 41
  has: contract DraggableShares is ERC20Draggable, ERC20Recoverable, ERC20PermitLight {
  says: the contract inherits the permit implementation
  for:
  - what
- id: rec
  source: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  file: src/ERC20/ERC20PermitLight.sol
  line: 34
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  file: src/ERC20/ERC20PermitLight.sol
  line: 57
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit accepts the signature only if the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  file: src/ERC20/ERC20PermitLight.sol
  line: 58
  has: _approve(recoveredAddress, spender, value);
  says: a matching signature sets the allowance
  for:
  - what
- id: direct
  source: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  file: src/ERC20/ERC20Flaggable.sol
  line: 130
  has: function approve(address spender, uint256 value) external override returns (bool) {
  says: the holder can set an allowance with a direct call
  for:
  - action
  - what
- id: supply
  call: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0 at the block
  for:
  - what
- id: ok
  call: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x5e38c274a5a63651b9391e821efc5c08340284e7c1bac6f80bd13622259b107b'
  - '0x6c57095e4d538516eb0e56de384af173d97d17622db2af3b5454f87931e92df6'
  is: ''
  says: permit with the owner key's signature runs without reverting at the block
  for:
  - what
- id: okcode
  call: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x5e38c274a5a63651b9391e821efc5c08340284e7c1bac6f80bd13622259b107b'
  - '0x6c57095e4d538516eb0e56de384af173d97d17622db2af3b5454f87931e92df6'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: the same call with ERC-1271-answering code at the owner also runs
  for:
  - notes
- id: bad
  call: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0x83abc8741b9a998c195feb7cfaee77f4998b783ade7f45edd48fa811415a08b1'
  - '0x5808f2a481bb1ee099c2a6671a785bae65dae85e9fbf7b1907c03161d9b2a91e'
  reverts_with: INVALID_SIGNER
  says: a signature by another key is refused
  for:
  - notes
- id: badcode
  call: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0x83abc8741b9a998c195feb7cfaee77f4998b783ade7f45edd48fa811415a08b1'
  - '0x5808f2a481bb1ee099c2a6671a785bae65dae85e9fbf7b1907c03161d9b2a91e'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: 'the same wrong signature is still refused when the owner has code that answers the ERC-1271 magic value:
    the contract never asks the owner'
  for:
  - justification
  - what
- id: approk
  call: '0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a direct approve by the holder runs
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
- who: r-0x631d1c2e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ERC20PermitLight.sol:57), badcode shows no ERC-1271 path, approve works (approk), supply 0 and a valid signature accepted state live/dormant."
  claims: "0173769fe0f028f7d9b6aba1d5901155da2665d210a4bfdcf12d55b71a64001b"
related: []
---

## What happens

The contract's permit accepts a signature only if ecrecover returns the owner, and asks no ERC-1271 contract. A holder whose account takes real code can no longer permit; approve still works. Total supply is 0, so no holder exists yet; a valid owner signature is accepted at the block.

## Evidence

- [permit](https://etherscan.io/address/0x631d1c2e9a5a08120e063c3e4cf9b8e8f2ea0c79#code) requires the ecrecover result to equal the owner.

## Reviewer notes

### Mechanism

rec and cmp show permit recovering a signer and comparing it with the owner argument; badcode shows a wrong signature refused even when the owner has code answering the magic value; ok and okcode show a valid signature accepted; approk shows the direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: badcode (same call as bad, with answering code at the owner) still reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
