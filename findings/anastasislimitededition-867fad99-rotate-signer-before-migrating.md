---
id: anastasislimitededition-867fad99-rotate-signer-before-migrating
format: 2
title: AnastasisLimitedEdition's mint signer must rotate before its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer's account takes real code; an admin can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  name: AnastasisLimitedEdition
  code: verified
  code_url: https://etherscan.io/address/0x867fad997fd02658050e50a5349c740c8a9a0586#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: onchain
checks:
- id: ecdsa
  source: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  file: AnastasisLimitedEdition.sol
  lines:
  - 1933
  - 1937
  has: _signer ==
  says: selectedByArtist compares the stored signer with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  file: AnastasisLimitedEdition.sol
  lines:
  - 1979
  - 1990
  has: require(selectedByArtist(v, r, s));
  says: selectedMint requires the signature check and the price, and no sale flag
  for:
  - evidence-1
  - what
- id: setter-src
  source: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  file: AnastasisLimitedEdition.sol
  lines:
  - 1888
  - 1891
  has: _signer = signer;
  says: setSigner lets an admin replace the stored signer
  for:
  - action
  - justification
  - what
- id: toggles-src
  source: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  file: AnastasisLimitedEdition.sol
  lines:
  - 1913
  - 1931
  has: _publicMintOpened = !_publicMintOpened;
  says: admins toggle the public, holder and allow-list sale flags
  for:
  - evidence-3
- id: signer
  storage: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x00000000000000000000000066806e42191e65968cd520d2615566e24368ef12'
  says: the stored signer at the block, with all four sale flags off
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x66806e42191e65968cd520d2615566e24368ef12'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x66806e42191e65968cd520d2615566e24368ef12'
  is: 22
  says: the signer key has sent transactions, so it is live
  for:
  - evidence-2
- id: act3
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _anastasisAct3Address()(address)
  is: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  says: the collection this contract mints into
  for:
  - what
- id: act3-name
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  fn: name()(string)
  is: f-1 Anastasis - Act3
  says: that collection is named Anastasis Act3
  for:
  - what
- id: act3-admin
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  fn: isAdmin(address)(bool)
  args:
  - '0x867fad997fd02658050e50a5349c740c8a9a0586'
  is: true
  says: the collection accepts this contract as an admin that may mint
  for:
  - what
- id: act3-next
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  fn: _tokenId()(uint256)
  is: 153
  says: the collection's next token id at the block
  for:
  - what
- id: act3-max
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  fn: _maxSupply()(uint256)
  is: 264
  says: the collection's maximum supply, above the next token id
  for:
  - what
- id: flag-al
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _ALMintOpened()(bool)
  is: false
  says: the allow-list flag is off; signatures signed over it as off still pass
  for:
  - what
- id: flag-public
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _publicMintOpened()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - what
- id: flag-fomo
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _fomoMintOpened()(bool)
  is: false
  says: the FOMO holder sale is closed at the block
  for:
  - what
- id: flag-ash
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _ashMintOpened()(bool)
  is: false
  says: the ASH holder sale is closed at the block
  for:
  - what
- id: open
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0xff873e1b000000000000000000000000000000000000000000000000000000000000001c43fcda85aa887edba8a007bca7c07d8708e7a9d004cfb527f40599e8907f92a80fa4855fd0ca07d54f6a537a3bcb6ece5924cecf336a8c32f069a84f0bf4085b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x867fad997fd02658050e50a5349c740c8a9a0586':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: 'with a test key as signer and price zeroed, a mint it signed succeeds at the block: no other guard stops
    it'
  for:
  - what
- id: open-bad
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0xff873e1b000000000000000000000000000000000000000000000000000000000000001c43fcda85aa887edba8a007bca7c07d8708e7a9d004cfb527f40599e8907f92a80fa4855fd0ca07d54f6a537a3bcb6ece5924cecf336a8c32f069a84f0bf4085b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x867fad997fd02658050e50a5349c740c8a9a0586':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the same signature is refused against the real stored signer
  for:
  - what
- id: no1271
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0xff873e1b000000000000000000000000000000000000000000000000000000000000001c43fcda85aa887edba8a007bca7c07d8708e7a9d004cfb527f40599e8907f92a80fa4855fd0ca07d54f6a537a3bcb6ece5924cecf336a8c32f069a84f0bf4085b'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
    '0x867fad997fd02658050e50a5349c740c8a9a0586':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000000000000000000000000000000000000000000aa'
  reverts: true
  says: 'a signer with real code that answers the ERC-1271 magic value is refused: it is never asked'
  for:
  - evidence-1
  - justification
  - what
- id: no1271-sel
  selector: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: real-tx
  tx: '0x7a4b5740be8721dd7f7196b6f354ce6b8526ccfee9fd45af930917c1b3b24e70'
  to: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  ok: true
  says: a real signed mint through selectedMint succeeded
  for:
  - evidence-2
- id: real-signer
  storage: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  at: 15704287
  is: '0x00000000000000000101010166806e42191e65968cd520d2615566e24368ef12'
  says: the stored signer was the same key the block before that mint
  for:
  - evidence-2
