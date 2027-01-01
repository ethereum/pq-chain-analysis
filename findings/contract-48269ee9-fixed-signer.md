---
id: contract-48269ee9-fixed-signer
format: 2
title: Jubjub Bird mint permits stop if the signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is locked after launch, so moving its account to real code stops permits; it is a migration
  notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  code: bytecode
  code_url: https://etherscan.io/address/0x48269ee92a420fb1ba3db94a1593c233fa33068e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new minter with a new signer before the signer account takes real code; the signer setter is locked
  after launch.
evidence_level: bytecode
checks:
- id: poolcount
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  fn: poolCount()(uint256)
  is: 2
  says: the contract lists two collections
  for:
  - notes
- id: pool0
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  fn: pools(uint256)(address)
  args:
  - 0
  is: '0x9b8567c7a5ea98db6330be5945e8d14abba25758'
  says: pools(0) is the first Jubjub Bird collection
  for:
  - what
- id: pool1
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  fn: pools(uint256)(address)
  args:
  - 1
  is: '0xd4adb555b62dd50eb74be7650129f5c7e010e83e'
  says: pools(1) is the second Jubjub Bird collection
  for:
  - what
- id: signer0
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  data: '0xe63ab7860000000000000000000000009b8567c7a5ea98db6330be5945e8d14abba25758'
  is: '0x000000000000000000000000e9efb61880afa276f1e4aa8b7cb245673fca43c4'
  says: signerOf(pool0) returns the stored signer 0xe9efb6...
  for:
  - evidence-1
  - what
- id: signer1
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  data: '0xe63ab786000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e'
  is: '0x000000000000000000000000e9efb61880afa276f1e4aa8b7cb245673fca43c4'
  says: signerOf(pool1) returns the stored signer 0xe9efb6...
  for:
  - evidence-1
  - what
- id: slot12p0
  storage: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  slot: '0x06c0c206083afc897abb5ea1a835f6baab4557ef7a12de6ee6f0d1cf832cb60e'
  is: '0x000000000000000000000000e9efb61880afa276f1e4aa8b7cb245673fca43c4'
  says: mapping slot 12 for the first collection holds the signer
  for:
  - what
- id: slot12p1
  storage: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  slot: '0xf5ec445a7f8b26a66d8030c3abf53eef1a0a1b9a569682fd13f2c6c42be77866'
  is: '0x000000000000000000000000e9efb61880afa276f1e4aa8b7cb245673fca43c4'
  says: mapping slot 12 for the second collection holds the signer
  for:
  - what
- id: ecrecover
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 6080610100519160015afa
  says: the permit function forwards all gas to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: slot12read
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 600c60205291516040902054
  says: the permit function reads mapping slot 12
  for:
  - evidence-1
  - what
- id: digest
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 600d6020526040610100512086610100515260205260406101005120600160ff19825416179055
  says: the permit function sets a used bit in the slot 13 mapping
  for:
  - notes
- id: target
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 63a7c0d4eb
  says: the permit path calls a contract with selector 0xa7c0d4eb
  for:
  - what
- id: permit-sel
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 63586c37c0
  says: selector 0x586c37c0 is in the runtime code
  for:
  - notes
- id: invalid-sig
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 638baa579f
  says: the InvalidSignature selector is in the runtime code
  for:
  - notes
- id: invalid-permit
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 63edd2b25b
  says: the InvalidMintPermit selector is in the runtime code
  for:
  - evidence-1
- id: setter-sel
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 63c55a59f6
  says: selector 0xc55a59f6 is in the runtime code
  for:
  - notes
- id: setter-write
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 5f818152600c6020526040812080546001600160a01b03191684179055
  says: the setter writes mapping slot 12
  for:
  - what
- id: no-erc1271
  bytecode: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  has: 1626ba7e
  absent: true
  says: the runtime has no ERC-1271 selector
  for:
  - notes
- id: permit-dummy
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  data: '0x586c37c0000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000003e000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xedd2b25b'
  says: a dummy 65-byte signature is rejected with InvalidMintPermit
  for:
  - evidence-1
  - what
