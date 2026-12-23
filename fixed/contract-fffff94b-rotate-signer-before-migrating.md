---
id: contract-fffff94b-rotate-signer-before-migrating
format: 2
title: BVGS vault keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a vault key's account takes real code, and the holder can install a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  project: bvgs
  code: bytecode
  code_url: https://etherscan.io/address/0xfffff94b52c0f4433fa70324393151b5dbcafe2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell vault holders to install a new vault key, signed by the old one, before that key's account takes real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL) and forwards all gas
  for:
  - justification
  - what
- id: no1271
  selector: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: withdraw-ok
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  data: '0x59088dcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013062cdd86bdd17077e142f7f642f8c3a9dff4fb87888659e55a02c3e9fd1ae3d00000000000000000000000000000000000000000000000000000000000001200000000000000000000000006c3ea9036406852006290770bedfcaba0e23a0e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415ff77745bc93e6bc2d8601095507096a90051387970a80a48207d830922a9e6a032b8ee9b2442a1b870889b021f771a583d54caf4eb6681fba5693a419cc15051c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  override:
    '0xfffff94b52c0f4433fa70324393151b5dbcafe2c':
      stateDiff:
        '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ef': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: with vault 0's stored key set to a test key, the holder's token withdrawal (0x59088dcf) signed by that key
    succeeds
  for:
  - evidence-1
  - what
- id: badsig
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  data: '0x59088dcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013062cdd86bdd17077e142f7f642f8c3a9dff4fb87888659e55a02c3e9fd1ae3d00000000000000000000000000000000000000000000000000000000000001200000000000000000000000006c3ea9036406852006290770bedfcaba0e23a0e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f610a108895d5b2f16ee235f9363bab607003dddf7eacec8957c42edb93ed4d404c0ee73e049753e259255994a7edda3b26209feb16bbd5d37e51c97f93188c01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  override:
    '0xfffff94b52c0f4433fa70324393151b5dbcafe2c':
      stateDiff:
        '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ef': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x8baa579f'
  says: the same withdrawal signed by another key reverts with InvalidSignature()
  for:
  - evidence-1
  - what
- id: notholder
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  data: '0x59088dcf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000013062cdd86bdd17077e142f7f642f8c3a9dff4fb87888659e55a02c3e9fd1ae3d00000000000000000000000000000000000000000000000000000000000001200000000000000000000000006c3ea9036406852006290770bedfcaba0e23a0e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415ff77745bc93e6bc2d8601095507096a90051387970a80a48207d830922a9e6a032b8ee9b2442a1b870889b021f771a583d54caf4eb6681fba5693a419cc15051c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0xfffff94b52c0f4433fa70324393151b5dbcafe2c':
      stateDiff:
        '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ef': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x30cd7471'
  says: the same signed withdrawal sent by an address that does not hold the vault reverts with NotOwner()
  for:
  - what
- id: rotate-flow
  call: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0x59088dcf00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c4c3ffafc144e33dff0c6f2529edeb46e68bc379f9994cafb3bd522b69b6f90900000000000000000000000000000000000000000000000000000000000001200000000000000000000000006c3ea9036406852006290770bedfcaba0e23a0e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410c320449030a094219ce198d7a71eb6a212e95dae57aa591223a246240cb5d1d642aa72ac502a79873bb90a16263826c52883566fceb277accc268e35eb2a6451b00000000000000000000000000000000000000000000000000000000000000119cd9b7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011240e7fbb1466e5d6a3417b1dfc3ac62a2aedd78f48b826900b456c3f9bc839300000000000000000000000000000000000000000000000000000000000000c00000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000041b325810b8d4704a322cbfa804bc2e31b6ced8bf4e51910610a61b74a12cf215a1555c47ece31955b56ffc7b8b70dbc40833f7ee5aa730adb0046b46359f8d18b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xfffff94b52c0f4433fa70324393151b5dbcafe2c':
      stateDiff:
        '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ef': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
    '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64':
      code: '0x6101a4610000600037600060006101a46000600073fffff94b52c0f4433fa70324393151b5dbcafe2c5af1611000526101446101a4600037600060006101446000600073fffff94b52c0f4433fa70324393151b5dbcafe2c5af1611020526101a4610000600037600060006101a46000600073fffff94b52c0f4433fa70324393151b5dbcafe2c5af1611040526060611000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 'stub at the holder: withdrawal signed by a new key fails, rotation signed by the current key succeeds,
    then that withdrawal succeeds'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  fn: totalSupply()(uint256)
  is: 5
  says: five vault NFTs exist
  for:
  - evidence-3
