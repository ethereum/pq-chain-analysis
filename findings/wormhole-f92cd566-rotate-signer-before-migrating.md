---
id: wormhole-f92cd566-rotate-signer-before-migrating
format: 2
title: 'Wormhole Solana bridge users lose payouts if guardians'' accounts take code'
status: confirmed
severity: CRITICAL
justification: Users submit guardian signatures; guardians with code cannot vouch there, and only guardians change the set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  name: Wormhole
  code: verified
  code_url: https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 415737
  whose: users
  basis: held
activity:
  txs_90d: 31
impact: funds-locked
unfixed: third-party
action: Install a new guardian set, signed by 13 guardians, before any takes real code; set 1 expires a day later,
  so re-sign its pending messages.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 142
  has: require(ecrecover(parsed_vaa.hash, v, r, s) == guardian_set.keys[index], "VAA signature invalid");
  says: each signature is recovered with ecrecover and must give the guardian at its index; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 130
  has: require(((guardian_set.keys.length * 10 / 3) * 2) / 10 + 1 <= len_signers, "no quorum");
  says: 'a message needs signatures from ((n*10/3)*2)/10+1 guardians: 13 of 19'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: expiry
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 126
  - 128
  has: guardian_set.expiration_time == 0 || guardian_set.expiration_time > block.timestamp
  says: a replaced guardian set stops counting once its expiration time passes
  for:
  - action
  - evidence-2
