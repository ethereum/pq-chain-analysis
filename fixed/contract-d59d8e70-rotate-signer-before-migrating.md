---
id: contract-d59d8e70-rotate-signer-before-migrating
format: 2
title: Ship part and skin redemptions stop if the reward signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Redemptions work until the reward signer's account takes real code; the admin key can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  code: bytecode
  code_url: https://etherscan.io/address/0xd59d8e705243b090ec0d09edd514c58902e90366#code
  proxy_of: '0x92dd426f2fa88e67fed861442165129b0f67ba21'
  copies: 1
  upgradeable: 'yes'
  admin: '0x397fa89f81e85086576a7115586fcad0609a7d99'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the reward signer with setRewardSigner before that key's account moves to real code.
evidence_level: executed
checks:
- id: slot
  storage: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  slot: 160
  is: '0xcf681fc93d1aac9f83390cc0b677dea5dfc7182d'
  says: the proxy's storage slot 160 holds the reward signer 0xcf681fc9
  for:
  - evidence-2
  - what
- id: scode
  code: '0xcf681fc93d1aac9f83390cc0b677dea5dfc7182d'
  is: empty
  says: the reward signer's account has no code at the block
  for:
  - evidence-2
- id: ecdsa
  bytecode: '0x92dd426f2fa88e67fed861442165129b0f67ba21'
  has: 855afa1580156136f3573d6000803e3d6000fd5b5050604051601f19015160a0549092506001600160a01b0380841691161490506137535760405162461bcd
  says: the code calls ecrecover with all gas and compares the result with storage slot 160 (0xa0)
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x92dd426f2fa88e67fed861442165129b0f67ba21'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature call
  for:
  - evidence-1
  - what
- id: stub
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: redeemReward(address,bytes32,bytes32,uint8,bytes32,bytes32,bool)()
  args:
  - '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  - '0x6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  - '0x00000000000000000000000000000000000000000000000000000000000a5a5a'
  - 27
  - '0x710d3f49a9a5136c7ab4f5b2a9dff43c6c8e68adc82c804114a1485ca63a0094'
  - '0x07ad00271198deecb79d03947a4d1c2ff5945d0d992ac6ce1a03c60dda5dfb29'
  - true
  from: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  override:
    '0xd59d8e705243b090ec0d09edd514c58902e90366':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000a0': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: 'a signer contract that answers ERC-1271 is not asked: the redemption reverts'
  for:
  - evidence-1
  - what
- id: bad
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: redeemReward(address,bytes32,bytes32,uint8,bytes32,bytes32,bool)()
  args:
  - '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  - '0x6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  - '0x00000000000000000000000000000000000000000000000000000000000a5a5a'
  - 27
  - '0x710d3f49a9a5136c7ab4f5b2a9dff43c6c8e68adc82c804114a1485ca63a0094'
  - '0x07ad00271198deecb79d03947a4d1c2ff5945d0d992ac6ce1a03c60dda5dfb29'
  - true
  from: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  reverts_with: Invalid signature
  says: a redemption signed by another key reverts with Invalid signature
  for:
  - evidence-1
  - what
- id: swap
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: redeemReward(address,bytes32,bytes32,uint8,bytes32,bytes32,bool)()
  args:
  - '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  - '0x6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  - '0x00000000000000000000000000000000000000000000000000000000000a5a5a'
  - 27
  - '0x710d3f49a9a5136c7ab4f5b2a9dff43c6c8e68adc82c804114a1485ca63a0094'
  - '0x07ad00271198deecb79d03947a4d1c2ff5945d0d992ac6ce1a03c60dda5dfb29'
  - true
  from: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  override:
    '0xd59d8e705243b090ec0d09edd514c58902e90366':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000a0': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: []
  says: 'the same redemption succeeds when slot 160 holds the signing key: no other guard blocks it'
  for:
  - evidence-1
  - justification
  - what
- id: recip
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: redeemReward(address,bytes32,bytes32,uint8,bytes32,bytes32,bool)()
  args:
  - '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  - '0x6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  - '0x00000000000000000000000000000000000000000000000000000000000a5a5a'
  - 27
  - '0x710d3f49a9a5136c7ab4f5b2a9dff43c6c8e68adc82c804114a1485ca63a0094'
  - '0x07ad00271198deecb79d03947a4d1c2ff5945d0d992ac6ce1a03c60dda5dfb29'
  - true
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xd59d8e705243b090ec0d09edd514c58902e90366':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000a0': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Sender must be the recipient
  says: a valid redemption sent by an account other than the recipient reverts
  for:
  - notes
