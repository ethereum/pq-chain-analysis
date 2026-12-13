---
id: stayxtoken-1e5e19e0-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code would lose StayX Travel Coin's permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses permit; approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  name: StayXToken
  code: verified
  code_url: https://etherscan.io/address/0x1e5e19e0a3540cba66a62855aba671a425e59c42#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: born-before
  code: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  at: 23345226
  is: empty
  says: no code at the token's address at block 23,345,226
  for:
  - notes
- id: born
  code: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  at: 23345227
  is: contract
  bytes: 3792
  says: the token holds its 3,792 bytes of code from block 23,345,227
  for:
  - notes
- id: create-tx
  tx: '0x1139176febd627762807d1dbdc462ab490af9932d6681007ddc064b98c57419b'
  ok: true
  says: the deployment in block 23,345,227 minted the whole supply to the treasury 0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd
  for:
  - notes
- id: mint-src
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  line: 4151
  has: _mint(treasury, fixedSupply);
  says: the constructor mints the fixed supply once, to the treasury; it is the token's only call of _mint
  for:
  - what
- id: supply
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the supply is 10 billion STAYX (18 decimals) at the block
  for:
  - evidence-2
  - what
  - whose
- id: big-tx
  tx: '0x03c92a5059f2b8bc233c7e85c0949a09e29949a0fe9b0177d942ccbb3d7edb07'
  to: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  ok: true
  says: the treasury transferred 99.9% of the supply to 0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1
  for:
  - evidence-2
  - whose
- id: bal-big
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1'
  is: '9990000574029620000000000000'
  says: 0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1 holds 9990000574029620000000000000 base units of STAYX at the
    block
  for:
  - evidence-2
  - what
  - whose
- id: bal-sale
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98ffc6e3714593ee5e4ed8bca003feae649cc365'
  is: '9976487094221002105883780'
  says: 0x98ffc6e3714593ee5e4ed8bca003feae649cc365 holds 9976487094221002105883780 base units of STAYX at the block
  for:
  - whose
- id: bal-h1
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa'
  is: '11445989353051000000000'
  says: 0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa holds 11445989353051000000000 base units of STAYX at the block
  for:
  - notes
- id: bal-h2
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb'
  is: '11269711994487727488180'
  says: 0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb holds 11269711994487727488180 base units of STAYX at the block
  for:
  - notes
- id: bal-dep
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x17f71af3c467c70c13ad0b02ed79ce13ea711379'
  is: '223174802936800000000'
  says: 0x17f71af3c467c70c13ad0b02ed79ce13ea711379 holds 223174802936800000000 base units of STAYX at the block
  for:
  - notes
- id: bal-tr
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd'
  is: '8522366628040'
  says: 0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd holds 8522366628040 base units of STAYX at the block
  for:
  - notes
- id: code-big
  code: '0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1'
  is: empty
  says: '0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1 has no code at the block: a key-held account'
  for:
  - what
  - whose
- id: code-tr
  code: '0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd'
  is: empty
  says: '0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd has no code at the block: a key-held account'
  for:
  - notes
- id: code-dep
  code: '0x17f71af3c467c70c13ad0b02ed79ce13ea711379'
  is: empty
  says: '0x17f71af3c467c70c13ad0b02ed79ce13ea711379 has no code at the block: a key-held account'
  for:
  - notes
- id: code-h1
  code: '0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa'
  is: empty
  says: '0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa has no code at the block: a key-held account'
  for:
  - notes
- id: code-h2
  code: '0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb'
  is: empty
  says: '0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb has no code at the block: a key-held account'
  for:
  - notes
- id: pn-big
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: nonces(address)(uint256)
  args:
  - '0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1'
  is: '0'
  says: 0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1 has never used permit on this token
  for:
  - notes
- id: pn-sale
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: nonces(address)(uint256)
  args:
  - '0x98ffc6e3714593ee5e4ed8bca003feae649cc365'
  is: '0'
  says: 0x98ffc6e3714593ee5e4ed8bca003feae649cc365 has never used permit on this token
  for:
  - notes
- id: pn-tr
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: nonces(address)(uint256)
  args:
  - '0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd'
  is: '0'
  says: 0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd has never used permit on this token
  for:
  - notes
- id: pn-dep
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: nonces(address)(uint256)
  args:
  - '0x17f71af3c467c70c13ad0b02ed79ce13ea711379'
  is: '0'
  says: 0x17f71af3c467c70c13ad0b02ed79ce13ea711379 has never used permit on this token
  for:
  - notes
- id: pn-h1
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: nonces(address)(uint256)
  args:
  - '0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa'
  is: '0'
  says: 0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa has never used permit on this token
  for:
  - notes
- id: pn-h2
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: nonces(address)(uint256)
  args:
  - '0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb'
  is: '0'
  says: 0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb has never used permit on this token
  for:
  - notes
