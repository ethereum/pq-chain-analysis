---
id: contract-3aedc907-rotate-signer-before-migrating
format: 2
title: The sale's signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases need the stored signer's signature; they revert once its account takes real code until
  a new key is set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  code: bytecode
  code_url: https://etherscan.io/address/0x3aedc9075a8238a68bec28495ea566f9abca2840#code
  copies: 2
  family: b35cf47e23dd2265e5998688d020b260
  upgradeable: 'no'
  admin: '0x6459fb88de743d46aba1c56f14ae28ec062eeb03'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new signer with changeSigner before the signer's account takes real code, and open no round with the
  old key.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  has: 60075460081c16967f19457468657265756d205369676e6564204d6573736167653a0a333200000000600052601c52603c600020615b05565b90929192615ba2565b1603615adb57
  says: the check reads the signer from slot 7, hashes the eth-signed message, recovers and reverts when the result
    differs
  for:
  - evidence-3
  - justification
  - what
- id: cmp-revert
  bytecode: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  has: 5b60046040517f8baa579f000000000000000000000000000000000000000000000000000000008152fd
  says: the jump lands on a revert with InvalidSignature (0x8baa579f)
  for:
  - evidence-3
- id: gas
  bytecode: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  has: 60015afa
  says: the precompile at 0x01 is called with all gas forwarded, not a fixed amount
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-3
  - what
- id: no1271-legacy
  bytecode: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - evidence-3
- id: store
  bytecode: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  has: 60081b16911617600755
  says: changeSigner writes the new address shifted left 8 into slot 7
  for:
  - action
- id: signer
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: signerWallet()(address)
  is: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  says: the stored signer is 0x3088…16eb
  for:
  - evidence-1
- id: signer-code
  code: '0x3088149945e0dfdf78f10650a36cd0c1fb8816eb'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
  - what
- id: slot7
  storage: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  slot: '7'
  is: '0x00000000000000000000003088149945e0dfdf78f10650a36cd0c1fb8816eb01'
  says: slot 7 holds the signer with the buy switch in its low byte
  for:
  - notes
- id: owner
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: owner()(address)
  is: '0x6459fb88de743d46aba1c56f14ae28ec062eeb03'
  says: the owner is 0x6459…eb03
  for:
  - action
  - evidence-1
  - justification
- id: owner-code
  code: '0x6459fb88de743d46aba1c56f14ae28ec062eeb03'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, so it can send the call
  for:
  - notes
- id: setter-owner
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: changeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x6459fb88de743d46aba1c56f14ae28ec062eeb03'
  is: 0x
  says: the owner can replace the signer with changeSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-stranger
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: changeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: a stranger cannot replace the signer
  for:
  - evidence-1
- id: buy-real
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  data: '0x876efd39000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fbc52000000000000000000000000000000000000000000000229738a36e9b9a980000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000066e01dec000000000000000000000000000000000000000000000000000000000000001c80d8310a64efc89bf75824dce50ae30df56327325ed08aa7b052eb136e53b65b7c7ed858f8b3111077f9972e2a329d36578305f6d17b77d6515cea0ee05bc5f3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000d16e97061b5ef19ecaed097cf3979170d858d1bf00000000000000000000000064177d10c80882bfa7f1ff617856f83b283596c7000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000c35000000000000000000000000000000000000000000000000000000000000000813839353264353836643033656636613534353163383366323163623533376136626136313665306637653337613534636132356439383463353334346230343664353366633561376266326630303932316535646536633430633233386432367c613034663636616566623063663865386433313562383361646466663437393100000000000000000000000000000000000000000000000000000000000000'
  from: '0xCbda003AF65a4DA5BDC554cF6771D92a08940788'
  at: 20719495
  reverts_with: '0x1425ea42'
  says: a real purchase, re-run at its own block with the stored signer, passes the signature check and fails later
    in an inner call
  for:
  - evidence-2
  - what
- id: buy-same
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  data: '0x876efd39000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fbc52000000000000000000000000000000000000000000000229738a36e9b9a980000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000066e01dec000000000000000000000000000000000000000000000000000000000000001c80d8310a64efc89bf75824dce50ae30df56327325ed08aa7b052eb136e53b65b7c7ed858f8b3111077f9972e2a329d36578305f6d17b77d6515cea0ee05bc5f3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000d16e97061b5ef19ecaed097cf3979170d858d1bf00000000000000000000000064177d10c80882bfa7f1ff617856f83b283596c7000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000c35000000000000000000000000000000000000000000000000000000000000000813839353264353836643033656636613534353163383366323163623533376136626136313665306637653337613534636132356439383463353334346230343664353366633561376266326630303932316535646536633430633233386432367c613034663636616566623063663865386433313562383361646466663437393100000000000000000000000000000000000000000000000000000000000000'
  from: '0xCbda003AF65a4DA5BDC554cF6771D92a08940788'
  at: 20719495
  reverts_with: '0x1425ea42'
  override:
    '0x3aedc9075a8238a68bec28495ea566f9abca2840':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000003088149945e0dfdf78f10650a36cd0c1fb8816eb01'
  says: writing the same signer back into slot 7 changes nothing
  for:
  - evidence-2
