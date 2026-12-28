---
id: contract-2587cfa0-signer-upgrade-only
format: 2
title: Denver NFT signed mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  code: bytecode
  code_url: https://etherscan.io/address/0x2587cfa0265be7f4f6b77e04e74b972761d86338#code
  proxy_of: '0xa957b46e48c11f918a4925e3368186ffe2703eba'
  copies: 2
  family: f40d9ba360cb47751c4f0cf2b33f9571
  upgradeable: 'yes'
  admin: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to set a new signer before the signer key's account takes real code and signed mints reopen.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0xa957b46e48c11f918a4925e3368186ffe2703eba'
  has: 61012e60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661159a82846125d0565b73ffffffffffffffffffffffffffffffffffffffff16146115f057
  says: the signed mint loads the signer from slot 0x12e, recovers the signature and requires them equal (EQ, JUMPI)
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  slot: '0x12e'
  is: '0x0000000000000000000000005cc216e0be9a32cc324786a5557d79fa871dcd0c'
  says: the stored signer is 0x5cc216e0be9a32cc324786a5557d79fa871dcd0c
  for:
  - what
- id: init
  bytecode: '0xa957b46e48c11f918a4925e3368186ffe2703eba'
  has: 61013181905550826101328190555083610133819055508161012e
  says: initialize stores price, window end, mint count and then the signer slot 0x12e
  for:
  - action
  - justification
  - what
- id: reinit
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  fn: initialize(uint256,uint256,uint256,address)()
  args:
  - 1
  - 2
  - 3
  - '0x1111111111111111111111111111111111111111'
  from: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, even for the owner
  for:
  - action
  - justification
  - what
- id: end
  storage: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  slot: '0x132'
  is: '0x0000000000000000000000000000000000000000000000000000000063acd880'
  says: the mint window ends at 1672272000 (2022-12-29 00:00 UTC)
  for:
  - what
- id: time
  bytecode: '0xa957b46e48c11f918a4925e3368186ffe2703eba'
  has: 61013254421061258f57
  says: the mint routine continues only if block.timestamp < slot 0x132
  for:
  - evidence-1
  - justification
  - what
- id: sim-closed
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  data: '0x62c2b441000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000417c34b9bcf3768bfbf5d704b1860bd74433b84b8d02717fb2d59c473139cfc7ff3d11762b6063359258303a61d22c317ceb65581013ff1b91df9a167809af73b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x2587cfa0265be7f4f6b77e04e74b972761d86338':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000012e': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Minting is paused for today. Come back tomorrow.
  says: with a known key as signer, a validly signed mint passes the signature and reverts on the ended window
  for:
  - what
- id: sim-open
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  data: '0x62c2b441000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000417c34b9bcf3768bfbf5d704b1860bd74433b84b8d02717fb2d59c473139cfc7ff3d11762b6063359258303a61d22c317ceb65581013ff1b91df9a167809af73b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x2587cfa0265be7f4f6b77e04e74b972761d86338':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000012e': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
        '0x0000000000000000000000000000000000000000000000000000000000000132': '0x00000000000000000000000000000000000000000000000000000000ffffffff'
  is: 0x
  says: the same signed mint succeeds once the window end is moved to the future
  for:
  - what
- id: setter
  bytecode: '0xa957b46e48c11f918a4925e3368186ffe2703eba'
  has: 5b816101338190555080610132819055
  says: function 0x264a2f79 writes the mint count (slot 0x133) and the window end (slot 0x132)
  for:
  - what
- id: setter-owner
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  data: '0x264a2f79000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000ffffffff'
  from: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  is: 0x
  says: the owner can call 0x264a2f79 to reopen the window
  for:
  - what
- id: setter-other
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  data: '0x264a2f79000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000ffffffff'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can call 0x264a2f79
  for:
  - what
- id: owner
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  fn: owner()(address)
  is: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  says: the owner is 0x44e125bf2bb6236b7a4df57968088d8616f61c46
  for:
  - what
- id: owner-eoa
  code: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: pa-admin
  storage: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000024573c44467422ebf3b61292eccbdbcfe0aa57d4'
  says: the proxy's admin is the ProxyAdmin 0x24573c44467422ebf3b61292eccbdbcfe0aa57d4
  for:
  - action
