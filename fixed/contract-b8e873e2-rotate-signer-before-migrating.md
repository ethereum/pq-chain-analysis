---
id: contract-b8e873e2-rotate-signer-before-migrating
format: 2
title: Price updates to this oracle stop if one signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a signer moves its account to real code; then updates revert until that signer
  key is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8e873e23215a672722f397006bd0330718d16da'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8e873e23215a672722f397006bd0330718d16da#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the admin role holder add a replacement signer and remove the migrated one before that signer's account
  takes real code.
evidence_level: executed
checks:
- id: codeoracle
  code: '0xb8e873e23215a672722f397006bd0330718d16da'
  is: contract
  bytes: 11912
  says: the runtime code that runs at the address
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0xb8e873e23215a672722f397006bd0330718d16da'
  has: '0x60015afa'
  says: the code recovers signatures by calling the precompile at 0x01 with all remaining gas (PUSH1 0x01, GAS,
    STATICCALL)
  for:
  - evidence-1
  - what
- id: erc1271absent
  bytecode: '0xb8e873e23215a672722f397006bd0330718d16da'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no final ERC-1271 selector, so a signer with code is never asked for a valid signature
  for:
  - notes
- id: signer1
  storage: '0xb8e873e23215a672722f397006bd0330718d16da'
  slot: '0xeff7e8bf03ee0a613957df8b11fa1238978eb6611c2d64d733749dbf0a5d21eb'
  is: 1
  says: 0x8f8e605d97a242e9ce9afa49c971d8386a66e53e is a stored signer (mapping at slot 7)
  for:
  - evidence-1
  - what
- id: signer2
  storage: '0xb8e873e23215a672722f397006bd0330718d16da'
  slot: '0x00ad1c90df96963a3b4138db6d8f3ad79be6b661bade232e60f2ee2c51c6469c'
  is: 1
  says: 0x02c0f273947c0b0c33ef2774be80faa71eef1b4e is a stored signer
  for:
  - notes
- id: signer3
  storage: '0xb8e873e23215a672722f397006bd0330718d16da'
  slot: '0x95da482c63610c41fb589409b67c61566237e04cbab534dc4315639fddbd2e01'
  is: 1
  says: 0xe1cbfb2f47d56aa115be3d7b42ef102598ab2758 is a stored signer
  for:
  - notes
- id: signereoa1
  code: '0x8f8e605d97a242e9ce9afa49c971d8386a66e53e'
  is: empty
  says: signer 0x8f8e605d97a242e9ce9afa49c971d8386a66e53e holds no code at the block
  for:
  - what
- id: signereoa2
  code: '0x02c0f273947c0b0c33ef2774be80faa71eef1b4e'
  is: empty
  says: signer 0x02c0f273947c0b0c33ef2774be80faa71eef1b4e holds no code at the block
  for:
  - notes
- id: signereoa3
  code: '0xe1cbfb2f47d56aa115be3d7b42ef102598ab2758'
  is: empty
  says: signer 0xe1cbfb2f47d56aa115be3d7b42ef102598ab2758 holds no code at the block
  for:
  - notes
- id: count
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  fn: signerCount()(uint256)
  is: 3
  says: the stored signer set has three keys
  for:
  - what
- id: quorum
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  fn: quorum()(uint8)
  is: 3
  says: the quorum is three, equal to the signer count
  for:
  - what
- id: assets
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  fn: listedAssets()(address[])
  is:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the oracle serves prices for WETH, USDC and USDT
  for:
  - what
- id: pokeok
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0x9ea691e5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041999cf25b1e23f080bc68d89741873914bd373ebbdc6ca1e28c45226e9a4ce4e008ceb1eba4e766dc48de51305963ea9c57488c57e9bde13120401daa808765711c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414f1cbe81cfce606cff49d20334cd7d64630c3d692c7f9ea6a1147b2ec46d205305e1ca9f551cd88b77541db33046165fae3ecabb07e808b53780845ddbd0e2d21b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041bb3ced56bd62e416d98d1028d8335c54a40e5cf3901dcb196c36245bfb832c7f40ecf6a2af43f59f6ab32b5c3c6f4cb2269434f6fc5ce7023df741b9c30113711c00000000000000000000000000000000000000000000000000000000000000'
  at: 26432819
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the real update's calldata, replayed as a call at its own block, succeeds
  for:
  - what