- id: bbad
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: batchRedeemAndEquip((uint256,bytes32,(bytes32,uint256,uint256),bytes32,uint8,bytes32,bytes32)[])()
  args:
  - - - 1
      - '0x6b2e581c58a25a60dae7befbf06ab28e1ba4548947433612e53b208792b01541'
      - - '0x0000000000000000000000000000000000000000000000000000000000000000'
        - 0
        - 0
      - '0x00000000000000000000000000000000000000000000000000000000000a5a5b'
      - 28
      - '0xedceab70fc90035d1ee7ab3c76c1842cfabd0113cca94063f18f412c17db1af8'
      - '0x3e44ff5b686fe9ef78a96839f377695ab36425db4c20dfb324b104a0b691470e'
  from: '0xfa18da7e2db0802312bf47ed927ccffeeba4036a'
  reverts_with: Invalid signature
  says: batchRedeemAndEquip by a ship holder reverts on a signature by another key
  for:
  - notes
- id: bok
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: batchRedeemAndEquip((uint256,bytes32,(bytes32,uint256,uint256),bytes32,uint8,bytes32,bytes32)[])()
  args:
  - - - 1
      - '0x6b2e581c58a25a60dae7befbf06ab28e1ba4548947433612e53b208792b01541'
      - - '0x0000000000000000000000000000000000000000000000000000000000000000'
        - 0
        - 0
      - '0x00000000000000000000000000000000000000000000000000000000000a5a5b'
      - 28
      - '0xedceab70fc90035d1ee7ab3c76c1842cfabd0113cca94063f18f412c17db1af8'
      - '0x3e44ff5b686fe9ef78a96839f377695ab36425db4c20dfb324b104a0b691470e'
  from: '0xfa18da7e2db0802312bf47ed927ccffeeba4036a'
  override:
    '0xd59d8e705243b090ec0d09edd514c58902e90366':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000a0': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: []
  says: batchRedeemAndEquip succeeds once slot 160 holds the signing key
  for:
  - what
- id: setfx
  call: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  data: '0x00000001'
  override:
    '0xfb56e62da422378e06e51c90c5243e57886f63ac':
      code: '0x610044610141610400396020610300610044610400600073d59d8e705243b090ec0d09edd514c58902e903665af15061030051610000526100e46101856104003960006103006100e4610400600073d59d8e705243b090ec0d09edd514c58902e903665af161002052610044610269610400396020610300610044610400600073d59d8e705243b090ec0d09edd514c58902e903665af15061030051610040526100246102ad610400396000610300610024610400600073d59d8e705243b090ec0d09edd514c58902e903665af1610060526100e46102d16104003960006103006100e4610400600073d59d8e705243b090ec0d09edd514c58902e903665af1610080526100446103b5610400396020610300610044610400600073d59d8e705243b090ec0d09edd514c58902e903665af150610300516100a0526100c06000f3466b1e97000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8db4043e1000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea800000000000000000000000000000000000000000000000000000000000a5a5a000000000000000000000000000000000000000000000000000000000000001b710d3f49a9a5136c7ab4f5b2a9dff43c6c8e68adc82c804114a1485ca63a009407ad00271198deecb79d03947a4d1c2ff5945d0d992ac6ce1a03c60dda5dfb290000000000000000000000000000000000000000000000000000000000000001466b1e97000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8c69d65d10000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdfdb4043e1000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea800000000000000000000000000000000000000000000000000000000000a5a5a000000000000000000000000000000000000000000000000000000000000001b710d3f49a9a5136c7ab4f5b2a9dff43c6c8e68adc82c804114a1485ca63a009407ad00271198deecb79d03947a4d1c2ff5945d0d992ac6ce1a03c60dda5dfb290000000000000000000000000000000000000000000000000000000000000001466b1e97000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'run as the admin: redeem fails, setRewardSigner succeeds, the redemption then passes and the part count
    goes 0 to 1'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setx
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: setRewardSigner(address)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: 'another account''s setRewardSigner call reverts: it lacks the admin role'
  for:
  - evidence-3
  - what
- id: role
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  is: true
  says: 0xfb56e62d holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dcode
  code: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  is: empty
  says: the admin account 0xfb56e62d has no code
  for:
  - evidence-3
- id: dnonce
  nonce: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  min: 94
  says: the admin account has sent at least 94 transactions
  for:
  - notes
- id: padmin
  call: '0x397fa89f81e85086576a7115586fcad0609a7d99'
  fn: owner()(address)
  is: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  says: 0xfb56e62d owns the proxy admin that can upgrade this proxy
  for:
  - evidence-3
- id: grant
  call: '0xfb56e62da422378e06e51c90c5243e57886f63ac'
  data: '0x00000001'
  override:
    '0xfb56e62da422378e06e51c90c5243e57886f63ac':
      code: '0x6100446100a6610400396020610300610044610400600073d59d8e705243b090ec0d09edd514c58902e903665af15061030051610000526100c46100ea6104003960006103006100c4610400600073d59d8e705243b090ec0d09edd514c58902e903665af1610020526100446101ae610400396020610300610044610400600073d59d8e705243b090ec0d09edd514c58902e903665af15061030051610040526100606000f3466b1e97000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8e1f0846e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac00000000000000000000000000000000000000000000000000000000000000016ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8466b1e97000000000000000000000000fb56e62da422378e06e51c90c5243e57886f63ac6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'run as the admin: batchGrantPart succeeds and the account''s part count goes 0 to 1 with no signature'
  for:
  - what