- id: buy-other
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  data: '0x876efd39000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fbc52000000000000000000000000000000000000000000000229738a36e9b9a980000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000066e01dec000000000000000000000000000000000000000000000000000000000000001c80d8310a64efc89bf75824dce50ae30df56327325ed08aa7b052eb136e53b65b7c7ed858f8b3111077f9972e2a329d36578305f6d17b77d6515cea0ee05bc5f3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000d16e97061b5ef19ecaed097cf3979170d858d1bf00000000000000000000000064177d10c80882bfa7f1ff617856f83b283596c7000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000000000c35000000000000000000000000000000000000000000000000000000000000000813839353264353836643033656636613534353163383366323163623533376136626136313665306637653337613534636132356439383463353334346230343664353366633561376266326630303932316535646536633430633233386432367c613034663636616566623063663865386433313562383361646466663437393100000000000000000000000000000000000000000000000000000000000000'
  from: '0xCbda003AF65a4DA5BDC554cF6771D92a08940788'
  at: 20719495
  reverts_with: '0x8baa579f'
  override:
    '0x3aedc9075a8238a68bec28495ea566f9abca2840':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000dead01'
  says: with another address in slot 7 the same purchase reverts at the signature check with InvalidSignature
  for:
  - evidence-2
  - justification
  - what
- id: buy-enable
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: buyEnable()(bool)
  is: true
  says: buying is switched on at the block
  for:
  - notes
- id: round-count
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: getRoundCount()(uint256)
  is: 10
  says: the sale has ten rounds
  for:
  - what
- id: round-1
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1725962400
  - 1726509600
  - 100000000000000
  says: round 1 ran from 1725962400 to 1726509600 and closed before the block
  for:
  - what
- id: round-2
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 1726567200
  - 1727110800
  - 103000000000000
  says: round 2 ran from 1726567200 to 1727110800 and closed before the block
  for:
  - what
- id: round-3
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 1727163600
  - 1727712000
  - 106000000000000
  says: round 3 ran from 1727163600 to 1727712000 and closed before the block
  for:
  - what
- id: round-4
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 4
  is:
  - 1727751600
  - 1728316800
  - 109180000000000
  says: round 4 ran from 1727751600 to 1728316800 and closed before the block
  for:
  - what
- id: round-5
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 5
  is:
  - 1728961200
  - 1729526400
  - 112460000000000
  says: round 5 ran from 1728961200 to 1729526400 and closed before the block
  for:
  - what
- id: round-6
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 6
  is:
  - 1729566000
  - 1730134800
  - 115830000000000
  says: round 6 ran from 1729566000 to 1730134800 and closed before the block
  for:
  - what
- id: round-7
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 7
  is:
  - 1730174400
  - 1730739600
  - 119310000000000
  says: round 7 ran from 1730174400 to 1730739600 and closed before the block
  for:
  - what
- id: round-8
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 8
  is:
  - 1730779200
  - 1731963600
  - 122890000000000
  says: round 8 ran from 1730779200 to 1731963600 and closed before the block
  for:
  - what
- id: round-9
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 9
  is:
  - 1732611420
  - 1732611600
  - 122890000000000
  says: round 9 ran from 1732611420 to 1732611600 and closed before the block
  for:
  - what
- id: round-10
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 10
  is:
  - 1733640300
  - 1733846400
  - 122890000000000
  says: round 10 ran from 1733640300 to 1733846400 and closed before the block
  for:
  - what
- id: create-owner
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: createNewRound(uint256,uint256,uint256)()
  args:
  - 1795055879
  - 1795142279
  - 1000000000000000
  from: '0x6459fb88de743d46aba1c56f14ae28ec062eeb03'
  is: 0x
  says: the owner can open a new round at the block
  for:
  - what
- id: create-stranger
  call: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: createNewRound(uint256,uint256,uint256)()
  args:
  - 1795055879
  - 1795142279
  - 1000000000000000
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: a stranger cannot open a round
  for:
  - what
- id: tx
  tx: '0x2b1443a9daaf827696161b771f6d03f2ade8b8732b7dc30d64a9ef2418aac65b'
  to: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  ok: true
  says: the purchase re-run above went through on chain
  for:
  - evidence-2
- id: sel-nft-eth
  selector: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: purchaseNFTWithETH(string,uint32,uint256[],uint256,uint256[],address[],uint256[],uint8,bytes32,bytes32,bool)
  says: the NFT sale paid in ETH is in the dispatcher
  for:
  - what