- id: poketwo
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0x9ea691e5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041999cf25b1e23f080bc68d89741873914bd373ebbdc6ca1e28c45226e9a4ce4e008ceb1eba4e766dc48de51305963ea9c57488c57e9bde13120401daa808765711c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414f1cbe81cfce606cff49d20334cd7d64630c3d692c7f9ea6a1147b2ec46d205305e1ca9f551cd88b77541db33046165fae3ecabb07e808b53780845ddbd0e2d21b00000000000000000000000000000000000000000000000000000000000000'
  at: 26432819
  reverts_with: '0x7c04c11e'
  says: the same quote with only two of the three signers' signatures reverts
  for:
  - evidence-3
  - justification
  - what
- id: pokepad
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0x9ea691e5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041999cf25b1e23f080bc68d89741873914bd373ebbdc6ca1e28c45226e9a4ce4e008ceb1eba4e766dc48de51305963ea9c57488c57e9bde13120401daa808765711c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041999cf25b1e23f080bc68d89741873914bd373ebbdc6ca1e28c45226e9a4ce4e008ceb1eba4e766dc48de51305963ea9c57488c57e9bde13120401daa808765711c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414f1cbe81cfce606cff49d20334cd7d64630c3d692c7f9ea6a1147b2ec46d205305e1ca9f551cd88b77541db33046165fae3ecabb07e808b53780845ddbd0e2d21b00000000000000000000000000000000000000000000000000000000000000'
  at: 26432819
  reverts_with: '0x7c04c11e'
  says: repeating one signer's signature does not fill the quorum
  for:
  - evidence-3
- id: poke3q2s
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0x9ea691e5000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000ddfd05aa3022400000000000000000000000000000000000000000000000000000000006afd18db00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041b13a1ba59a4d2da2cdffcc34c541f8a5e5b81783b7c38bb0747ff4723b1620f071a79c01fc84886291115343cdbcd941e2583c8a658c1c1fd547a9d3a558375d1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddff814ade46400000000000000000000000000000000000000000000000000000000006afbec4b00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041999cf25b1e23f080bc68d89741873914bd373ebbdc6ca1e28c45226e9a4ce4e008ceb1eba4e766dc48de51305963ea9c57488c57e9bde13120401daa808765711c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ddfd05aa3022400000000000000000000000000000000000000000000000000000000006afd18db000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000418bc46327d002f39c7e9e7b2c5e285cca49064ad619ceace828c364d45e3354842cc5caaa5f20b575ca3680afe7a1a62bc315be2978d564866442c1629749a5a01b00000000000000000000000000000000000000000000000000000000000000'
  at: 26439203
  reverts_with: '0x7c04c11e'
  says: 'three distinct quotes signed by only two of the stored signers revert: the count is of distinct signers'
  for:
  - what
- id: recov1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf2c33c74d61794d81975e6fb093d67422cc63a08a448485975952855d039cd3b000000000000000000000000000000000000000000000000000000000000001c999cf25b1e23f080bc68d89741873914bd373ebbdc6ca1e28c45226e9a4ce4e008ceb1eba4e766dc48de51305963ea9c57488c57e9bde13120401daa80876571'
  is: '0x000000000000000000000000e1cbfb2f47d56aa115be3d7b42ef102598ab2758'
  says: the update's first signature recovers 0xe1cbfb2f47d56aa115be3d7b42ef102598ab2758 over the quote's digest
  for:
  - evidence-2