- id: grantx
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: batchGrantPart(address[],bytes32[])()
  args:
  - - '0x1111111111111111111111111111111111111111'
  - - '0x6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: is missing role
  says: 'another account''s batchGrantPart call reverts: it lacks the admin role'
  for:
  - what
- id: parts
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: getAllPartIds()(bytes32[])
  is:
  - '0x6ce2d99f78d47ad905c8c443cdef520359a759f86aa1c4c3576340b33aa5fea8'
  - '0x968ee5f77be6e5cfb83587374e404da7eb391629e5923d1f0515c3de8c99ac9b'
  - '0x6625b253a1a4e6a931f93ccc683e1429ec9d61276f7ffc6b586f8f41ca91f8bc'
  - '0xdbe7d3d39a4e2e2e1cc954248d51e17cac9996c5893041fcec23748b7c5f3824'
  - '0x2a2f50af46cb06686e17042b91985c635be659edb84f7ac343f857ec3e75b86c'
  - '0xa95e36c37cb02655334e953c44366852947262e66840445d0595c1179587b583'
  - '0xe64fc7b6f47f3a220ea92c3efe0a3df74d54863c211d409641c2677cb48bce03'
  - '0xd399e0696834258aa89fa6b873c88bb572852ace1fd79abf54be865ad30e051a'
  - '0xc1d2366b97662f99d06785a3f45307a5bc53f92b520312d7316c08e0e3afe2c0'
  - '0x66647cbe96716f48d0d774922eb125065524c0c04131c214765cc2e721dc794b'
  says: ten part ids exist at the block, so a part redemption has an item to give
  for:
  - what
- id: skins
  call: '0xd59d8e705243b090ec0d09edd514c58902e90366'
  fn: getAllSkinIds()(bytes32[])
  is:
  - '0x6b2e581c58a25a60dae7befbf06ab28e1ba4548947433612e53b208792b01541'
  - '0xa62d68b0fcd7e48ae839db0e40fe43998648af9a8567e6697c460d9cbe6df6a4'
  - '0x2cb07137f123bcceb57cfd0350bb476517f8e32afe8d682f48755e5602465d2b'
  - '0x7e5ca3b176e13f59286a3c284aff9ad0e9537c96bdf229a62e4cad815be504bd'
  - '0x5725eff0b5a34f254e5269f70a02a9d1fb7633ef4ebe7cc2f068222e086befc7'
  - '0x4fc0573b37692701b74804efeb7857e3e4229a92f92a68149782722b6f9e94b8'
  - '0x71eba746a16fdca6504ccf8c343e6b41a73c1b4ce95ea09d01e5b5cb99c9e5ff'
  - '0xa6bee329b2d4574fac1e4ea47ad1fbbfb0d9b3e6bd7d4a84d8b7c95cf197b668'
  - '0x66e8d0d4879eaf4c5363b8c4a49f8e3c520d8c274ce8f80baac45a3d0d1389f1'
  says: nine skin ids exist at the block, so a skin redemption has an item to give
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d59d8e70, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Slot 160 holds a no-code signer; simulated redeemReward and batchRedeemAndEquip fail on another key and pass once slot 160 holds it, so the path is live; setRewardSigner by the admin fixes it"
  claims: "3df53fb6b6737665956d08d78b4d0c92d491f8d48329175ed90a6ae23a7942b4"
related: []
---

## What happens

A caller redeems ship parts and skins only with an ECDSA signature from one stored reward signer; the path is open at the block. If that signer's account takes real code, redemptions fail until the admin key sets a new one; it can also grant items directly.

## Evidence

- The [code](https://etherscan.io/address/0x92dd426f2fa88e67fed861442165129b0f67ba21#code) compares the ecrecover result with the stored reward signer and asks no ERC-1271.
- The [reward signer](https://etherscan.io/address/0xcf681fc93d1aac9f83390cc0b677dea5dfc7182d) has no code; a simulated setRewardSigner by the admin key makes a new signer's redemption pass.
- The [admin key](https://etherscan.io/address/0xfb56e62da422378e06e51c90c5243e57886f63ac) holds the admin role and owns the proxy admin; another account's setRewardSigner reverts.

## Reviewer notes

### Mechanism

redeemReward (selector 0xdb4043e1) refuses a caller other than the recipient, recovers the signer with the ecrecover precompile forwarding all gas, and requires it to equal storage slot 160, which holds 0xcf681fc9. batchRedeemAndEquip checks the same slot. Simulated at the block: a redemption signed by another key reverts with Invalid signature, and succeeds once slot 160 holds that key, so no other guard closes the path; ten parts and nine skins exist. setRewardSigner and batchGrantPart need the default admin role, held by 0xfb56e62d, an account with no code that also owns the proxy admin: one key on every route. A helper run as that account shows setRewardSigner makes a new signer's redemption pass and batchGrantPart credits a part with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and a signer contract that answers it is refused.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas.
- Ruled out: an unset or migrated signer: slot 160 holds 0xcf681fc9, an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
