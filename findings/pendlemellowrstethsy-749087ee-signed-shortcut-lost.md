---
id: pendlemellowrstethsy-749087ee-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; approve called by the holder itself still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x749087ee993fdfc141f6f0e0b1370fee2d0202f9'
  name: PendleMellowRstETHSY
  code: verified
  code_url: https://etherscan.io/address/0x7b79ab1c93e4386ba2cd2d1e21affc16934908e5#code
  proxy_of: '0x7b79ab1c93e4386ba2cd2d1e21affc16934908e5'
  copies: 2
  family: 933a3501250c1ce9c6b61d4f215d2439
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders approve by calling approve themselves before moving their account to real code; permit signatures
  will no longer be accepted.
evidence_level: source
checks:
- id: psrc
  source: '0x7b79ab1c93e4386ba2cd2d1e21affc16934908e5'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 49
  - 52
  has: bytes32 hash = _hashTypedDataV4(structHash);
  says: permit hashes the request, recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x749087ee993fdfc141f6f0e0b1370fee2d0202f9'
  fn: totalSupply()(uint256)
  is: '5676231882165969'
  says: total supply read at the block
  for:
  - what
- id: valid
  call: '0x749087ee993fdfc141f6f0e0b1370fee2d0202f9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1000'
  - '99999999999'
  - '27'
  - '0x9558cdff92379c9d7cce0fe7dc6cb7f224d4e1173b5866c722d67c199b992677'
  - '0x330a16a228c19c17c9614bcc42efcc03e1c1440372f5ea4537487e08ce3fb1da'
  is: []
  says: a valid signature of the owner is accepted
  for:
  - what
- id: wplain
  call: '0x749087ee993fdfc141f6f0e0b1370fee2d0202f9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1000'
  - '99999999999'
  - '27'
  - '0xa89f102d9797dbd9913e8979140e1699f3c592be306a9676d96b7dbed59fb5db'
  - '0x4bc6c6bdf85b6439ededfd69de3ecf687fa94fd6802fde51208bd2f4149d4ea0'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature by another key is refused for an owner without code
  for:
  - what
- id: wstub
  call: '0x749087ee993fdfc141f6f0e0b1370fee2d0202f9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1000'
  - '99999999999'
  - '27'
  - '0xa89f102d9797dbd9913e8979140e1699f3c592be306a9676d96b7dbed59fb5db'
  - '0x4bc6c6bdf85b6439ededfd69de3ecf687fa94fd6802fde51208bd2f4149d4ea0'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x749087ee993fdfc141f6f0e0b1370fee2d0202f9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1000'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an owner with code approves by calling approve itself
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
- who: r-0x749087ee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (PendleERC20PermitUpg.sol:49-52); wstub reverts with owner code answering 1271, valid accepted, approve from code owner returns true"
  claims: "1c6950e1973c4fa2c113609cd88fd3f13f0fe3c7797ea94c639ba4a788d1baae"
related: []
---

## What happens

The token's permit accepts a signature only if it recovers to the owner; a signer with real code is never asked. Total supply is 5676231882165969, and a valid owner signature is accepted today. A holder whose account takes real code loses permit, but its own approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x7b79ab1c93e4386ba2cd2d1e21affc16934908e5#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

psrc shows the recovered signer is compared with the owner by plain equality. wstub and wplain differ only in code at the owner (an account answering the ERC-1271 magic value): both revert, so the owner's code is never asked. valid shows a valid owner signature is accepted; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: wstub reverts although the owner's code returns the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