- id: held
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: 5
  says: one account holds all five vaults
  for:
  - evidence-3
- id: holder7702
  code: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: delegation
  says: the holder's account is an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - evidence-3
- id: name
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  fn: name()(string)
  is: bvgs.net
  says: the contract names itself bvgs.net on chain
  for:
  - project
- id: mint-key-153a
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  data: '0x4126614d000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed64000000000000000000000000153a08fe66dcddff31b669bda4fe68077c9874d10000000000000000000000006c3ea9036406852006290770bedfcaba0e23a0e800000000000000000000000000000000000000000000000000000000000003e85bc5e600a15907d45fdaa4b3b29f47a3b561183c485fa1ce1e0d2c8c0cb78af3'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  at: 21925475
  is: '0x'
  says: the holder's mint of block 21,925,476, whose calldata carries vault key 0x153a...74d1, passes when the holder sends it
  for:
  - notes
- id: mint-key-4f07
  call: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  data: '0xd24177a8000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed640000000000000000000000004f07d72be9590f2817d69bd2a305ae057f54302700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001e0688669cfbae99c47215ba3a4b002ef30d05c6060de1c8a36b64886d69d8d6beb0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  at: 21926339
  is: '0x'
  says: the holder's mint of block 21,926,340, whose calldata carries vault key 0x4f07...3027, passes when the holder sends it
  for:
  - notes
- id: mint-key-54d5
  tx: '0x3a5af8dd241656c4d97b445e551137084be996d23a3a06d20bb03a11a88908a2'
  to: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  ok: true
  says: the holder's mint of block 21,926,440, whose calldata carries vault key 0x54d5...93ac, succeeded
  for:
  - notes
- id: key0
  storage: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  slot: '0x81955a0a11e65eac625c29e8882660bae4e165a75d72780094acae8ece9a29ef'
  is: '0x000000000000000000000000153a08fe66dcddff31b669bda4fe68077c9874d1'
  says: vault 0's stored signing key
  for:
  - evidence-3
  - what
- id: key1
  storage: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  slot: '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c6'
  is: '0x000000000000000000000000153a08fe66dcddff31b669bda4fe68077c9874d1'
  says: vault 1's stored signing key
  for:
  - evidence-3
- id: key2
  storage: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  slot: '0x10a81eed9d63d16face5e76357905348e6253d3394086026bb2bf2145d7cc24a'
  is: '0x0000000000000000000000004f07d72be9590f2817d69bd2a305ae057f543027'
  says: vault 2's stored signing key
  for:
  - evidence-3
- id: key3
  storage: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  slot: '0x26b4a10d0f0b04925c23bd4480ee147c916e5e87a7d68206a533dad160ac81e3'
  is: '0x00000000000000000000000054d55e59b69cc10d93a549f538844b35ed2193ac'
  says: vault 3's stored signing key
  for:
  - evidence-3
- id: key4
  storage: '0xfffff94b52c0f4433fa70324393151b5dbcafe2c'
  slot: '0xafafe8948a4ed9d478b1e9a5780b119b5edd00ea7d07bc35bef7c814824eb94c'
  is: '0x000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: vault 4's stored signing key
  for:
  - evidence-3
- id: eoa153a
  code: '0x153a08fe66dcddff31b669bda4fe68077c9874d1'
  is: empty
  says: vault key 0x153a08fe66dcddff31b669bda4fe68077c9874d1 has no code at the block
  for:
  - evidence-3
- id: eoa4f07
  code: '0x4f07d72be9590f2817d69bd2a305ae057f543027'
  is: empty
  says: vault key 0x4f07d72be9590f2817d69bd2a305ae057f543027 has no code at the block
  for:
  - evidence-3
