---
id: kitv1-7a57a03f-signer-upgrade-only
format: 2
title: Discipline NFT mint signer needs an upgrade to change if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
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
  storage: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize cannot run again
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  slot: '0x166'
  is: '0x000000000000000000000000daa71aaae256d39b961b2df6e11903c6f7359799'
  says: the stored signer is 0xdaa71aaa...
  for:
  - notes
- id: signercode
  code: '0xdaa71aaae256d39b961b2df6e11903c6f7359799'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xdaa71aaae256d39b961b2df6e11903c6f7359799'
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
  call: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  fn: maxSupply()(uint256)
  is: '20'
  says: the supply cap is 20
  for:
  - evidence-2
  - justification
  - what
- id: counter
  storage: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  slot: '0x168'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: the token counter is 20, the cap
  for:
  - evidence-2
  - justification
  - what
- id: last
  call: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  fn: ownerOf(uint256)(address)
  args:
  - '19'
  is: '0xf3d0E50d24cD6f3F1C02Cabf6508E66d07E270a0'
  says: token 19, the 20th, is minted
  for:
  - evidence-2
  - what
- id: nextnone
  call: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  fn: ownerOf(uint256)(address)
  args:
  - '20'
  reverts_with: 'ERC721: invalid token ID'
  says: no token 20 exists
  for:
  - what
- id: adminslot
  storage: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  says: the proxy's admin is the ProxyAdmin 0x1f695ade...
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
  call: '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
  fn: paused()(bool)
  is: 'false'
  says: the collection is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a57a03f679e4c82276f58f7ef137e664ce17af6'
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
- who: r-7a57a03f, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: safeMint checks only ECDSA against _signer (KitV1.sol:125,144), set only in initialize (:92, run); supply 20/20 minted, so dormant; ProxyAdmin upgrade by a live owner reopens it"
  claims: "39e0039725e845b816434d6954f9cec855fab12a61c65d4819e743529cdaa13c"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint's ECDSA check, the spent supply (20 of 20) and the upgrade-only signer change are what the card says; its checks re-ran ok at the block."
  claims: "104bfd2cfd7f0fc7360b7f6adeb80ddefe44afa75ea8fc80f2a2f99e8754a4e2"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer in slot 0x166 is codeless, set only in initialize; only the ProxyAdmin owner's upgrade replaces it (checked); 20 of 20 minted, no ETH held; INFORMATIONAL and third-party hold; 22 checks ok"
  claims: "94e6ffa5a44ee129ca91c2970f222129d790df712df5a50e938962f37150cb52"
related: []
---

## What happens

This NFT collection mints to a buyer only with an ECDSA signature from its stored signing key. All 20 tokens are minted; an upgrade can reopen it. If the key's account takes real code, signed mints stop until an upgrade replaces the key, and buyers can't make it vouch. A 7702 delegation works.

## Evidence

- [safeMint](https://etherscan.io/address/0x129a1663b8a538e8627e9e2a40321c1fa739ac6f#code) needs a signature that recovers to the stored signer, which only initialize sets, and it has run.
- [maxSupply](https://etherscan.io/address/0x7a57a03f679e4c82276f58f7ef137e664ce17af6#readProxyContract) is 20 and token 19, the 20th, is minted.

## Reviewer notes

### Mechanism

safeMint (KitV1, lines 136-168, reached through this proxy) requires _verifySigner(hash, signature, _signer) (line 144): the prefixed hash is recovered with ECDSA and compared with _signer (line 125). _signer is written only in initialize (line 92), guarded by initializer; slot 0 holds 1 here, so it has run and cannot run again. No other function writes _signer, so only an upgrade by the ProxyAdmin changes it. The stored signer 0xdaa71aaa... (slot 0x166, located by slots 0x164 and 0x165 matching saleSplitter and royaltySplitter) has no code and nonce 0. safeMint also requires tokenId < maxSupply (line 161); maxSupply is 20, set only in initialize (line 90), and the token counter (slot 0x168) is 20, so safeMint and the owner's airdrop (line 177) are closed under the current code. The EIP-1967 admin slot holds ProxyAdmin 0x1f695ade..., whose owner 0x6bf283d7... has no code and has sent 33 transactions; ProxyAdmin.upgrade can install code that reopens minting, so the path is dormant, not closed for good. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySigner (lines 120-126) only compares the recovered address.
- Ruled out: a setter for the signer: _signer is written only at line 92 in initialize, which has run here (slot 0 is 1).
- Ruled out: a pause: paused() is false at the block, but the supply cap closes minting anyway.
- Ruled out: a break with nobody migrating: the recovery uses the library's ecrecover with all gas, and no mint can run under the current code.
- Ruled out: holdings: the proxy holds no ETH at the block; mint payments go straight to the sale splitter (line 165). Other KitV1 copies, such as 0x7b41dd5d, have their own state and card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