- id: launch0
  storage: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  slot: '0xc2bcaedaa0c06961e5cfe8d3890a42fad27ba91c7a709bbad074b68b1fa7f8bf'
  is: '0x0000000000000000000001000000000000000000000000000000000000000000'
  says: the first collection record has the launch-locked bit set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: launch1
  storage: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  slot: '0x03da30a3520755f45f8ef5f5e630174457d54f0bdba39bfea166bfe7bd89022f'
  is: '0x0000000000000000000001010000000000000000000000000000000000000000'
  says: the second collection record has the launch-locked bit set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock0
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  data: '0xc55a59f60000000000000000000000009b8567c7a5ea98db6330be5945e8d14abba25758000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x06831d479025952119852276346644d07749ddd7'
  reverts_with: '0x32da8005'
  says: the signer setter reverts LaunchLocked for the first collection
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock1
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  data: '0xc55a59f6000000000000000000000000d4adb555b62dd50eb74be7650129f5c7e010e83e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x06831d479025952119852276346644d07749ddd7'
  reverts_with: '0x32da8005'
  says: the signer setter reverts LaunchLocked for the second collection
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notcreator
  call: '0x48269ee92a420fb1ba3db94a1593c233fa33068e'
  data: '0xc55a59f60000000000000000000000009b8567c7a5ea98db6330be5945e8d14abba25758000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x93687c0b'
  says: a caller other than the issuer gets NotCreator
  for:
  - notes
- id: impl-no-target
  bytecode: '0xbe6247ccd033632051f768fb645cbdbe9169ebfb'
  has: a7c0d4eb
  absent: true
  says: the collection implementation has no selector 0xa7c0d4eb
  for:
  - evidence-3
  - what
- id: collection-reverts
  call: '0xd4adb555b62dd50eb74be7650129f5c7e010e83e'
  data: '0xa7c0d4eb'
  reverts: true
  says: the collection reverts a call with selector 0xa7c0d4eb
  for:
  - evidence-3
  - what
- id: beacon-impl
  call: '0x9f1b1be4959de5c9b232372f46ad347a20c1d01e'
  fn: implementation()(address)
  is: '0xbe6247ccd033632051f768fb645cbdbe9169ebfb'
  says: the collection beacon points to that implementation
  for:
  - evidence-3
  - what
- id: beacon-slot
  storage: '0xd4adb555b62dd50eb74be7650129f5c7e010e83e'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x9f1b1be4959de5c9b232372f46ad347a20c1d01e'
  says: the second collection's beacon slot holds the beacon
  for:
  - what
- id: beacon-owner
  call: '0x9f1b1be4959de5c9b232372f46ad347a20c1d01e'
  fn: owner()(address)
  is: '0xe9800c616e813a259710d383464e06a608d28be7'
  says: the beacon owner is 0xe9800c...
  for:
  - notes
- id: beacon-owner-code
  code: '0xe9800c616e813a259710d383464e06a608d28be7'
  is: empty
  says: the beacon owner is an EOA, not a contract
  for:
  - notes
- id: beacon-owner-nonce
  nonce: '0xe9800c616e813a259710d383464e06a608d28be7'
  min: 1
  says: the beacon owner has sent transactions
  for:
  - notes
- id: beacon-upgrade
  bytecode: '0x9f1b1be4959de5c9b232372f46ad347a20c1d01e'
  has: 633659cfe6
  says: the beacon has an upgradeTo(address) selector
  for:
  - notes
- id: eip8151
  ref: https://raw.githubusercontent.com/ethereum/EIPs/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 rejects real code and keeps EIP-7702 delegations
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe9efb61880afa276f1e4aa8b7cb245673fca43c4'
  is: empty
  says: the signer is an EOA with no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xe9efb61880afa276f1e4aa8b7cb245673fca43c4'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: collection-minter
  call: '0xd4adb555b62dd50eb74be7650129f5c7e010e83e'
  fn: minter()(address)
  is: '0xc08233547177a2a5617da4e6e52d99b78b856c63'
  says: the collection's minter is another contract 0xc082...
  for:
  - notes
- id: collection-sealed
  call: '0xd4adb555b62dd50eb74be7650129f5c7e010e83e'
  fn: collectionSealed()(bool)
  is: true
  says: the collection is sealed
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48269ee9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Jubjub Bird mint permit verifier: selector 0x586c37c0 recovers an ECDSA signature with ecrecover
    (all gas) and requires the per-collection signer at mapping slot 12 (0xe9efb6… for both pools); the signer setter
    0xc55a59f6 reverts LaunchLocked on both launched collections, so the signer is fixed, and there is no ERC-1271
    path. Users submit the permits and cannot make the signer vouch (unfixed third-party, INFORMATIONAL as a migration
    notice, impact liveness). The signed path is dormant today: the collection implementation 0xBE62… lacks the
    called selector 0xa7c0d4eb (pool0''s sale is also closed), but the collection beacon is upgradeable by a live
    EOA owner and the collections'' minter is another contract with the same pools and signer, so the path is not
    closed for good. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selector 0x586c37c0 recovers an ECDSA signature with ecrecover and requires the per-collection signer in mapping slot 12 (LaunchLocked; no ERC-1271); users submit permits and cannot make the signer vouch (third-party)."
  claims: "89143a42c8591910173384c5f8a207e3a4914ec998212f04271206ea5decd2f4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both collections' signer sits in slot 12 and the setter reverts LaunchLocked; the called function is missing in the collection, whose beacon owner is live, so the path is dormant."
  claims: "dede8574d975ee60e6bd84d5751d842f18c458d00d767ec2e64867926c48f094"
