---
id: packv1-8fb4e11d-signer-upgrade-only
format: 2
title: The Field's mint signer key can be replaced only by a proxy upgrade
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  name: PackV1
  code: verified
  code_url: https://etherscan.io/address/0x3db6dfd1de9e9004757c74be4a057a07d6447b55#code
  proxy_of: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that sets a new signer before reopening minting if the signer's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  line: 125
  has: return hash.toEthSignedMessageHash().recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with one account
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  line: 144
  has: require(_verifySigner(hash, signature, _signer), "Invalid signature");
  says: safeMint reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  line: 92
  has: _signer = config.signer;
  says: the signer is written in initialize
  for:
  - action
  - evidence-1
  - what
- id: initialized
  storage: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized, so initialize cannot run again
  for:
  - what
- id: signer
  storage: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  slot: '0x166'
  is: '0x000000000000000000000000d7a897a0b3d9865d9703f6ded790ead554d94f10'
  says: the stored signer of this proxy
  for:
  - what
- id: signercode
  code: '0xd7a897a0b3d9865d9703f6ded790ead554d94f10'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: no1271
  selector: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: counter
  storage: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  slot: '0x168'
  is: '0x0000000000000000000000000000000000000000000000000000000000000014'
  says: the token counter is 20
  for:
  - evidence-2
  - justification
  - what
- id: maxsupply
  call: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  fn: maxSupply()(uint256)
  is: '20'
  says: the cap is 20 tokens
  for:
  - evidence-2
  - justification
  - what
- id: cap
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  line: 161
  has: require(tokenId < maxSupply, "Exceed the max supply");
  says: safeMint reverts once the counter reaches maxSupply
  for:
  - what
- id: minted19
  call: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  fn: ownerOf(uint256)(address)
  args:
  - '19'
  is: '0xc9849b14b0cb14c7c7ea91b76a76060190bf83ee'
  says: token 19, the twentieth, exists
  for:
  - what
- id: none20
  call: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  fn: ownerOf(uint256)(address)
  args:
  - '20'
  reverts_with: 'ERC721: invalid token ID'
  says: no token 20 exists
  for:
  - what
- id: adminslot
  storage: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  says: the proxy's EIP-1967 admin
  for:
  - action
  - evidence-2
- id: getadmin
  call: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  is: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  says: the admin is a ProxyAdmin that controls this proxy
  for:
  - action
  - evidence-2
- id: adminowner
  call: '0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47'
  fn: owner()(address)
  is: '0x6bf283d7bfc75959f93c2a8e5233936146dcb201'
  says: the ProxyAdmin's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x6bf283d7bfc75959f93c2a8e5233936146dcb201'
  min: 33
  says: the ProxyAdmin's owner has sent 33 transactions
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: airdrop-onlyowner
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  lines:
  - 170
  - 174
  has: onlyOwner
  says: airdrop is owner-only and takes no signature
  for:
  - what
- id: airdrop-mints
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  line: 183
  has: _safeMint(recipients[i], tokenId);
  says: airdrop mints tokens directly
  for:
  - what
- id: airdrop-cap
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: contracts/PackV1.sol
  line: 177
  has: (tokenId + recipients.length) <= maxSupply
  says: airdrop is capped by maxSupply
  for:
  - what
- id: who-sends
  source: '0x3db6dfd1de9e9004757c74be4a057a07d6447b55'
  file: 'contracts/PackV1.sol'
  line: 145
  has: 'require(_verifyHash(hash, msg.sender, nonce), "Invalid hash");'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-8fb4e11d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the owner''s airdrop (lines 170-186) mints with no signature; the card should say the
    paid mint (safeMint) accepts only the signer''s ECDSA signature; what-2: ''every mint fails'' is too broad;
    only the paid safeMint fails, while the owner''s airdrop does not use the signer (both are capped at maxSupply
    20) (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PackV1 EIP-1967 proxy The Field (added for removed implementation 0x3db6dfd1): safeMint needs an
    ECDSA signature from a signer only initialize writes (no ERC-1271 path), so only a proxy upgrade replaces it.
    Moved from rotate-signer to signer-upgrade-only (PQ-17, INFORMATIONAL, re-rated from LOW). Dormant: 20 of 20
    minted, maxSupply fixed; the live ProxyAdmin owner can upgrade. Refuter objected that the owner''s airdrop mints
    unsigned, so ''every mint'' was too broad; the card now names safeMint only, with the refuter''s airdrop checks;
    resubmitted and accepted.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: safeMint ECDSA vs signer only initialize writes, airdrop unsigned, sold out 20/20, live ProxyAdmin owner. Dormant signer-upgrade-only INF fits."
  claims: "77176eb5fd93097171868bf7f637c763977b8c62fe00d7f08160d2b5ffaa0b51"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; only an upgrade replaces the key; nothing already paid or owed waits on it"
  claims: "019c7751df41c8c59170050308d48ed689dec35a06d899c549e8e29b23a4d1d8"
related: []
---

## What happens

The Field's paid mint, safeMint, needs an ECDSA signature from one stored key that only an upgrade can replace; the owner's airdrop needs none. If that key's account takes real code, safeMint fails. All 20 tokens are minted; only an upgrade can reopen the sale. Minters can't make the key vouch.

## Evidence

- [safeMint](https://etherscan.io/address/0x3db6dfd1de9e9004757c74be4a057a07d6447b55#code) requires the recovered address to equal the signer set once in initialize, with no ERC-1271 path.
- The [proxy](https://etherscan.io/address/0x8fb4e11d1bd29923ee1ed479649403a152ddc5f9#code) has minted 20 of 20 tokens; its ProxyAdmin, owned by an account with 33 transactions, can upgrade it.

## Reviewer notes

### Mechanism

safeMint (PackV1.sol lines 136-168, whenNotPaused) requires msg.sender == tx.origin, then _verifySigner (line 125) recovers the signature with OpenZeppelin ECDSA and compares it with the private _signer (line 144). _signer is written only in initialize (line 92), which ran (slot 0 = 1). It sits in slot 358 at 0xd7a897a0b3d9865d9703f6ded790ead554d94f10, an account with no code and nonce 0. Line 161 requires tokenId < maxSupply; the counter (slot 360) is 20 and maxSupply is 20, so every safeMint reverts today. airdrop (owner only) is bound by the same cap. No function sets maxSupply or _signer after initialize, so only an upgrade reopens minting or replaces the key. The EIP-1967 admin slot holds ProxyAdmin 0x1f695ade5e13b8d7bdc41f5340c090cbfcd4eb47, whose owner() is 0x6bf283d7bfc75959f93c2a8e5233936146dcb201, an account with no code and nonce 33; ProxyAdmin.upgrade is onlyOwner. paused() is false and owner() of the proxy is the same account. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: _signer is written only at line 92 in initialize; the contract is initialized (slot 0 = 1) and has no reinitializer.
- Ruled out: an ERC-1271 path for a signer with code: the implementation holds no isValidSignature(bytes32,bytes) selector, and recover goes straight to ecrecover.
- Ruled out: a live sale: the counter equals maxSupply (20) and ownerOf(20) reverts; no function raises maxSupply, so the path is dormant, not closed for good, because the live ProxyAdmin owner can upgrade.
- Ruled out: the row's old issue rotate-signer-before-migrating: no function replaces the key, so it is signer-upgrade-only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
