---
id: kikitoken-82ca5fcd-signed-shortcut-lost
format: 2
title: KIKI holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route is lost; the holder can still delegate by calling delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  name: KIKIToken
  code: verified
  code_url: https://etherscan.io/address/0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979#code
  copies: 1
  upgradeable: 'no'
  admin: '0x66a8e0714199abcfd38c432c4e78a8b35ea27de1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Before moving a holding account to real code, delegate its votes by calling delegate from that account.
evidence_level: source
checks:
- id: name
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  fn: name()(string)
  is: KIKI
  says: the token's name is KIKI
  for:
  - what
- id: ecrecover
  source: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  file: contracts/token/KIKIToken.sol
  lines:
  - 117
  - 118
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig takes the signer from ecrecover and rejects a zero result
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  file: contracts/token/KIKIToken.sol
  line: 119
  has: require(nonce == nonces[signatory]++
  says: delegateBySig requires the signer's next nonce
  for:
  - evidence-1
  - what
- id: expiry
  source: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  file: contracts/token/KIKIToken.sol
  line: 120
  has: require(block.timestamp <= expiry
  says: delegateBySig requires the signature not to be expired
  for:
  - evidence-1
  - what
- id: direct
  source: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  file: contracts/token/KIKIToken.sol
  lines:
  - 77
  - 78
  has: function delegate(address delegatee) external
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bfe0e2ab22495d54924cb7d8d45e26c085e359b22531cf4c0377174d9129afcc4282f0cb59bbfdd09df6e0f0f3b75bed3ad10851bf50e06ad075ddb9ccb80e1ff'
  is: 0x
  says: a valid signature from a throwaway key with nonce 0 and a far expiry passes at the block
  for:
  - what
- id: stub
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bfe0e2ab22495d54924cb7d8d45e26c085e359b22531cf4c0377174d9129afcc4282f0cb59bbfdd09df6e0f0f3b75bed3ad10851bf50e06ad075ddb9ccb80e1ff'
  is: 0x
  override:
    '0x04cb27b58a716575798928c2f660c50132f07c17':
      code: '0x602060005260206000f3'
  says: the same call still passes when the signer's account has a stub that answers invalid, so the signer is never
    asked
  for:
  - what
- id: direct-call
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x04cb27b58a716575798928c2f660c50132f07c17'
  is: 0x
  override:
    '0x04cb27b58a716575798928c2f660c50132f07c17':
      code: '0x602060005260206000f3'
  says: the same account, holding a stub as code, can still delegate by calling delegate itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: badsig
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 4102444800
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: invalid signature
  says: a signature that recovers nothing makes delegateBySig revert
  for:
  - evidence-1
  - what
- id: oldnonce
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  - 4102444800
  - 27
  - '0xfe0e2ab22495d54924cb7d8d45e26c085e359b22531cf4c0377174d9129afcc4'
  - '0x282f0cb59bbfdd09df6e0f0f3b75bed3ad10851bf50e06ad075ddb9ccb80e1ff'
  reverts_with: invalid nonce
  says: a signature with the wrong nonce makes delegateBySig revert
  for:
  - evidence-1
  - what
- id: expired
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 1
  - 27
  - '0xfe0e2ab22495d54924cb7d8d45e26c085e359b22531cf4c0377174d9129afcc4'
  - '0x282f0cb59bbfdd09df6e0f0f3b75bed3ad10851bf50e06ad075ddb9ccb80e1ff'
  reverts_with: signature expired
  says: an expired signature makes delegateBySig revert
  for:
  - evidence-1
  - what
- id: supply
  call: '0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979'
  fn: totalSupply()(uint256)
  is: '11411911444088814681078178'
  says: the token has a supply at this address
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82ca5fcd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled with value.whose filled, as the lead ruled 2026-12-13: holders'' own tokens are users
    (a totalSupply read backs it; the supply check was added to the draft where the card had none); one Safe with
    one owner is that operator''s own wallet (the getOwners read). The text and the other checks are unchanged from
    the accepted draft; a new reviewer verdict is recorded for the confirmed card.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ecrecover alone (KIKIToken.sol:117-120), passes live at the block; delegate(msg.sender) (l.77) still works from a stub-code account; no 1271 or pause."
  claims: "5a78b8b344666bf36ad5d0edd3ddaf96e9f413823b8de78901a0a30c3c665ab2"
related: []
---

## What happens

KIKI holders can delegate votes by signature; delegateBySig recovers the signer with ecrecover alone. Under EIP-8151 a holder whose account takes real code is not recovered and the signed call reverts; delegate called by the holder still works. The signed path is live today.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979#code) takes the signer from ecrecover, and rejects a zero result, a wrong nonce and an expired signature.
- [delegate](https://etherscan.io/address/0x82ca5fcd9ef2d6ceeb49a057bb11c3e091560979#code) lets the holder delegate by calling it directly.

## Reviewer notes

### Mechanism

ecrecover, nonce, expiry: the signed function's recovery and guards. live, stub, badsig, oldnonce, expired: the guards run at the block and the signer's account is never asked. direct, direct-call: the unsigned route works for an account holding a stub as code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: stub shows the call passes whatever the signer's account answers, so it is never asked.
- Ruled out: Direct route missing: direct-call passes from an account with a stub as code.
- Ruled out: Path closed: live passes at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