- id: submit
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 89
  - 105
  has: ParsedVAA memory parsed_vaa = parseAndVerifyVAA(vaa);
  says: submitVAA runs a guardian-set change or a transfer only after the guardian signatures pass
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 94
  - 96
  has: require(parsed_vaa.guardian_set_index == guardian_set_index, "only the current guardian set can change the
    guardian set");
  says: a guardian-set change must be signed by the current set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 149
  - 168
  has: guardian_sets[old_guardian_set_index].expiration_time = uint32(block.timestamp) + guardian_set_expirity;
  says: vaaUpdateGuardianSet installs the new set and gives the old one an expiration time
  for:
  - action
  - evidence-2
  - justification
- id: payout
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 208
  has: IERC20(token_address).safeTransfer(target_address, amount);
  says: a transfer message pays out locked Ethereum tokens
  for:
  - what
- id: lock
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 252
  has: IERC20(asset).safeTransferFrom(msg.sender, address(this), amount);
  says: lockAssets takes the caller's tokens into the bridge
  for:
  - evidence-3
  - whose
- id: noowner
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 15
  has: contract Wormhole is ReentrancyGuard {
  says: the bridge inherits no owner or admin role
  for:
  - what
- id: solana
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 305
  has: please use lockETH to transfer ETH to Solana
  says: the bridge names Solana as its other side
  for:
  - what
- id: idx
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: guardian_set_index()(uint32)
  is: '1'
  says: the current guardian set is set 1
  for:
  - notes
- id: set1
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '1'
  is:
  - - '0x187727cdd17c8142fe9b29a066f577548423af0e'
    - '0xe4276d2ef965b37a492c5f0f85e9a558f82895bd'
    - '0x854e8be1ee471e70a152b3fbb093057efbb9e20f'
    - '0x43f98818f1f0e93a921c2a74ed868213946a3580'
    - '0x79071c82011b4a542c7d67f290ef4181ce6b2b0f'
    - '0x7580aa7e036dc199bf0e152c71004716ae0aa747'
    - '0xe7af00e4b5f69b8e8e49adbe7b1a2b6bdd81f346'
    - '0xc155a290149bb2f58332aba8dc31217df483501e'
    - '0xf73c0e6f9a242b3564f9e65fbd94fcbc332a0deb'
    - '0x1fca1307c7beef596f209cf393f3d50d41e4a0f9'
    - '0xf51a742452e9c2b4bd131a934c10f97b80455669'
    - '0xe0718fca4dc271f4ef43ff624a6b730a339ef104'
    - '0x1bb88a04dda307bc4f5e97c4856c068d1a4182a8'
    - '0x5cf8ca288d9077160ff9d6583b63aa20eff40b7d'
    - '0xde2e046412ebcc6563831aa7a9b2104e0c58b351'
    - '0x4ed7abb1408f91058bfedac3caecb03f8ec22c1b'
    - '0xe3727bbc8342f631ec9a20d8a6fb44fe97c6dfcd'
    - '0x9f09c8e49757486e98887b49373620290d963729'
    - '0xe263fdfedf000121046578253312861e83f28bd5'
  - '0'
  says: set 1 has 19 guardians and no expiration time
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set0
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '0'
  is:
  - - '0x7580aa7e036dc199bf0e152c71004716ae0aa747'
  - '1612396463'
  says: set 0 expired at timestamp 1612396463, before the block (timestamp 1794969479)
  for:
  - notes
- id: direct
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  data: '0x3bc0aee60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c0100000001000000000010000000000000000000000000000000000000000000'
  from: '0x187727cdd17c8142fe9b29a066f577548423af0e'
  reverts_with: no quorum
  says: a guardian calling submitVAA without signatures is refused
  for:
  - evidence-1
  - what
- id: slot
  storage: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: the bridge is not a proxy'
  for:
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf92cd566ea4864356c5491c177a430c222d7e678'
  is: '217227939'
  says: the bridge holds 2.17227939 WBTC
  for:
  - evidence-3
  - whose
- id: last
  tx: '0x76744f27958864c9955c95fe81461f1d8f5d3cef4dd25362bae45afd1450fb79'
  to: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  ok: true
  says: a submitVAA in block 26,259,430 succeeded
  for:
  - evidence-3
- id: locktx
  tx: '0xa653c1f57fc461f822e49fb36ec0f11d4fb78dcbc2332121a707d3bbf6564533'
  to: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  ok: true
  says: a lockAssets call in block 26,335,260 succeeded
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: c1
  code: '0x187727cdd17c8142fe9b29a066f577548423af0e'
  is: empty
  says: guardian 0x187727cdd17c8142fe9b29a066f577548423af0e has no code
  for:
  - evidence-1
  - justification
- id: n1
  nonce: '0x187727cdd17c8142fe9b29a066f577548423af0e'
  is: 0
  says: guardian 0x187727cdd17c8142fe9b29a066f577548423af0e has nonce 0
  for:
  - notes
- id: c2
  code: '0xe4276d2ef965b37a492c5f0f85e9a558f82895bd'
  is: empty
  says: guardian 0xe4276d2ef965b37a492c5f0f85e9a558f82895bd has no code
  for:
  - evidence-1
  - justification
- id: n2
  nonce: '0xe4276d2ef965b37a492c5f0f85e9a558f82895bd'
  is: 0
  says: guardian 0xe4276d2ef965b37a492c5f0f85e9a558f82895bd has nonce 0
  for:
  - notes
- id: c3
  code: '0x854e8be1ee471e70a152b3fbb093057efbb9e20f'
  is: empty
  says: guardian 0x854e8be1ee471e70a152b3fbb093057efbb9e20f has no code
  for:
  - evidence-1
  - justification
- id: n3
  nonce: '0x854e8be1ee471e70a152b3fbb093057efbb9e20f'
  is: 0
  says: guardian 0x854e8be1ee471e70a152b3fbb093057efbb9e20f has nonce 0
  for:
  - notes
- id: c4
  code: '0x43f98818f1f0e93a921c2a74ed868213946a3580'
  is: empty
  says: guardian 0x43f98818f1f0e93a921c2a74ed868213946a3580 has no code
  for:
  - evidence-1
  - justification
- id: n4
  nonce: '0x43f98818f1f0e93a921c2a74ed868213946a3580'
  is: 0
  says: guardian 0x43f98818f1f0e93a921c2a74ed868213946a3580 has nonce 0
  for:
  - notes
- id: c5
  code: '0x79071c82011b4a542c7d67f290ef4181ce6b2b0f'
  is: empty
  says: guardian 0x79071c82011b4a542c7d67f290ef4181ce6b2b0f has no code
  for:
  - evidence-1
  - justification
- id: n5
  nonce: '0x79071c82011b4a542c7d67f290ef4181ce6b2b0f'
  is: 0
  says: guardian 0x79071c82011b4a542c7d67f290ef4181ce6b2b0f has nonce 0
  for:
  - notes
- id: c6
  code: '0x7580aa7e036dc199bf0e152c71004716ae0aa747'
  is: empty
  says: guardian 0x7580aa7e036dc199bf0e152c71004716ae0aa747 has no code
  for:
  - evidence-1
  - justification
- id: n6
  nonce: '0x7580aa7e036dc199bf0e152c71004716ae0aa747'
  is: 0
  says: guardian 0x7580aa7e036dc199bf0e152c71004716ae0aa747 has nonce 0
  for:
  - notes
- id: c7
  code: '0xe7af00e4b5f69b8e8e49adbe7b1a2b6bdd81f346'
  is: empty
  says: guardian 0xe7af00e4b5f69b8e8e49adbe7b1a2b6bdd81f346 has no code
  for:
  - evidence-1
  - justification
- id: n7
  nonce: '0xe7af00e4b5f69b8e8e49adbe7b1a2b6bdd81f346'
  is: 0
  says: guardian 0xe7af00e4b5f69b8e8e49adbe7b1a2b6bdd81f346 has nonce 0
  for:
  - notes
- id: c8
  code: '0xc155a290149bb2f58332aba8dc31217df483501e'
  is: empty
  says: guardian 0xc155a290149bb2f58332aba8dc31217df483501e has no code
  for:
  - evidence-1
  - justification
- id: n8
  nonce: '0xc155a290149bb2f58332aba8dc31217df483501e'
  is: 0
  says: guardian 0xc155a290149bb2f58332aba8dc31217df483501e has nonce 0
  for:
  - notes
- id: c9
  code: '0xf73c0e6f9a242b3564f9e65fbd94fcbc332a0deb'
  is: empty
  says: guardian 0xf73c0e6f9a242b3564f9e65fbd94fcbc332a0deb has no code
  for:
  - evidence-1
  - justification
- id: n9
  nonce: '0xf73c0e6f9a242b3564f9e65fbd94fcbc332a0deb'
  is: 0
  says: guardian 0xf73c0e6f9a242b3564f9e65fbd94fcbc332a0deb has nonce 0
  for:
  - notes
- id: c10
  code: '0x1fca1307c7beef596f209cf393f3d50d41e4a0f9'
  is: empty
  says: guardian 0x1fca1307c7beef596f209cf393f3d50d41e4a0f9 has no code
  for:
  - evidence-1
  - justification
- id: n10
  nonce: '0x1fca1307c7beef596f209cf393f3d50d41e4a0f9'
  is: 0
  says: guardian 0x1fca1307c7beef596f209cf393f3d50d41e4a0f9 has nonce 0
  for:
  - notes
- id: c11
  code: '0xf51a742452e9c2b4bd131a934c10f97b80455669'
  is: empty
  says: guardian 0xf51a742452e9c2b4bd131a934c10f97b80455669 has no code
  for:
  - evidence-1
  - justification
- id: n11
  nonce: '0xf51a742452e9c2b4bd131a934c10f97b80455669'
  is: 0
  says: guardian 0xf51a742452e9c2b4bd131a934c10f97b80455669 has nonce 0
  for:
  - notes
- id: c12
  code: '0xe0718fca4dc271f4ef43ff624a6b730a339ef104'
  is: empty
  says: guardian 0xe0718fca4dc271f4ef43ff624a6b730a339ef104 has no code
  for:
  - evidence-1
  - justification
- id: n12
  nonce: '0xe0718fca4dc271f4ef43ff624a6b730a339ef104'
  is: 0
  says: guardian 0xe0718fca4dc271f4ef43ff624a6b730a339ef104 has nonce 0
  for:
  - notes
- id: c13
  code: '0x1bb88a04dda307bc4f5e97c4856c068d1a4182a8'
  is: empty
  says: guardian 0x1bb88a04dda307bc4f5e97c4856c068d1a4182a8 has no code
  for:
  - evidence-1
  - justification
- id: n13
  nonce: '0x1bb88a04dda307bc4f5e97c4856c068d1a4182a8'
  is: 0
  says: guardian 0x1bb88a04dda307bc4f5e97c4856c068d1a4182a8 has nonce 0
  for:
  - notes
- id: c14
  code: '0x5cf8ca288d9077160ff9d6583b63aa20eff40b7d'
  is: empty
  says: guardian 0x5cf8ca288d9077160ff9d6583b63aa20eff40b7d has no code
  for:
  - evidence-1
  - justification
- id: n14
  nonce: '0x5cf8ca288d9077160ff9d6583b63aa20eff40b7d'
  is: 0
  says: guardian 0x5cf8ca288d9077160ff9d6583b63aa20eff40b7d has nonce 0
  for:
  - notes
- id: c15
  code: '0xde2e046412ebcc6563831aa7a9b2104e0c58b351'
  is: empty
  says: guardian 0xde2e046412ebcc6563831aa7a9b2104e0c58b351 has no code
  for:
  - evidence-1
  - justification
- id: n15
  nonce: '0xde2e046412ebcc6563831aa7a9b2104e0c58b351'
  is: 0
  says: guardian 0xde2e046412ebcc6563831aa7a9b2104e0c58b351 has nonce 0
  for:
  - notes
- id: c16
  code: '0x4ed7abb1408f91058bfedac3caecb03f8ec22c1b'
  is: empty
  says: guardian 0x4ed7abb1408f91058bfedac3caecb03f8ec22c1b has no code
  for:
  - evidence-1
  - justification
- id: n16
  nonce: '0x4ed7abb1408f91058bfedac3caecb03f8ec22c1b'
  is: 0
  says: guardian 0x4ed7abb1408f91058bfedac3caecb03f8ec22c1b has nonce 0
  for:
  - notes
- id: c17
  code: '0xe3727bbc8342f631ec9a20d8a6fb44fe97c6dfcd'
  is: empty
  says: guardian 0xe3727bbc8342f631ec9a20d8a6fb44fe97c6dfcd has no code
  for:
  - evidence-1
  - justification
- id: n17
  nonce: '0xe3727bbc8342f631ec9a20d8a6fb44fe97c6dfcd'
  is: 0
  says: guardian 0xe3727bbc8342f631ec9a20d8a6fb44fe97c6dfcd has nonce 0
  for:
  - notes
- id: c18
  code: '0x9f09c8e49757486e98887b49373620290d963729'
  is: empty
  says: guardian 0x9f09c8e49757486e98887b49373620290d963729 has no code
  for:
  - evidence-1
  - justification
- id: n18
  nonce: '0x9f09c8e49757486e98887b49373620290d963729'
  is: 0
  says: guardian 0x9f09c8e49757486e98887b49373620290d963729 has nonce 0
  for:
  - notes
- id: c19
  code: '0xe263fdfedf000121046578253312861e83f28bd5'
  is: empty
  says: guardian 0xe263fdfedf000121046578253312861e83f28bd5 has no code
  for:
  - evidence-1
  - justification
- id: n19
  nonce: '0xe263fdfedf000121046578253312861e83f28bd5'
  is: 0
  says: guardian 0xe263fdfedf000121046578253312861e83f28bd5 has nonce 0
  for:
  - notes
- id: hash
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 122
  - 124
  has: parsed_vaa.hash = keccak256(vaa.slice(offset, vaa.length - offset));
  says: the message hash covers the body after the signatures, and a consumed body is refused
  for:
  - action
  - what
- id: consume
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 104
  has: consumedVAAs[parsed_vaa.hash] = true;
  says: a body is marked consumed only after its message passes
  for:
  - what
- id: incoming
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  lines:
  - 183
  - 198
  has: require(target_chain == CHAIN_ID, "transfer must be incoming");
  says: a transfer message is for a transfer from another chain to Ethereum; a token from another chain is minted
    as a wrapped asset
  for:
  - notes
- id: used21
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: consumedVAAs(bytes32)(bool)
  args:
  - '0xa36bb05cef1d051fc5993050b1adbc1448d18419a9570d309c1bebb1ce335fa6'
  is: true
  says: the body redeemed in block 26,259,428, whose first four bytes are timestamp 0x603b46d4 (2021-02-28), is
    consumed
  for:
  - notes
- id: used22
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: consumedVAAs(bytes32)(bool)
  args:
  - '0xe9582e8b7869d8b3b1d6a1aa9b21fa1f3cc3169d3a9383ac2c31a6becfd91275'
  is: true
  says: the body redeemed in block 26,259,430, whose first four bytes are timestamp 0x624c8888 (2022-04-05), is
    consumed
  for:
  - notes
- id: last21
  tx: '0x76be2564fd2336a0f216b69b8a4c90cbdae3fe3c91c8e5393a8dfcd5ee1b4195'
  to: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  ok: true
  says: a submitVAA in block 26,259,428 succeeded
  for:
  - notes
- id: expset
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol
  line: 165
  has: guardian_sets[old_guardian_set_index].expiration_time = uint32(block.timestamp) + guardian_set_expirity;
  says: installing a new set makes the old set expire guardian_set_expirity seconds later
  for:
  - action
  - evidence-2
- id: expirity
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: guardian_set_expirity()(uint32)
  is: '86400'
  says: a replaced set expires 86,400 seconds (one day) after its replacement
  for:
  - action
  - evidence-2
- id: wwt1
  call: '0xabaddd54181facd35f36c990096b189eaa70aea0'
  fn: symbol()(string)
  is: WWT
  says: token 0xabaddd54181facd35f36c990096b189eaa70aea0 has symbol WWT
  for:
  - notes
- id: wwt2
  call: '0xc94e1cb3b030a35e294fcc8e25baad10247ba5fc'
  fn: symbol()(string)
  is: WWT
  says: token 0xc94e1cb3b030a35e294fcc8e25baad10247ba5fc has symbol WWT
  for:
  - evidence-3
- id: wa1
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: isWrappedAsset(address)(bool)
  args:
  - '0xabaddd54181facd35f36c990096b189eaa70aea0'
  is: true
  says: 0xabaddd54181facd35f36c990096b189eaa70aea0 is a wrapped asset this bridge deployed
  for:
  - notes
- id: wa2
  call: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  fn: isWrappedAsset(address)(bool)
  args:
  - '0xc94e1cb3b030a35e294fcc8e25baad10247ba5fc'
  is: true
  says: 0xc94e1cb3b030a35e294fcc8e25baad10247ba5fc is a wrapped asset this bridge deployed
  for:
  - evidence-3
- id: mint1
  logs: '0xabaddd54181facd35f36c990096b189eaa70aea0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000fe1f6a2855a4e8b2ed9d1e86c3cc0e784e630499'
  from: 26259428
  to: 26259428
  count: 1
  says: the submitVAA in block 26,259,428 minted this wrapped token
  for:
  - notes
- id: mint2
  logs: '0xc94e1cb3b030a35e294fcc8e25baad10247ba5fc'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000716060095e64f365eab7876f1dcf7bcd1d42406'
  from: 26259430
  to: 26259430
  count: 1
  says: the submitVAA in block 26,259,430 minted this wrapped token
  for:
  - evidence-3
- id: open-submit
  source: '0xf92cd566ea4864356c5491c177a430c222d7e678'
  file: '/home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/Wormhole.sol'
  lines: [89, 91]
  has: ') public nonReentrant {'
  says: submitVAA has no sender check, only a reentrancy guard
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f92cd566-3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wormhole v1 bridge (no owner, no upgrade; 2.17 WBTC). submitVAA releases and changes guardians
    only on ECDSA signatures of 13 of the 19 set-1 guardians (no ERC-1271); all guardians have no code; set 0 expired.
    Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact funds-locked: a guardian with code voids the 13-signature
    messages it co-signed until another guardian signs the same body (hash covers only the body); seven with code
    end payouts and set changes for good. Action: install a new set (13 of set 1) before any guardian takes code;
    set 1 expires 86,400 s later, so pending set-1 messages need re-signing by the new set. The 2026 redemptions
    (one sender) minted unpriced WWT and moved no WBTC; body dates are body timestamps. History: first accepted
    as this notice; the first refuter argued PQ-15 and the card was redone to CRITICAL PQ-15; the second refuter
    showed the guardian quorum can re-sign or void pending messages without migrating and the user locked before
    any guardian signed; the reader ruled accordingly (new ruling in local://rulings.md) and the card was redone
    to the notice, keeping the first refuter''s corrections; the same refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "9bd8e3d980dc80a9a9457b8c9b49aec388b266c7a1e815b7176e4d73132752db"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 72 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (a signed guardian-set action), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "7997b7f35dafae8b6ea3df23981d4f26079d6ba788b29816feb4fb7556b74c03"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 72 checks and header facts re-ran ok: ecrecover-only 13-of-19 guardian quorum, a guardian-set action rotates the set, no owner or upgrade, 2.17 WBTC held; no other card covers it."
  claims: "7997b7f35dafae8b6ea3df23981d4f26079d6ba788b29816feb4fb7556b74c03"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 72 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (a guardian-set change signed by the current set); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "fc76c805433ab3a770dad2b7944899d0a5bf5e98a92381abd36c225351a30eb5"
related: []
---

## What happens

This Wormhole bridge to Solana pays out when 13 of its 19 guardians sign with ECDSA; anyone submits the message. A guardian whose account takes real code recovers nothing there, and a new set needs the same signatures, so seven such guardians end payouts for good. EIP-7702 still works.

## Evidence

- [submitVAA](https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code) needs ECDSA signatures from 13 of the 19 guardians, none with code; a guardian calling it alone is refused.
- A guardian-set change needs the same [quorum of the current set](https://etherscan.io/address/0xf92cd566ea4864356c5491c177a430c222d7e678#code); the old set then expires after 86,400 seconds.
- [A submitVAA](https://etherscan.io/tx/0x76744f27958864c9955c95fe81461f1d8f5d3cef4dd25362bae45afd1450fb79) in block 26,259,430 minted wrapped Solana tokens (WWT); the bridge also holds 2.17 WBTC.

## Reviewer notes

### Mechanism

submitVAA (Wormhole.sol 89-105) calls parseAndVerifyVAA (109-147): the named set must have keys and no passed expiration (126-128); 13 signatures are needed for the 19 keys of set 1 (130); each, in ascending index order, must ecrecover to the guardian at its index (142), else the call reverts. No ERC-1271 or code-size branch. The hash covers only the body after the signatures (123); the body is consumed after success (104), so other guardians can sign an unpaid body again. Action 0x10 mints a wrapped asset for a foreign token (186-198) or pays an Ethereum token out of the bridge (208). Action 0x01 replaces the set when the current set signs it (94-96); the old set then expires after 86,400 seconds (165). A guardian with real code recovers to nothing: a message with exactly 13 signatures that include it fails until another guardian signs its body. With seven such guardians, 12 remain, below 13: no transfer or set change passes again, and the bridge's tokens stay. The 2026 submitVAA calls (blocks 26,259,428 and 26,259,430, both from 0x134bb647bafb51b0eb18a78aa65d49379888d499) carried 13 set-1 signatures each, body timestamps 2021-02-28 and 2022-04-05, and minted wrapped Solana tokens (WWT). Amended text: submitVAA takes any caller (open-submit); the guardian's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding: the user locks on Solana before any guardian signs, and the 13-guardian quorum can sign any unpaid body again (line 123) or void pending set-1 messages by a set change (lines 128, 165) without migrating: a rotate notice.
- Ruled out: an ERC-1271 path for guardians with code: parseAndVerifyVAA (Wormhole.sol 109-147) only calls ecrecover.
- Ruled out: a direct path: a guardian calling submitVAA without signatures reverts with no quorum; the contract has no owner or admin function (it inherits only ReentrancyGuard, line 15) and the EIP-1967 slot is empty.
- Ruled out: an older guardian set as a fallback: set 0 expired at timestamp 1612396463, before the block (1794969479).
- Ruled out: guardians already affected: all 19 guardians of set 1 have no code and nonce 0 at the block.
- Ruled out: an unused address: submitVAA calls in blocks 26,259,428 and 26,259,430 and a lockAssets call in block 26,335,260 succeeded; no other address runs this code.
- Ruled out: late redemptions drawing on the WBTC: both 2026 submitVAA calls minted wrapped Solana tokens (WWT); whether unredeemed messages exist, and their value, cannot be read on Ethereum.
- Ruled out: a break with nobody migrating: ecrecover gets all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: rewritten from re-run checks.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to HIGH (R4, the lead's reading).
- 2026-12-26: HIGH to CRITICAL by the owner's answer on R4.