- id: pa-owner
  call: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  fn: owner()(address)
  is: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  says: the ProxyAdmin, which can upgrade the proxy, is owned by the contract's owner
  for:
  - action
  - justification
- id: withdraw-owner
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  data: '0x31c91117'
  from: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  is: 0x
  says: the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: withdraw-other
  call: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  data: '0x31c91117'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw it
  for:
  - whose
- id: tx-mint
  tx: '0xd0676ba1db30769f78cb81d1f1319b15211d726b1ed0bd9b468669fc48175f01'
  to: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  ok: true
  says: a signed mint (selector 0x62c2b441) to this address succeeded at block 16,077,243 (2022-11-29)
  for:
  - evidence-2
  - what
- id: "who-sends"
  tx: "0xd0676ba1db30769f78cb81d1f1319b15211d726b1ed0bd9b468669fc48175f01"
  to: "0x2587cfa0265be7f4f6b77e04e74b972761d86338"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2587cfa0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card presents the signature as how this NFT mints, but anyone can mint without one
    at the 0.01 ETH list price (0xbc4d2797) and a stored minter (slot 0x12f) mints without one; it should say only
    signature-priced mints depend on the signer, and that all mints share the ended window. (the card was edited
    after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter objected (what-1 implied every mint needs a signature; list-price and minter mints need none);
    narrowed to signer-priced mints. Rest agreed: candidate INFORMATIONAL PQ-17, signer-upgrade-only, dormant.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover vs slot 0x12e (written only by initialize, which reverts); window ended 2022-12-29, owner can reopen via 0x264a2f79; sims confirm dormant."
  claims: "3776fd5465bdcfec55768e3254547090e95f8a6577ca5f58832abc5bbdce7032"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer read from slot 0x12e; window ended and the owner can reopen (checked); ProxyAdmin owner is the plain-account owner; only the mint stops, owner withdraws sales; INFORMATIONAL holds"
  claims: "0d4fe8cd7e95dd09205f034a6cf5d6b4a163837e29bbcadb2ae883f85681665b"
related: []
---

## What happens

This NFT accepts mints at a price one stored signer signs for; that signer is set at initialization and replaceable only by a proxy upgrade. Mints are dormant: their window ended on 2022-12-29, and the owner can reopen it. A signer with real code stops counting. Buyers cannot make it vouch.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0xa957b46e48c11f918a4925e3368186ffe2703eba#code) compares the recovered address with the stored signer, then checks the mint window.
- [A signed mint](https://etherscan.io/tx/0xd0676ba1db30769f78cb81d1f1319b15211d726b1ed0bd9b468669fc48175f01) succeeded on 2022-11-29.

## Reviewer notes

### Mechanism

Selector 0x62c2b441(price, nonce, sig) is payable: it requires msg.value == price and an unused nonce, hashes abi.encodePacked(price, nonce, msg.sender) with no prefix, recovers it with ecrecover (all gas forwarded) and requires the result to equal storage slot 0x12e (0x5cc216e0..., an account with no code and nonce 0). It then marks the nonce and mints through the internal routine at 0x2504, which requires slot 0x133 (mints left, 100) > 0 and block.timestamp < slot 0x132 (1672272000, 2022-12-29). Slot 0x12e is written only in initialize, which reverts as already initialized. Slots 0x132 and 0x133 are set by owner-only 0x264a2f79(count, end). mintWithEther (0.01 ETH) passes the same window; owner-only safeMint mints without a signature. The proxy is an OpenZeppelin transparent proxy whose ProxyAdmin is owned by the contract owner 0x44e125bf..., an account with no code. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the signed function calls only ecrecover and compares with the stored slot; it has no other external call before the comparison (bytecode at 0x1557-0x15b6).
- Ruled out: a setter for the signer: the only write of slot 0x12e is in initialize, and initialize reverts at the block (already initialized).
- Ruled out: closed for good: the owner can reopen the window with 0x264a2f79 (a call from the owner succeeds), and a simulation with a reopened window and a known signer mints.
- Ruled out: a rated issue: the recovery forwards all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: the other address with the same code (the family has 2): not read here; this card is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