- id: eoa54d5
  code: '0x54d55e59b69cc10d93a549f538844b35ed2193ac'
  is: empty
  says: vault key 0x54d55e59b69cc10d93a549f538844b35ed2193ac has no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fffff94b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault-NFT contract (name bvgs.net): each vault keeps its own ECDSA key, every exit
    of assets needs that key''s signature, and the holder can swap the key with the current key''s signature. No
    ERC-1271 path, all gas passed to ecrecover. A key holder should swap before moving that account to real code:
    a migration notice, PQ-17 INFORMATIONAL (was LOW), impact funds-locked, a candidate (bytecode evidence). The
    refuter confirmed burning releases nothing and only the holder can swap. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Override calls at the block show withdrawals need the stored vault key's signature (badsig, withdraw-ok) and rotation signed by that key installs a new one (rotate-flow); no 1271."
  claims: "c6374288f38f47a6a496e70c8a37026cbd57e8fd00e37fe9481ae0dcecf1286c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: every signed function requires the vault NFT's holder as the caller (check notholder), one account holds all five vaults (held), and the holder chose each vault key itself: its own mints carry keys 0x153a...74d1, 0x4f07...3027 and 0x54d5...93ac in their calldata (new checks mint-key-153a, mint-key-4f07, mint-key-54d5), and vault 4's key is the holder (key4). The holder sends the withdrawal or rotation itself and calls its key accounts first so they vouch; the vaults are its own. Read by #3445."
related: []
---

## What happens

Each BVGS vault is an NFT with a stored signing key; taking its tokens out needs a call from the holder and that key's ECDSA signature. If the key's account takes real code, its signatures stop counting and neither withdrawals nor a key change go through; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xfffff94b52c0f4433fa70324393151b5dbcafe2c#code): a withdrawal reverts with InvalidSignature unless the stored vault key signed it; ERC-1271 is never asked.
- [Bytecode](https://etherscan.io/address/0xfffff94b52c0f4433fa70324393151b5dbcafe2c#code): the holder installs a new key with the current key's signature; a withdrawal signed by the new key then succeeds.
- [Holder](https://etherscan.io/address/0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64) of all five vaults uses an EIP-7702 delegation; the vault keys are three accounts without code and the holder itself.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode and from calls with a storage override. Vault data sits in a mapping at slot 13 keyed by token id: word 0 a nonce, word 1 the vault's signing key. Each signed function (selectors 0x9c3437c9, 0x59088dcf, 0xd5c9302e, 0xbd032a7e, 0x4a78aba9, 0xaf25b2c3, 0x119cd9b7) first requires the caller to hold the vault NFT (NotOwner), builds a hash of the arguments, nonce, key, this address and an operation byte, requires it to equal the hash argument (InvalidMessageHash), recovers the signature with the precompile at full gas (OpenZeppelin ECDSA style) and requires the recovered address to equal word 1 (InvalidSignature), then raises the nonce. 0x59088dcf transfers an ERC-20 from the vault (a local trace showed PYUSD transfer to the recipient). 0x119cd9b7 writes a new key into word 1 when its address argument is not zero. The rotation check runs three calls from a stub at the holder against the real state with vault 0's key overridden to a test key: a withdrawal signed by a second key fails, the rotation signed by the test key succeeds, the same withdrawal then succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: the isValidSignature selector is absent from the code.
- Ruled out: a withdrawal without the key: the unsigned functions traced (0x486c4b7f, 0x4b4d2d99, 0x4126614d, 0x7d1767ab, 0x0db54256, burn) only pull tokens in, mint or burn; none sent assets out.
- Ruled out: a contract-owner rescue: slot 11 (owner) gates only ownership and 0x95480879, which reverts for others with the Ownable message and makes no transfer.
- Ruled out: a gas effect: the recovery forwards all gas, so EIP-8151 alone breaks nothing here.
- Ruled out: value: the vaults hold dust (0.00002 ETH and a few cents of USDT, USDC, LINK, PYUSD, SHIB), all priced at about 0 USD.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
