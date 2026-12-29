---
id: kitv1-7b41dd5d-signer-upgrade-only
format: 2
title: PlayMix Kit mint signer can only be replaced by an upgrade if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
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
  storage: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize cannot run again
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  slot: '0x166'
  is: '0x0000000000000000000000006cb7c2ba7256a9ee5d900cd5f31b21c9b08c876b'
  says: the stored signer is 0x6cb7c2ba...
  for:
  - notes
- id: signercode
  code: '0x6cb7c2ba7256a9ee5d900cd5f31b21c9b08c876b'
  is: empty
  says: the signer's account has no code at the block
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
  call: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  fn: maxSupply()(uint256)
  is: '90'
  says: the supply cap is 90
  for:
  - evidence-2
  - justification
  - what
- id: counter
  storage: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  slot: '0x168'
  is: '0x000000000000000000000000000000000000000000000000000000000000005a'
  says: the token counter is 90, the cap
  for:
  - evidence-2
  - justification
  - what
- id: last
  call: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  fn: ownerOf(uint256)(address)
  args:
  - '89'
  is: '0xA801156a610b74A71a1d93543782f1c495D5e4E2'
  says: token 89, the 90th, is minted
  for:
  - evidence-2
  - what
- id: nextnone
  call: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  fn: ownerOf(uint256)(address)
  args:
  - '90'
  reverts_with: 'ERC721: invalid token ID'
  says: no token 90 exists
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
  call: '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
  fn: paused()(bool)
  is: 'false'
  says: the collection is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9'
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
- who: r-7b41dd5d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only, INFORMATIONAL: the signer is set only at setup, so only an upgrade
    replaces it; minting is dormant with all 90 tokens minted; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint checks ECDSA against _signer (KitV1.sol:125,144), set only in initialize (:92, slot 0 = 1); maxSupply 90 and counter 90 make the path dormant until an upgrade"
  claims: "9233d0f740bf88c02379eb1cfcee332d3234db5c5e8a25f269c7aaf9c70cf941"
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint checks ECDSA against _signer (KitV1.sol:125,144), written only in initialize (:92, slot 0 = 1); maxSupply 90 and counter 90 make it dormant until a ProxyAdmin upgrade"
  claims: "8e3148a20139029ae162fe524d5f918f003bfcae28cf11433c0df61a0258bb91"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: all 90 tokens minted, no ETH held, so only a reopened mint is lost; unfixed third-party holds (signer set once, only a ProxyAdmin upgrade replaces it). Action starts with a verb."
  claims: "749f2881af7059ba12be540c111d26dc6582fa6168f91f8dc70f4736b6df5e0d"
related: []
---

## What happens

This NFT collection mints to a buyer only with an ECDSA signature from its stored signing key. All 90 tokens are minted; an upgrade can reopen it. If the key's account takes real code, signed mints stop until an upgrade replaces the key, and buyers can't make it vouch. A 7702 delegation works.

## Evidence

- [safeMint](https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code) needs a signature that recovers to the stored signer, which only initialize sets, and it has run.
- [maxSupply](https://etherscan.io/address/0x7b41dd5deb55c2579bcc05ccccdbdcaf2f7d21c9#readProxyContract) is 90 and token 89, the 90th, is minted.

## Reviewer notes

### Mechanism

safeMint (KitV1, lines 136-168, reached through the proxy) requires _verifySigner(hash, signature, _signer) (line 144): the hash, prefixed as an Ethereum signed message, is recovered with ECDSA and compared with _signer (line 125). _signer is written only in initialize (line 92), which is guarded by initializer; storage slot 0 holds 1, so it has run and cannot run again. No other function writes _signer, so only an upgrade by the ProxyAdmin can change it. The stored signer 0x6cb7c2ba... (slot 358, located by slots 356 and 357 matching saleSplitter and royaltySplitter) has no code and has sent no transaction. safeMint also requires tokenId < maxSupply (line 161); maxSupply is 90, set only in initialize (line 91), and the token counter (slot 360) is 90, so both safeMint and the owner's airdrop (capped at line 177) are closed under the current code. The proxy's admin is a ProxyAdmin whose owner is an account with no code and 33 transactions sent; ProxyAdmin.upgrade can install new code that reopens minting, so the path is dormant, not closed for good. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigner (lines 120-126) only compares the recovered address.
- Ruled out: a setter for the signer: _signer is written only at line 92 in initialize, which has run (slot 0 is 1).
- Ruled out: a pause: paused() is false at the block, but the supply cap closes minting anyway.
- Ruled out: a break with nobody migrating: the recovery goes through the library's ecrecover call with all gas, and no mint can run under the current code.
- Ruled out: holdings: the proxy holds no ETH at the block; mint payments go straight to the sale splitter (line 165).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