related: []
---

## What happens

Permits use ecrecover with a per-collection signer. Both collections are launched; LaunchLocked locks the signer. Users submit permits, so the signer cannot vouch. If the signer takes real code, permits stop. The collection lacks the called function; one sale is closed and the path reverts.

## Evidence

- Selector 0x586c37c0 forwards all gas to ecrecover and compares the recovered address with the signer in mapping slot 12; a dummy signature reverts InvalidMintPermit. [code](https://etherscan.io/address/0x48269ee92a420fb1ba3db94a1593c233fa33068e#code)
- The signer setter 0xc55a59f6 reverts LaunchLocked for both collections; the launch-locked bit is set in each record. [code](https://etherscan.io/address/0x48269ee92a420fb1ba3db94a1593c233fa33068e#code)
- EIP-8151 rejects ecrecover for accounts with real code, not EIP-7702 delegations; the collection implementation lacks selector 0xa7c0d4eb, so its call reverts. [EIP-8151](https://raw.githubusercontent.com/ethereum/EIPs/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) [implementation](https://etherscan.io/address/0xBE6247CcD033632051F768FB645cBDBe9169ebfb#code)

## Reviewer notes

### Mechanism

0x586c37c0 decodes (address collection, uint256, bytes, bytes, uint256, uint64 deadline, bytes signature). It locks reentrancy at slot 11, reads the signer from mapping slot 12 (keccak(collection . 12)), checks signer, deadline, used slot 13 and v/s, then STATICCALLs ecrecover (address 1) with GAS. Zero recovery reverts InvalidSignature (0x8baa579f); mismatch reverts InvalidMintPermit (0xedd2b25b). On a match it sets the used bit in mapping slot 13 and calls helper 0x2dd1, which reads the record at keccak(collection . 6), checks launch-locked bit 0xa8, sale-open bit 0xa0, start time struct+3 and cap struct+5, then CALLs the collection with selector 0xa7c0d4eb and emits LOG4. Setter 0xc55a59f6(collection, newSigner) reads issuer() via 0x1d143848, requires CALLER == issuer (else NotCreator 0x93687c0b), reads struct+4 and reverts LaunchLocked (0x32da8005) when bit 0xa8 is set, then writes mapping slot 12. Both pools (0,1) are the two Jubjub collections; both have bit 0xa8 set and signer 0xe9efb6...; pool0 also has sale-open bit 0xa0 clear. The collection implementation 0xBE62... lacks 0xa7c0d4eb, so the permit path reverts today; the beacon 0x9f1b... is upgradeable by owner 0xE9800c... (EOA, nonce 18). The collections' minter() is 0xc082... (a newer deployment with the same pools and signer) and collectionSealed() is true, so setMinter is blocked. The signer is an EOA with nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the runtime contains none of 0x1626ba7e, 0x0b135d3f or 0x20c13b0b; 0x586c37c0 only STATICCALLs the ecrecover precompile.
- Ruled out: Fixed gas: the ecrecover call forwards all gas (GAS then STATICCALL), so a fixed 3,000 gas check does not apply.
- Ruled out: Signer state: mapping slot 12 is 0xe9efb6... for both pools; the signer has no code and nonce 0.
- Ruled out: Setter: 0xc55a59f6 reverts LaunchLocked for a new signer on both pools and NotCreator for other callers; the same signer returns early. The only write of mapping slot 12 in the runtime is in this setter's helper.
- Ruled out: Current path: the collections' implementation 0xBE62... lacks 0xa7c0d4eb and a call to the collection with it reverts; pool0's sale-open bit 0xa0 is clear (SaleClosed), pool1's is set.
- Ruled out: Not closed for good: the collection beacon 0x9f1b... has upgradeTo and a live EOA owner 0xE9800c... (nonce 18); the old contract is dormant, not removed.
- Ruled out: The collections' minter() is 0xc082..., a newer deployment with the same pools and signer; collectionSealed() is true, so setMinter is blocked.
- Ruled out: Not a proxy: no DELEGATECALL and no proxy slots (dossier facts); no upgrade selector.
- Ruled out: No replay or scan data in the dossier; no real transaction to cite.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