- id: recov2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf2c33c74d61794d81975e6fb093d67422cc63a08a448485975952855d039cd3b000000000000000000000000000000000000000000000000000000000000001b4f1cbe81cfce606cff49d20334cd7d64630c3d692c7f9ea6a1147b2ec46d205305e1ca9f551cd88b77541db33046165fae3ecabb07e808b53780845ddbd0e2d2'
  is: '0x00000000000000000000000002c0f273947c0b0c33ef2774be80faa71eef1b4e'
  says: the update's second signature recovers 0x02c0f273947c0b0c33ef2774be80faa71eef1b4e
  for:
  - evidence-2
- id: recov3
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf2c33c74d61794d81975e6fb093d67422cc63a08a448485975952855d039cd3b000000000000000000000000000000000000000000000000000000000000001cbb3ced56bd62e416d98d1028d8335c54a40e5cf3901dcb196c36245bfb832c7f40ecf6a2af43f59f6ab32b5c3c6f4cb2269434f6fc5ce7023df741b9c3011371'
  is: '0x0000000000000000000000008f8e605d97a242e9ce9afa49c971d8386a66e53e'
  says: the update's third signature recovers 0x8f8e605d97a242e9ce9afa49c971d8386a66e53e
  for:
  - evidence-2
- id: txupdate
  tx: '0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de'
  to: '0xb8e873e23215a672722f397006bd0330718d16da'
  ok: true
  says: the real USDC update called this oracle and succeeded on chain
  for:
  - notes
- id: replaytoday
  replay: '0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de'
  run: today
  ok: true
  says: the fork engine's rerun today reproduces the receipt
  for:
  - notes
- id: replay8151
  replay: '0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de'
  run: eip8151
  ok: true
  says: 'under the change alone the update still succeeds: nothing fails with nobody migrating'
  for:
  - notes
- id: replaysignercode
  replay: '0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de'
  run: eip8151_signer_code
  ok: false
  says: with real code at signer 0xe1cbfb2f47d56aa115be3d7b42ef102598ab2758's account the update reverts
  for:
  - evidence-2
  - justification
  - what
- id: replaydelegated
  replay: '0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that signer's account the update still succeeds
  for:
  - what
- id: addrole
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xb8e873e23215a672722f397006bd0330718d16da':
      stateDiff:
        '0x8d535242efd0f36df0f1f3bc2c1949716980bebbedabf3e7ebe8c11b6cf73675': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the admin role (granted in a state override), addSigner installs a new signer
  for:
  - action
  - justification
- id: remrole
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0x0e316ab700000000000000000000000002c0f273947c0b0c33ef2774be80faa71eef1b4e'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xb8e873e23215a672722f397006bd0330718d16da':
      stateDiff:
        '0x8d535242efd0f36df0f1f3bc2c1949716980bebbedabf3e7ebe8c11b6cf73675': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xafcf0844'
  says: with the admin role, removeSigner refuses to leave two signers against a quorum of three (QuorumOutOfBounds(3,
    2))
  for:
  - action
- id: addnorole
  call: '0xb8e873e23215a672722f397006bd0330718d16da'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: without the admin role addSigner reverts AccessControlUnauthorizedAccount for role bytes32 0
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8e873e2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OmniTrustCexFeed price oracle (unverified bytecode, evidence executed; card stays a candidate):
    every poke() requires all three stored signer keys'' distinct ECDSA signatures over the price update (proven
    behaviorally: two distinct signatures revert, a repeated signature does not fill the quorum, three quotes from
    two signers still revert, the real three-signature update succeeds), with no ERC-1271 ask and full-gas recovery.
    The signer set is changed only by addSigner/removeSigner under DEFAULT_ADMIN_ROLE (bytes32 0) — the refuter
    read the deployment''s RoleGranted window and found the role held by a live 5,516-byte contract (verified hasRole
    true at the block) — and removeSigner refuses to drop below quorum (QuorumOutOfBounds(3,2) shown with the role
    granted in a state-override simulation), so the rotation order matters: add the replacement before removing
    the migrated key. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — one migrated signer stops every price
    update until the admin replaces it; an EIP-7702 delegation keeps working. setQuorum(2) also reverts (bounds
    tied to the set), so lowering the quorum is no escape. Path live (5 transactions in 90 days); which contracts
    consume the prices, and which team runs this (EIP-712 domain ''OmniTrustCexFeed''), are open questions. Author
    and refuter agree; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Replays settle it: the real poke succeeds, reverts with two of three signers or code at a signer, a 7702 delegation still signs; addrole/remrole back the rotate-first action; frozen()=0."
  claims: "fc002141d2ffd022ac6c0215ea48efb53a7b16ab1b1073ff970aa503bff15009"
