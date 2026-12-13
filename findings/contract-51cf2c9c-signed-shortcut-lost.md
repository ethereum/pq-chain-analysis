---
id: contract-51cf2c9c-signed-shortcut-lost
format: 2
title: MULTICHAIN permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  code: bytecode
  code_url: https://etherscan.io/address/0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05#code
  copies: 2
  family: e52e60e3154436e2ab1a8c62c71b3837
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of signing a permit before moving an account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: name()(string)
  is: MULTICHAIN
  says: the contract names itself MULTICHAIN
  for:
  - what
- id: supply
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: totalSupply()(uint256)
  is: '333400000000000000000000000'
  says: the total supply is not zero
  for:
  - what
- id: nonce
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: nonces(address)(uint256)
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: '0'
  says: the throwaway owner has used no permit nonce
  for:
  - notes
- id: permitok
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x1449ba38f8dbed6566fb88a32f2490636977593eeb47e1f6ce59f3372221211d'
  - '0x6034c3f7d9a1222f7647716388c2f193b86b414915290065e36c029c24c671ac'
  says: permit accepts a signature made by the owner's own key, with no other approval
  is: ''
  for:
  - evidence-1
  - what
- id: permitother
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x1449ba38f8dbed6566fb88a32f2490636977593eeb47e1f6ce59f3372221211d'
  - '0x6034c3f7d9a1222f7647716388c2f193b86b414915290065e36c029c24c671ac'
  says: 'the same signature is refused for another owner: the recovered address must equal the owner named in the
    call'
  reverts_with: '0x4b800e46'
  for:
  - what
- id: permitstub
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x1449ba38f8dbed6566fb88a32f2490636977593eeb47e1f6ce59f3372221211d'
  - '0x6034c3f7d9a1222f7647716388c2f193b86b414915290065e36c029c24c671ac'
  says: 'an owner that has code and answers ERC-1271 with its magic value is still refused: the call recovers an
    address and does not ask the owner'
  reverts_with: '0x4b800e46'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stubmagic
  call: '0x2222222222222222222222222222222222222222'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub used in the previous check answers the ERC-1271 magic value
  for:
  - what
- id: no1271
  selector: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: approve
  call: '0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: an account sets an allowance itself with a direct call, with no signature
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
- who: r-51cf2c9c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): MULTICHAIN permit stops working for holders whose accounts take
    real code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic
    value is refused; the holder''s direct call still works); path state as the card states it from the guards read:
    An account sets an allowance itself with approve. Evidence: bytecode evidence (unverified code), a candidate.
    No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok accepts the owner's own signature, permitstub refuses an ERC-1271 stub owner (same revert as permitother), approve works directly; nonzero supply shows the path live."
  claims: "7d823caabcbf6cb71f5b8bd1160aad3c21db938b6ca93a9f3db0db2a95f9109e"
related: []
---

## What happens

MULTICHAIN accepts a permit signature when it recovers to the owner named in the call, and the supply is not zero. An owner with code that answers ERC-1271 is refused, because the signature is never asked of the owner. An account sets an allowance itself with approve.

## Evidence

- [The contract's code](https://etherscan.io/address/0x51cf2c9ce9d8da019967bd138318d13ea2ad4f05#code) takes a permit signature for the owner named in the call; the stub owner is refused.

## Reviewer notes

### Mechanism

permitok shows a valid signature is accepted; permitother shows the recovered address is compared with the owner argument; permitstub and stubmagic show an owner with code that answers the ERC-1271 magic value is still refused; no1271 shows the code has no isValidSignature; approve shows the direct path works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: permitstub and no1271 show none.
- Ruled out: A closed path: supply shows a non-zero supply and permitok shows a live path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