- id: sel-nft-token
  selector: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: purchaseNFTWithToken(address,uint256,uint8,string,uint32,uint256[],uint256,uint256[],address[],uint256[],uint8,bytes32,bytes32,bool)
  says: the NFT sale paid in a token is in the dispatcher
  for:
  - what
- id: sel-token
  selector: '0x3aedc9075a8238a68bec28495ea566f9abca2840'
  fn: purchaseTokenWithToken(address,uint8,uint256,uint256,uint256,uint256[],address[],uint256[],string,uint32,uint256,uint8,bytes32,bytes32,bool)
  says: the token sale is in the dispatcher
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3aedc907, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The sale''s purchase functions accept only a signature recovering to the signer in storage slot 7,
    which changeSigner replaces for the owner alone (owner 0x6459..., an EIP-7702-delegated account). INFORMATIONAL,
    PQ-17: nothing fails unless that key''s account takes real code, and the owner can replace it first. The sale
    is dormant: ten rounds closed in 2024 and a purchase reverts at the round-end check, while the owner''s createNewRound
    succeeds. Candidate: the code is unverified and the card rests on bytecode and calls, with the comparison proved
    by re-running the real 2024 purchase and swapping slot 7. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchases accept only a signature recovering to the signer in storage slot 7, which changeSigner replaces for the owner; the ten rounds are closed and the owner can open another. PQ-17 and INFORMATIONAL fit; the card is a candidate from unverified code and says the comparison was proved by re-running a real purchase with slot 7 swapped."
  claims: "af183201ed693061a6f0a3ec7c0ee9e5fe52889c934b781c036f447feed898fc"
related: []
---

## What happens

The contract sells tokens and NFTs in timed rounds; a purchase needs a signature from the one signer it keeps in storage. Its ten rounds have closed; the owner can open another. If that signer's account takes real code, purchases revert until the key is replaced; an EIP-7702 delegation still works.

## Evidence

- The signer [0x3088…16eb](https://etherscan.io/address/0x3088149945e0dfdf78f10650a36cd0c1fb8816eb) has no code at the block, and the owner [0x6459…eb03](https://etherscan.io/address/0x6459fb88de743d46aba1c56f14ae28ec062eeb03) replaces it with changeSigner.
- A real purchase [0x2b14…c65b](https://etherscan.io/tx/0x2b1443a9daaf827696161b771f6d03f2ade8b8732b7dc30d64a9ef2418aac65b) reverts with InvalidSignature once the stored signer is changed, so it is that key's signature the sale checks.
- Its [code](https://etherscan.io/address/0x3aedc9075a8238a68bec28495ea566f9abca2840#code) recovers the signature with the precompile and compares it with the stored signer; no ERC-1271 check is present.

## Reviewer notes

### Mechanism

One call to the precompile is in the code (PUSH1 01, GAS, STATICCALL at pc 23382-23385); OpenZeppelin's ECDSA.recover is inlined, with ECDSAInvalidSignature (0xf645eedf) in its error path. The check at pc 23186-23257 loads slot 7, shifts it right 8 and masks an address (the same read as the signerWallet getter at pc 10273-10279), builds the eth-signed hash, recovers, and jumps to a revert with InvalidSignature (0x8baa579f) when the result differs. purchaseTokenWithToken (0x876efd39), purchaseNFTWithETH (0x77bd3b66) and purchaseNFTWithToken (0x8ac3a117) reach that check; changeSigner (0xaad2b723) requires the owner (pc 3325 to 0x55a0, revert 0x118cdaa7) and writes slot 7 = newSigner << 8 | buyEnable (pc 3478-3487). At the block: owner 0x6459…eb03 (23 bytes of EIP-7702 delegation code), signer 0x3088…16eb (no code), buyEnable true, ten rounds, the last ending 2024-12-10; createNewRound succeeds for the owner in eth_call at the block. Re-running a real purchase (tx 0x2b1443…, block 20719495) reverts 0x1425ea42 (FailedInnerCall) with the stored signer and 0x8baa579f (InvalidSignature) with slot 7 changed, and writing the same signer back keeps 0x1425ea42.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The precompile gets all gas (PUSH1 01 GAS STATICCALL), not a fixed 3,000, so the extra 3,100 gas of the change does not kill the call: not a fixed-gas issue.
- Ruled out: Neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code, so a signer account with code cannot answer in place of the key.
- Ruled out: The signature is checked in the same purchase call that uses it, not later against a signature another party already acted on.
- Ruled out: The recovered address is compared with the stored signer, not with the caller or a user named in the call, so it is not the account's own exit.
- Ruled out: purchaseWithClaim (0xade1721e) does not reach the signature check; it reverts with OnlyClaims (0x049809b1) for a stranger and is not a buyer's purchase.
- Ruled out: The address is not a proxy and its code is not verified on any source site, so this card rests on bytecode.
- Ruled out: Dormant, not closed: no round is open at the block, but the owner's createNewRound succeeds in eth_call at the block, so the signed path can be reopened.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
