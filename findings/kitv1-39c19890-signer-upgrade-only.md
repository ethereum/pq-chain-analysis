---
id: kitv1-39c19890-signer-upgrade-only
format: 2
title: U metaverse NFT mint signer is replaced only by an upgrade if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  name: KitV1
  code: verified
  code_url: https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code
  proxy_of: '0x129a1663b8a538e8627e9e2a40321c1fa739ac6f'
  copies: 4
  family: '0xfc1ea81db44e2de921b958dc92da921a18968ff3f3465bd475fb86dd1af03986'
  upgradeable: 'yes'
  admin: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the mint signer, or check its account has no real code, in any upgrade that reopens minting.
evidence_level: source
checks:
- id: ecdsa
  source: '0x129a1663b8a538e8627e9e2a40321c1fa739ac6f'
  file: contracts/KitV1.sol
  line: 125
  has: return hash.toEthSignedMessageHash().recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with the given account
  for:
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x129a1663b8a538e8627e9e2a40321c1fa739ac6f'
  file: contracts/KitV1.sol
  line: 144
  has: require(_verifySigner(hash, signature, _signer), "Invalid signature");
  says: safeMint requires a signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x129a1663b8a538e8627e9e2a40321c1fa739ac6f'
  file: contracts/KitV1.sol
  lines:
  - 80
  - 92
  has: _signer = config.signer;
  says: initialize, guarded by initializer, is where the signer is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: this proxy is initialized, so initialize cannot run again
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  slot: '0x166'
  is: '0x000000000000000000000000475fe60983ac05469f17c9047a522521f23d5227'
  says: the stored signer is 0x475fe609...
  for:
  - notes
- id: signercode
  code: '0x475fe60983ac05469f17c9047a522521f23d5227'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x475fe60983ac05469f17c9047a522521f23d5227'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: supplycheck
  source: '0x129a1663b8a538e8627e9e2a40321c1fa739ac6f'
  file: contracts/KitV1.sol
  line: 161
  has: require(tokenId < maxSupply, "Exceed the max supply");
  says: safeMint requires the next token id to be below maxSupply
  for:
  - what
- id: maxsupply
  call: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  fn: maxSupply()(uint256)
  is: '20'
  says: the supply cap is 20
  for:
  - evidence-2
  - justification
  - what
- id: counter
  storage: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  slot: '0x168'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: the token counter is 20, the cap
  for:
  - evidence-2
  - justification
  - what
- id: last
  call: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  fn: ownerOf(uint256)(address)
  args:
  - '19'
  is: '0xD8642E7c71E532B02FCdE5FF25DA2608e3Da5345'
  says: token 19, the 20th, is minted
  for:
  - evidence-2
  - what
- id: nextnone
  call: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  fn: ownerOf(uint256)(address)
  args:
  - '20'
  reverts_with: 'ERC721: invalid token ID'
  says: no token 20 exists
  for:
  - what
- id: upgrade
  selector: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  fn: upgrade(address,address)
  says: the proxy's admin contract has an upgrade function
  for:
  - action
  - what
- id: adminowner
  call: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  fn: owner()(address)
  is: '0x6bf283D7Bfc75959f93c2A8e5233936146DCb201'
  says: the proxy admin's owner is 0x6bf283d7...
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x6bf283d7bfc75959f93c2a8e5233936146dcb201'
  is: 33
  says: the admin's owner has sent 33 transactions, a live key
  for:
  - action
  - what
- id: paused
  call: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  fn: paused()(bool)
  is: 'false'
  says: the collection is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: name
  call: '0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a'
  fn: name()(string)
  is: U metaverse
  says: the collection's on-chain name
  for:
  - what
- id: "who-sends"
  source: "0x129a1663b8a538e8627e9e2a40321c1fa739ac6f"
  file: "contracts/KitV1.sol"
  line: 167
  has: "_safeMint(msg.sender, tokenId);"
  says: "safeMint acts for its sender: buyers send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-39c19890, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: #3181: KitV1 copy, INFORMATIONAL notice from its own reads: signer set only at setup, cap 20
    reached, live ProxyAdmin owner can upgrade; refuter agreed'
- who: "reader-125"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint checks ECDSA against _signer (KitV1.sol:125,144), which only initialize sets (line 92, slot 0 = 1); the 20-token cap is reached; ProxyAdmin.upgrade with a live owner reopens it"
  claims: "6292b2ee15c4e5123d8571ca79c09d13c050fec7103388f7bc0301ce8f679329"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint's ECDSA check (lines 125/144), the spent supply (20 of 20) and the only-upgrade signer change are what the card says; the checks re-ran ok at the block."
  claims: "0553fa6111dd657045251b86edcc60560cf8d193860995f333d1f9a7d9351e29"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks pass; the mint is a refused act (cap reached, no ETH held, payments go to a splitter), the signer is initialize-only, and a live ProxyAdmin owner can upgrade; INFORMATIONAL holds."
  claims: "524385cec1170b509293b1879ccb42381c46bb818f03c3d20d1b70a4da1be733"
related: []
---

## What happens

This NFT collection, U metaverse, mints to a buyer only with an ECDSA signature from its stored signing key. All 20 tokens are minted; an upgrade can reopen it. If the key's account takes real code, signed mints stop until an upgrade replaces the key, and buyers can't make it vouch.

## Evidence

- [safeMint](https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code) needs a signature that recovers to the stored signer, which only initialize sets, and it has run.
- [maxSupply](https://etherscan.io/address/0x39c19890608ed7d8ea0663b7d41fdbcaeac0ab0a#readProxyContract) is 20 and token 19, the 20th, is minted.

## Reviewer notes

### Mechanism

safeMint (KitV1, lines 136-168, reached through this proxy) requires _verifySigner(hash, signature, _signer) (line 144): the hash, prefixed as an Ethereum signed message, is recovered with ECDSA and compared with _signer (line 125). _signer is written only in initialize (line 92), guarded by initializer; storage slot 0 of this proxy holds 1, so it has run. No other function writes _signer, so only an upgrade through the ProxyAdmin can change it. This proxy's stored signer (slot 0x166) is 0x475fe609..., an account with no code and nonce 0. safeMint also requires tokenId < maxSupply (line 161); maxSupply here is 20 and the token counter (slot 0x168) is 20, so safeMint and the owner's airdrop (line 177) are closed under the current code. The proxy's admin is ProxyAdmin 0x1f695ade, whose owner 0x6bf283d7 has no code and has sent 33 transactions; ProxyAdmin.upgrade can install code that reopens minting, so the path is dormant, not closed for good. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigner (lines 120-126) only compares the recovered address.
- Ruled out: a setter for the signer: _signer is written only at line 92 in initialize, which has run on this proxy (slot 0 is 1).
- Ruled out: a pause: paused() is false at the block, but the supply cap closes minting anyway.
- Ruled out: a break with nobody migrating: the recovery goes through the library's ecrecover with all gas, and no mint can run under the current code.
- Ruled out: holdings: the proxy holds no ETH at the block; mint payments go straight to the sale splitter (line 165). Other KitV1 copies (0x7b41dd5d, cap 90) have their own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