related: []
---

## What happens

This oracle takes prices for WETH, USDC and USDT signed by its three stored keys and needs all three signatures. If one signer's account takes real code, its signature stops counting and every update reverts until that key is replaced. An EIP-7702 delegation keeps signing.

## Evidence

- The [oracle's code](https://etherscan.io/address/0xb8e873e23215a672722f397006bd0330718d16da#code) recovers each signature with the precompile and matches it against the stored signer set.
- The [USDC update](https://etherscan.io/tx/0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de) recovers the three stored signers from its signatures; with code at one signer it reverts.
- An update from [two signers](https://etherscan.io/tx/0x7b71ae4af0ee95f829c65b90c2cfde514e5147c58ecc11d4182c45649155a2de) falls short of the quorum, and a repeated signature does not fill it.

## Reviewer notes

### Mechanism

poke(address,(uint256,uint64,bytes)[]) takes an asset and a list of quotes, each a price, a timestamp and a 65-byte signature. Per quote it builds the EIP-712 digest keccak(0x1901, domainSeparator, keccak(quoteTypehash, asset, price, timestamp, chainId, verifyingContract)); the domain separator and quote typehash are constants in the code, and eip712Domain() answers name "OmniTrustCexFeed", version "1", chain id 1, verifyingContract this address. It recovers each signature by calling the precompile at 0x01 with all remaining gas, discards a zero recovery and skips a signer already counted in this call. A counted quote must recover a signer from the mapping at storage slot 7, and the distinct valid signers must reach quorum(): 3, equal to signerCount(). The stored price answers priceE18 and cachedPrice. addSigner and removeSigner write the slot-7 mapping and need the admin role (bytes32 0); with that role granted in a simulated call, addSigner installs a signer and removeSigner refuses to drop below the quorum (QuorumOutOfBounds(3, 2)) — the replacement goes in before the old signer comes out. At the block the three signers hold no code, the contract is not frozen, its only updates were three pokes at blocks 26,432,818-20 (one per asset, each sent by signer 0x8f8e…e53e with all three signatures), and the cached prices had expired.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path for a signer with code: the final ERC-1271 selector appears nowhere in the code; the only subcalls go to the precompile, to tokens and to a UniswapV3 adapter.
- Ruled out: The address is used on its own: the pokes hit it directly, and the dossier reads no proxy.
- Ruled out: The signer keys are set and hold no code at the block; nothing fails with nobody migrating (the replay under the change alone succeeds).
- Ruled out: Not the rechecked-signature issue: each signature is verified in the same call that stores the price.
- Ruled out: The setters are real: in a simulated call with the admin role granted through a state override, addSigner installs a signer and removeSigner refuses to drop below the quorum.
- Ruled out: No second price-writing entry: besides poke the selectors change configuration or the signer set.
- Ruled out: The sender's gas limit is not the failing check (the update runs under the change alone within the sender's 500,000 limit).

### Questions

- Which addresses hold the admin role that can call addSigner and removeSigner? Only grant logs can answer; the deployer holds no role.
- Which contracts read this oracle's prices here or on the other chains its constants name? Only logs can answer.
- Which team runs this oracle and its signers? It is two weeks old, unverified, and its signed domain is named OmniTrustCexFeed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