- id: sale-owner
  call: '0x98ffc6e3714593ee5e4ed8bca003feae649cc365'
  fn: owner()(address)
  is: '0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1'
  says: the StayX sale contract is owned by 0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1
  for:
  - evidence-2
  - what
  - whose
- id: sale-token
  call: '0x98ffc6e3714593ee5e4ed8bca003feae649cc365'
  fn: STAYX()(address)
  is: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  says: the sale contract sells this token
  for:
  - what
  - whose
- id: sale-treasury
  call: '0x98ffc6e3714593ee5e4ed8bca003feae649cc365'
  fn: TREASURY()(address)
  is: '0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd'
  says: the sale contract's treasury is the token's treasury
  for:
  - whose
- id: permit-src
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  lines:
  - 4099
  - 4104
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, refuses any address but the named holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-refuse
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  lines:
  - 4100
  - 4101
  has: revert ERC2612InvalidSigner(signer, owner);
  says: a recovered address other than the named holder reverts ERC2612InvalidSigner
  for:
  - what
- id: recover-src
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  lines:
  - 855
  - 857
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: the ecrecover builtin's zero result is marked an invalid signature
  for:
  - what
- id: throw-src
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  lines:
  - 879
  - 880
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature
  for:
  - what
- id: approve-src
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  lines:
  - 426
  - 428
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: race-src
  source: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  file: StayXToken.sol
  lines:
  - 4161
  - 4164
  has: if (current != 0 && value != 0) revert ApprovalRaceCondition();
  says: approve refuses to change one nonzero allowance to another
  for:
  - notes
- id: permit-ok
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  data: '0xd505accf000000000000000000000000817b1e2c23689fd5341575b5ed80412c49083d3d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001cbb2955d27cf4a76212a0a0e69fcac852fccb56b53df43f83c05960eb9d58e24b69c8db1cd6848409d041f6f5beebd4602c8a55c9e6bc278f3a1ed945b2401463'
  is: 0x
  says: a permit that a fresh key signed for its own address is accepted at the block
  for:
  - what
- id: permit-wrong
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  data: '0xd505accf0000000000000000000000003e99ab9c74beeab3ac4fcefe7835948727fd51b1000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001cbb2955d27cf4a76212a0a0e69fcac852fccb56b53df43f83c05960eb9d58e24b69c8db1cd6848409d041f6f5beebd4602c8a55c9e6bc278f3a1ed945b2401463'
  reverts_with: '0x4b800e46'
  says: the same signature naming another holder is refused with ERC2612InvalidSigner
  for:
  - evidence-1
- id: no1271
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001cbb2955d27cf4a76212a0a0e69fcac852fccb56b53df43f83c05960eb9d58e24b69c8db1cd6848409d041f6f5beebd4602c8a55c9e6bc278f3a1ed945b2401463'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a holder whose code returns the ERC-1271 magic value to every call is still refused: permit never asks
    it'
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x817b1e2c23689fd5341575b5ed80412c49083d3d'
  is: true
  says: an account sets an allowance by a direct call to approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: race
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x817b1e2c23689fd5341575b5ed80412c49083d3d'
  override:
    '0x1e5e19e0a3540cba66a62855aba671a425e59c42':
      stateDiff:
        '0xc4f354514ca17e734eee2667b166091b2da490e7ca853a6ccd49057c8ca4b9fe': '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: '0x52e85498'
  says: with an allowance of 5 already set, approve of 1,000 reverts ApprovalRaceCondition
  for:
  - action
- id: reset
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x817b1e2c23689fd5341575b5ed80412c49083d3d'
  override:
    '0x1e5e19e0a3540cba66a62855aba671a425e59c42':
      stateDiff:
        '0xc4f354514ca17e734eee2667b166091b2da490e7ca853a6ccd49057c8ca4b9fe': '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with an allowance of 5 already set, approve of 0 succeeds
  for:
  - action
- id: permit-over
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  data: '0xd505accf000000000000000000000000817b1e2c23689fd5341575b5ed80412c49083d3d000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000713fb2ff000000000000000000000000000000000000000000000000000000000000001cbb2955d27cf4a76212a0a0e69fcac852fccb56b53df43f83c05960eb9d58e24b69c8db1cd6848409d041f6f5beebd4602c8a55c9e6bc278f3a1ed945b2401463'
  override:
    '0x1e5e19e0a3540cba66a62855aba671a425e59c42':
      stateDiff:
        '0xc4f354514ca17e734eee2667b166091b2da490e7ca853a6ccd49057c8ca4b9fe': '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: 0x
  says: with an allowance of 5 already set, permit of 1,000 succeeds in one call
  for:
  - notes
- id: owner-none
  call: '0x1e5e19e0a3540cba66a62855aba671a425e59c42'
  fn: owner()(address)
  reverts: true
  says: the token has no owner function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: dep-n15
  code: '0x8654de7f0e9407f2e601becfe14657b6aa7a8d70'
  is: empty
  says: the address the deployer's transaction with nonce 15 would create holds no code
  for:
  - notes
