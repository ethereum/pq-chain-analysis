---
id: crftdstakingtoken-63ba5b42-signed-shortcut-lost
format: 2
title: VIBE Coin permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit stops for holders whose accounts take real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63ba5b422606312235405ba50b715b50898d4029'
  name: CRFTDStakingToken
  code: verified
  code_url: https://etherscan.io/address/0xf342517ad53b0e43a413a678105a4fe4c85440ef#code
  proxy_of: '0xf342517ad53b0e43a413a678105a4fe4c85440ef'
  copies: 2
  family: 7dc00b844f9cd74187d1aeca7aa9ddd3
  upgradeable: 'yes'
  admin: '0xb5738b9bcbab111b5b256b6988fd725528c5502f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, before moving the account to real code.
evidence_level: onchain
checks:
- id: name
  call: '0x63ba5b422606312235405ba50b715b50898d4029'
  fn: name()(string)
  is: VIBE Coin
  says: the token's name is VIBE Coin
  for:
  - what
- id: supply
  call: '0x63ba5b422606312235405ba50b715b50898d4029'
  fn: totalSupply()(uint256)
  is: '1501808550559606481485160'
  says: the total supply is above zero, so the token has holders
  for:
  - what
- id: recover
  source: '0xf342517ad53b0e43a413a678105a4fe4c85440ef'
  file: lib/UDS/src/auth/EIP712PermitUDS.sol
  line: 65
  has: address recovered = ecrecover(
  says: the permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf342517ad53b0e43a413a678105a4fe4c85440ef'
  file: lib/UDS/src/auth/EIP712PermitUDS.sol
  line: 89
  has: if (recovered == address(0) || recovered != owner) revert InvalidSigner();
  says: the recovered address must equal the owner; the only other test is the deadline, and there is no ERC-1271
    call
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xf342517ad53b0e43a413a678105a4fe4c85440ef'
  file: lib/UDS/src/auth/EIP712PermitUDS.sol
  line: 60
  has: if (deadline < block.timestamp) revert DeadlineExpired();
  says: a permit past its deadline reverts
  for:
  - what
- id: permit-ok
  call: '0x63ba5b422606312235405ba50b715b50898d4029'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb4f3b187D99573DF73b0F57B62df0F03f46c81D9'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x7b42383974396bed9eade4b442db2394ac2702cb48cde7d8a533905b41ee8bcb'
  - '0x1ff155ccdc57ba683216650c449d82cf960635d5203e5f8d71fb62fff2da675a'
  says: a permit signed by the owner's key runs
  is: 0x
  for:
  - what
- id: permit-bad
  call: '0x63ba5b422606312235405ba50b715b50898d4029'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x7b42383974396bed9eade4b442db2394ac2702cb48cde7d8a533905b41ee8bcb'
  - '0x1ff155ccdc57ba683216650c449d82cf960635d5203e5f8d71fb62fff2da675a'
  reverts_with: '0x815e1d64'
  says: the same signature for another owner reverts with InvalidSigner
  for:
  - what
- id: permit-1271
  call: '0x63ba5b422606312235405ba50b715b50898d4029'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x7b42383974396bed9eade4b442db2394ac2702cb48cde7d8a533905b41ee8bcb'
  - '0x1ff155ccdc57ba683216650c449d82cf960635d5203e5f8d71fb62fff2da675a'
  reverts_with: '0x815e1d64'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner with code that answers the ERC-1271 magic value to any call is still refused, so the permit never
    asks the owner's account
  for:
  - what
- id: approve
  call: '0x63ba5b422606312235405ba50b715b50898d4029'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0xb4f3b187D99573DF73b0F57B62df0F03f46c81D9'
  is: 'true'
  says: a holder approves a spender with a direct call, no signature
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
- who: r-63ba5b42, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers via ecrecover and requires the owner
    (an ERC-1271 stub is refused); live as read; no pause guard; a direct approve works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires recovered == owner (EIP712PermitUDS.sol:65,89); no ERC-1271 or pause guard; permit-ok runs, permit-1271 refused, approve works."
  claims: "02d5695cea084050f86fd0383f2b4adeea82f8dafcdc53016f1a810b12fa0ccf"
related: []
---

## What happens

VIBE Coin lets a holder approve a spender with a signed permit or a direct approve call. The permit recovers the signer with ecrecover and never asks the holder's account, so holders whose accounts take real code lose it. The permit runs today for a valid signature and the supply is above zero.

## Evidence

- [permit](https://etherscan.io/address/0x63ba5b422606312235405ba50b715b50898d4029#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and cmp show ecrecover then equality with the owner; deadline is the only other guard; permit-1271 shows an owner with code answering the magic value is refused; permit-ok and permit-bad show it runs; approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit-1271 shows none.
- Ruled out: a direct path: approve works from the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
