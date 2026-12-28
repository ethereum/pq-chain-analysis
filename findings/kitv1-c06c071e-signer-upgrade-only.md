---
id: kitv1-c06c071e-signer-upgrade-only
format: 2
title: Lateral Lines mint signer is replaced only by an upgrade if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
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
- id: supplycheck
  source: '0x129a1663b8a538e8627e9e2a40321c1fa739ac6f'
  file: contracts/KitV1.sol
  line: 161
  has: require(tokenId < maxSupply, "Exceed the max supply");
  says: safeMint requires the next token id to be below maxSupply
  for:
  - what
- id: initialized
  storage: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: this proxy is initialized, so initialize cannot run again
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  fn: name()(string)
  is: Lateral Lines
  says: the collection's name is Lateral Lines
  for:
  - what
- id: signer
  storage: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  slot: '0x166'
  is: '0x000000000000000000000000af8b4c025b8ad35641168fe4fd527c7b73bb9ed1'
  says: this proxy's stored signer is 0xaf8b4c02...
  for:
  - notes
- id: salesplit
  call: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  fn: saleSplitter()(address)
  is: '0x3820B9b537C1Fb4E6ea5f1C973a5626a020de631'
  says: saleSplitter matches slot 0x164, which places _signer at 0x166
  for:
  - notes
- id: signercode
  code: '0xaf8b4c025b8ad35641168fe4fd527c7b73bb9ed1'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xaf8b4c025b8ad35641168fe4fd527c7b73bb9ed1'
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: maxsupply
  call: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  fn: maxSupply()(uint256)
  is: '20'
  says: this proxy's supply cap is 20
  for:
  - evidence-2
  - justification
  - what
- id: counter
  storage: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  slot: '0x168'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: the token counter is 20, the cap
  for:
  - evidence-2
  - justification
  - what
- id: last
  call: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  fn: ownerOf(uint256)(address)
  args:
  - '19'
  is: '0x3CCCddF0Ce8AAd34Cc80B115e67c33A7B652a52f'
  says: token 19, the 20th, is minted
  for:
  - evidence-2
  - what
- id: nextnone
  call: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  fn: ownerOf(uint256)(address)
  args:
  - '20'
  reverts_with: 'ERC721: invalid token ID'
  says: no token 20 exists
  for:
  - what
- id: adminslot
  storage: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  says: this proxy's admin is the ProxyAdmin 0x1f695ade...
  for:
  - action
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
  call: '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  fn: paused()(bool)
  is: 'false'
  says: the collection is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc06c071e540aeb90e2757364b6ad3705e5368761'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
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
- who: r-c06c071e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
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
  note: "tools/verify_card.py, another model, from --prepare: safeMint needs an ECDSA signature from _signer (KitV1.sol:125,144), set only in initialize (line 92), already run; cap 20 reached on node, so the path is dormant until an upgrade"
  claims: "b01dc352b3cfc233edaa1123ceb93cf4a55f4d43aab1707a7ddcfbecae5fa4c4"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint's ECDSA check, the spent supply (20 of 20) and the upgrade-only signer change are what the card says; its checks re-ran ok at the block."
  claims: "009bff1fc0443aac74a073723a206a222bc30e878a90635a30f9543a60d25e40"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer is set once in initialize (it has run) and only a ProxyAdmin upgrade replaces it; sold out at 20, no funds behind the signature, action starts with a verb. INFORMATIONAL and third-party hold."
  claims: "7925807db67d4faeb0ed5b9adde0986507ded7089b50ac0a0c6a038e6423a518"
related: []
---

## What happens

This NFT collection, Lateral Lines, mints to a buyer only with an ECDSA signature from its stored signing key. All 20 tokens are minted; an upgrade can reopen it. If the key's account takes real code, signed mints stop until an upgrade replaces the key, and buyers can't make it vouch.

## Evidence

- [safeMint](https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code) needs a signature that recovers to the stored signer, which only initialize sets, and it has run.
- [maxSupply](https://etherscan.io/address/0xc06c071e540aeb90e2757364b6ad3705e5368761#readProxyContract) is 20 and token 19, the 20th, is minted.

## Reviewer notes

### Mechanism

safeMint (KitV1, lines 136-168, reached through this proxy) requires _verifySigner(hash, signature, _signer) (line 144): the hash, prefixed as an Ethereum signed message, is recovered with ECDSA and compared with _signer (line 125). _signer is written only in initialize (line 92), guarded by initializer; slot 0 holds 1 at this proxy, so it has run. No other function writes _signer, so only an upgrade by the ProxyAdmin can change it. This proxy's stored signer (slot 0x166, next to saleSplitter and royaltySplitter in 0x164 and 0x165, which match their getters) is 0xaf8b4c02..., with no code and nonce 0. safeMint also requires tokenId < maxSupply (line 161); this proxy's maxSupply is 20 and its token counter (slot 0x168) is 20, so safeMint and the owner's airdrop (line 177) mint nothing under the current code. The EIP-1967 admin slot holds the ProxyAdmin 0x1f695ade..., whose owner 0x6bf283d7... has no code and 33 transactions sent; ProxyAdmin.upgrade can install code that reopens minting, so the path is dormant, not closed for good. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigner (lines 120-126) only compares the recovered address.
- Ruled out: a setter for the signer: _signer is written only at line 92 in initialize, which has run (slot 0 is 1).
- Ruled out: a pause: paused() is false at the block, but the supply cap closes minting anyway.
- Ruled out: a break with nobody migrating: the recovery uses the library's ecrecover with all gas, and no mint can run under the current code.
- Ruled out: the parent card's values: this copy's cap (20), counter (20), signer (0xaf8b4c02...) and splitters were read at this address; the copy at 0x7b41dd5d has its own card.
- Ruled out: holdings: the proxy holds no ETH at the block; mint payments go straight to the sale splitter (line 165).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