- id: dep-n16
  code: '0xb44e65b18c51a50b48cfa6be4e1c0f61ec622409'
  is: empty
  says: the address the deployer's transaction with nonce 16 would create holds no code
  for:
  - notes
- id: dep-n17
  code: '0x2a3bb1bb4fe00d02bf03a58759afd7b72141d17f'
  is: empty
  says: the address the deployer's transaction with nonce 17 would create holds no code
  for:
  - notes
- id: dep-n18
  code: '0x82bb13c5105a79cf2e1d41c1b439ea54847abb29'
  is: empty
  says: the address the deployer's transaction with nonce 18 would create holds no code
  for:
  - notes
- id: dep-n19
  code: '0xbe2eed05200cb35dabc8d91886fee5984ffdb2a9'
  is: empty
  says: the address the deployer's transaction with nonce 19 would create holds no code
  for:
  - notes
- id: dep-n20
  code: '0xc0238ac67af76523dd95e44c37cb635905c113a6'
  is: empty
  says: the address the deployer's transaction with nonce 20 would create holds no code
  for:
  - notes
- id: dep-n21
  code: '0xdd37b7934e81a354bf300bd6487fa7f473ad67ac'
  is: empty
  says: the address the deployer's transaction with nonce 21 would create holds no code
  for:
  - notes
- id: dep-nonce
  nonce: '0x17f71af3c467c70c13ad0b02ed79ce13ea711379'
  is: 22
  says: the deployer has sent 22 transactions by the block
  for:
  - notes
- id: dep-nonce-born
  nonce: '0x17f71af3c467c70c13ad0b02ed79ce13ea711379'
  at: 23345227
  is: 15
  says: the deployer had sent 15 transactions after the deployment block, so the token came from its 15th (nonce
    14)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1e5e19e0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StayX Travel Coin (STAYX): permit is ECDSA only (no ERC-1271), compared with the named holder;
    approve stays open (zero first when changing a nonzero allowance). Live: a fresh-key permit is accepted. A key-held
    account holds 99.9% of the 10B supply and owns the sale contract (whose = operator); no holder ever used permit.
    LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks support live ECDSA-only permit, surviving approve with zero-reset, and holder facts; PQ-19 fits and no duplicate is filed."
  claims: "6f47e6b3d39ec6b0fdb64a254e333733366cf238aaa501ac2696ac90e74dc35c"
related: []
---

## What happens

StayX Travel Coin lets holders approve a spender by permit signature or by direct call. One key-held account, owner of the token's sale contract, holds 99.9% of the fixed supply. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps it.

## Evidence

- [permit](https://eth.blockscout.com/address/0x1e5e19e0a3540cba66a62855aba671a425e59c42?tab=contract) accepts only the named holder's ECDSA signature; approve sets an allowance by direct call.
- [A transfer](https://etherscan.io/tx/0x03c92a5059f2b8bc233c7e85c0949a09e29949a0fe9b0177d942ccbb3d7edb07) moved 99.9% of the supply from the treasury to the account that owns the sale contract.

## Reviewer notes

### Mechanism

permit rejects an expired deadline, hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover, reverts ERC2612InvalidSigner unless it is the named holder, then sets the allowance. No path asks the holder through ERC-1271. Under EIP-8151 a holder with real code recovers to zero and the library reverts ECDSAInvalidSignature; an EIP-7702 delegation still recovers. approve is overridden to revert ApprovalRaceCondition when one nonzero allowance is changed to another, so a holder without permit sets zero first and then the new amount, two direct calls; permit writes over a nonzero allowance in one call. The token was deployed at block 23,345,227; its constructor minted 10 billion STAYX to the treasury 0x6b63073e90cf70a9293f64dd4a5975a1af7d03cd, the only mint in the code, and the token has no owner. At the block six accounts hold the whole supply: 0x3e99ab9c74beeab3ac4fcefe7835948727fd51b1, a key-held account, about 9.99 billion; the StayX sale contract 0x98ffc6e3714593ee5e4ed8bca003feae649cc365, which it owns and whose treasury is the token's treasury, about 9.98 million; and the key-held accounts 0x5113b349e1e28bc69f6b328eeaa5b9a51915cdfa, 0x4594b0ab8a48b02ef20310f70fd0fe5efd8031eb, the deployer 0x17f71af3c467c70c13ad0b02ed79ce13ea711379 and the treasury the rest. None of the six has used permit. permit is live: a fresh key's permit passes at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: a holder whose code returns the magic value is still refused (no1271).
- Ruled out: another signed function: ERC20Permit.permit is the only caller of ECDSA.recover in the source (permit-src).
- Ruled out: a fixed gas amount: the library calls the ecrecover builtin, which forwards all gas (recover-src).
- Ruled out: an owner who could change the token: it has no owner function (owner-none) and its only mint is in the constructor (mint-src).
- Ruled out: a later deployment by the same deployer: none of the addresses its transactions with nonces 15 to 21 would create holds code (dep-n15 to dep-n21, dep-nonce, dep-nonce-born).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