- id: real-ok
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0xff873e1b000000000000000000000000000000000000000000000000000000000000001c1dd87a6caefd606f236cf398b21131786001299f9142269989ff86c4bef8d82e33b784416af19599fb70d56f8b0c0b220387a9ced798fc105cdf252a9a91c340'
  from: '0x455b51adda32de595bd5f4eedec6d089d3d89934'
  at: 15704287
  override:
    '0x867fad997fd02658050e50a5349c740c8a9a0586':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: that mint's signature passes the block before it was sent, with the price slot zeroed
  for:
  - evidence-2
  - what
- id: real-other
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0xff873e1b000000000000000000000000000000000000000000000000000000000000001c1dd87a6caefd606f236cf398b21131786001299f9142269989ff86c4bef8d82e33b784416af19599fb70d56f8b0c0b220387a9ced798fc105cdf252a9a91c340'
  from: '0x455b51adda32de595bd5f4eedec6d089d3d89934'
  at: 15704287
  override:
    '0x867fad997fd02658050e50a5349c740c8a9a0586':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000010101011111111111111111111111111111111111111111'
  reverts: true
  says: 'the real signature fails once the stored signer is another address: recovery is compared with it'
  for:
  - evidence-1
  - what
- id: admin
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _isAdmin(address)(bool)
  args:
  - '0x48cb02f24a829f87e57de61f052040dbafa5cb60'
  is: true
  says: the deployer is an admin at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-eoa
  nonce: '0x48cb02f24a829f87e57de61f052040dbafa5cb60'
  is: 281
  says: that admin has sent transactions, so its key is live
  for:
  - action
- id: rotate
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x48cb02f24a829f87e57de61f052040dbafa5cb60'
  is: 0x
  says: the admin's setSigner call succeeds at the block
  for:
  - action
  - justification
  - what
- id: rotate-guard
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only Admins can set signer
  says: setSigner from an account that is not an admin is refused
  for:
  - action
- id: act3-owner
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  fn: owner()(address)
  is: '0x26d2fbe70830f0a98de449f6dec06a64a5c5ff4b'
  says: the collection's owner at the block
  for:
  - evidence-3
- id: act3-owner-mint
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  from: '0x26d2fbe70830f0a98de449f6dec06a64a5c5ff4b'
  is: 0x
  says: the collection's owner can mint a token directly, without a signature
  for:
  - evidence-3
- id: act3-other-mint
  call: '0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9'
  data: '0x6a6278420000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'AdminControl: Must be owner or admin'
  says: a caller that is not the owner or an admin cannot mint directly
  for:
  - evidence-3
- id: price
  call: '0x867fad997fd02658050e50a5349c740c8a9a0586'
  fn: _price()(uint256)
  is: 30000000000000000
  says: the mint price is 0.03 ETH at the block
  for:
  - notes
- id: admin-code
  code: '0x48cb02f24a829f87e57de61f052040dbafa5cb60'
  is: empty
  says: the deployer admin is an account without code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-867fad99, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only selectedMint against a replaceable stored signer, live at the block (a
    paid mint also passes); PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selectedMint trusts only ecrecover against the stored _signer (lines 1933-1937, 1979-1990); open/no1271 sims show a live path refusing code signers, rotate shows setSigner works"
  claims: "da102760f111f96e7a990e74f8ba1240547bed281b6480126e00cae22d5127c9"
related: []
---

## What happens

Signed mints of Act 3 tokens need a message that one stored signer key signed with ECDSA. This path has no on/off flag and is live at the block; the public and holder sales are closed. If the signer's account takes real code, signed mints fail until an admin calls setSigner.

## Evidence

- [selectedMint](https://etherscan.io/address/0x867fad997fd02658050e50a5349c740c8a9a0586#code) mints when ECDSA recovers the stored signer; a signer with real code answering ERC-1271 is refused.
- [A real signed mint](https://etherscan.io/tx/0x7a4b5740be8721dd7f7196b6f354ce6b8526ccfee9fd45af930917c1b3b24e70) passed with the stored signer, a key without code that has sent transactions.
- The [Act 3 collection](https://etherscan.io/address/0xd6d0c1a49e83df2f4cb6b711ba915a8f05bc04f9)'s owner can also mint directly; admins can reopen the closed sales.

## Reviewer notes

### Mechanism

selectedMint requires selectedByArtist(v, r, s): ecrecover over the eth_sign hash of (caller, Act 3 address, the AL flag, the caller's private-sale bit) must equal the stored _signer (slot 6). It then requires the price, sends it to the recipient, sets the caller's private-sale bit and calls mint on the Act 3 collection. Guards read at the block: the signer is set; the price is 0.03 ETH; the collection accepts this contract as an admin; its next token id is 153 of a maximum of 264. A simulation with a test key in the signer slot and the price slot zeroed mints; the same signature against the real signer reverts. setSigner is admin-only; the deployer is an admin, an account without code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: with a stub signer that answers the magic value, selectedMint reverts, and neither isValidSignature selector is in the code.
- Ruled out: a closed path: selectedMint checks no sale flag, and a simulated signed mint succeeds at the block with the price slot zeroed.
- Ruled out: a key with code today: the signer has no code at the block and has sent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
