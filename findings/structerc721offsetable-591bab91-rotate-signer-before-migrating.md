---
id: structerc721offsetable-591bab91-rotate-signer-before-migrating
format: 2
title: NFT allowlist signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist minting stops once the signer's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x591bab91198128712e840387066cbca933b361e3'
  name: StructERC721Offsetable
  code: verified
  code_url: https://etherscan.io/address/0xf1339d689f879ac13957f89e43b123a3228d9efd#code
  proxy_of: '0xf1339d689f879ac13957f89e43b123a3228d9efd'
  copies: 4
  family: 9e9749a3355dedc0d743b6600a1ca54a
  upgradeable: 'no'
  admin: '0x03326bd768e29795c7252e06da92340dd42fd104'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setConfig before the current signer's account moves to real code.
evidence_level: source
checks:
- id: proxy
  source: '0x591bab91198128712e840387066cbca933b361e3'
  file: contracts/mint/mainnet/StructERC721Offsetable.sol
  line: 49
  has: address internal constant _IMPLEMENTATION_ADDRESS = 0xf1339d689f879AC13957f89e43b123A3228d9eFD;
  says: the proxy's implementation address is fixed in its code, with no way to change it
  for:
  - proxy_of
  - upgradeable
- id: impl
  call: '0x591bab91198128712e840387066cbca933b361e3'
  fn: implementation()(address)
  is: '0xf1339d689f879ac13957f89e43b123a3228d9efd'
  says: the proxy delegates every call to the fixed implementation
  for:
  - proxy_of
  - upgradeable
- id: ecdsa
  source: '0xf1339d689f879ac13957f89e43b123a3228d9efd'
  file: contracts/mint/base/ERC721Offsetable.sol
  lines:
  - 311
  - 314
  has: config.signer != ECDSAUpgradeable.recover(
  says: privateMint recovers the allowlist signature with ECDSA and reverts unless it matches the stored config.signer
  for:
  - evidence-1
  - justification
  - what
- id: status
  source: '0xf1339d689f879ac13957f89e43b123a3228d9efd'
  file: contracts/mint/base/ERC721Offsetable.sol
  lines:
  - 309
  - 310
  has: if (config.status != MintStatus.PRIVATE && config.status != MintStatus.BOTH)
  says: privateMint runs only when the status is PRIVATE or BOTH
  for:
  - what
- id: config
  call: '0x591bab91198128712e840387066cbca933b361e3'
  fn: config()(address,uint32,uint32,uint16,uint8,bool,bool,uint120,uint120)
  is:
  - '0xac3b38bb420e3fbc2208bd842b1b0e337458bb39'
  - 20
  - 0
  - 0
  - 0
  - false
  - false
  - 0
  - 0
  says: 'the stored signer, and status 0 (CLOSED) with both prices 0 and maxPerAddress 0: no mint is open at the
    block'
  for:
  - what
- id: rotate
  source: '0xf1339d689f879ac13957f89e43b123a3228d9efd'
  file: contracts/mint/base/ERC721Offsetable.sol
  lines:
  - 257
  - 263
  has: function setConfig(Config memory _config) external onlyOwner {
  says: setConfig lets the owner write a new config, the signer and the status included, and nothing locks it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x591bab91198128712e840387066cbca933b361e3'
  fn: owner()(address)
  is: '0x03326bd768e29795c7252e06da92340dd42fd104'
  says: the owner who can call setConfig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x03326bd768e29795c7252e06da92340dd42fd104'
  is: 75
  says: the owner account has sent transactions
  for:
  - action
  - what
- id: signer-eoa
  code: '0xac3b38bb420e3fbc2208bd842b1b0e337458bb39'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-fresh
  nonce: '0xac3b38bb420e3fbc2208bd842b1b0e337458bb39'
  is: 0
  says: the signer account has never sent a transaction, so the key is presumed still held
  for:
  - notes
- id: minted
  call: '0x591bab91198128712e840387066cbca933b361e3'
  fn: totalSupply()(uint256)
  is: 0
  says: no token was ever minted on this collection
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x591bab91198128712e840387066cbca933b361e3'
  is: 0
  says: the collection holds 0 ETH
  for:
  - notes
- id: payees
  call: '0x591bab91198128712e840387066cbca933b361e3'
  fn: payee(uint256)(address)
  args:
  - 0
  is: '0x03326bd768e29795c7252e06da92340dd42fd104'
  says: the owner is the first payee of the mint revenue splitter
  for:
  - whose
- id: splitter
  source: '0xf1339d689f879ac13957f89e43b123a3228d9efd'
  file: contracts/mint/base/ERC721Offsetable.sol
  line: 135
  has: __PaymentSplitter_init(_payees, _shares);
  says: mint revenue is split among the payees the deployer set
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-591bab91, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StructERC721Offsetable, an NFT proxy (verified implementation 0xf1339d...): its privateMint trusts
    one stored signer (config.signer), with no ERC-1271 path in the 23,528-byte code, and only the owner''s setConfig
    replaces the signer. PQ-17 migration notice, INFORMATIONAL (the row was LOW): nothing breaks until the signer''s
    account takes real code; the holder rotates first, an EIP-7702 delegation keeps working. The path is dormant
    at the block - status CLOSED (0), prices 0, maxPerAddress 0, totalSupply 0, 0 calls in 90 days, 0 ETH held -
    but not closed: setConfig has no lockable modifier (functionLocked[setConfig] is false) and the owner (0x03326bd7...,
    no code, nonce 75) can reopen allowlist minting with maxSupply 20 preserved, so the notice stands and states
    the dormancy. The signer 0xac3b38bb... has no code and nonce 0, presumed live. The row stands for 4 copies of
    this code; this card is this address''s own state. Refuter agreed with no objections (16 checks re-run); reader
    settled from the sheet.'
- who: "reader-80"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the proxy's implementation is fixed in its code (constant at line 49, implementation() re-read) and verified; privateMint recovers the allowlist signature with ECDSA over the buyer's address and requires the stored config.signer (implementation source lines 311-314 re-read), with no ERC-1271 selector anywhere in the 23,528-byte code (refuter check); setConfig is owner-only, writes the signer, status and prices, and nothing locks it, so the live owner (no code, 75 transactions) can reopen allowlist minting with maxSupply 20 preserved - the path is dormant (status 0, prices 0, maxPerAddress 0, totalSupply 0, 0 ETH) but not closed for good, which is exactly the line between this notice and the removed closed-mint rows. The signer 0xac3b38bb... is codeless with nonce 0, presumed live; PQ-17 and INFORMATIONAL fit (a stored key one function replaces; nothing breaks until that account takes real code; an EIP-7702 delegation keeps working). The signed message being only the buyer's address makes the mint signer the key at risk, and the action rightly goes to the owner who can set a new signer. whose left empty is honest. The header's proxy_of and upgradeable are stated with the checks that back them, as the format asks when the tool read nothing. No other card covers this address."
  claims: "9dcbf5d9a12a1e065cee900c44c2219a129dd65ebd0c60758265d3e8334b34d2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint recovers the buyer-address message with ECDSA against config.signer; the implementation is fixed in the proxy; setConfig rotates it; status off and totalSupply 0, as stated"
  claims: "9dcbf5d9a12a1e065cee900c44c2219a129dd65ebd0c60758265d3e8334b34d2"
related: []
---

## What happens

This collection lets allowlisted buyers mint with an ECDSA signature from one stored signer key. If that key's account takes real code, allowlist minting fails; an EIP-7702 delegation keeps working. Allowlist minting is switched off and nothing was ever minted; the owner can switch it on again.

## Evidence

- [privateMint](https://etherscan.io/address/0xf1339d689f879AC13957f89e43b123A3228d9eFD#code) recovers the signer of the buyer's address with ECDSA and compares it with the stored signer.
- [setConfig](https://etherscan.io/address/0xf1339d689f879AC13957f89e43b123A3228d9eFD#code) lets the owner replace the whole configuration, the signer included.

## Reviewer notes

### Mechanism

This address is a proxy with the implementation fixed in its code: implementation() returns 0xf1339d689f879ac13957f89e43b123a3228d9efd, and there is no way to change it. privateMint (ERC721Offsetable.sol lines 307-317) requires the status to be PRIVATE or BOTH, requires msg.value to equal privatePrice times amount, then computes ECDSAUpgradeable.recover(toEthSignedMessageHash(keccak256(abi.encodePacked(msg.sender))), signature) and reverts unless it equals config.signer, one stored address (struct Config, line 84). The signed message is only the buyer's address, so the key at risk is the project's mint signer, not a buyer's key. _mint (lines 335-346) also requires msg.sender == tx.origin and the supply and per-address caps. setConfig (lines 257-263) is onlyOwner and has no lockable modifier: it keeps revealed, maxSupply, bypassOffset and reserveAmount and writes the rest, the signer, status, prices and maxPerAddress included, so a live owner can always reopen allowlist minting with a new signer. commitMetadata locks only setProvenanceHash and setRevealed (lines 348-352). At block 26,438,999 the config is signer 0xac3b38bb420e3fbc2208bd842b1b0e337458bb39 (no code, nonce 0), maxSupply 20, status 0 (CLOSED), both prices 0 and maxPerAddress 0; totalSupply is 0 and the balance is 0 ETH. The owner 0x03326bd768e29795c7252e06da92340dd42fd104 has no code and 75 transactions. The splitter pays two payees, the owner and the fixed Struct address.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: privateMint calls ECDSAUpgradeable.recover only (lines 311-314), and the library ends at the ecrecover precompile (ECDSAUpgradeable.sol line 171).
- Ruled out: the path closed for good: the status is CLOSED and maxPerAddress is 0, but setConfig (lines 257-263) has no lockable modifier and writes the status, prices and maxPerAddress; the owner has no code and has sent 75 transactions.
- Ruled out: a fixed gas amount on the recovery: the library calls the precompile with all remaining gas (ECDSAUpgradeable.sol line 171), and the dossier lists no replays for this family.
- Ruled out: a signature another party already acted on: the allowlist signature is checked once, at the mint the buyer pays for; nothing paid relies on it before the check.
- Ruled out: the signer key unset or already a contract: it is a nonzero account without code at the block.
- Ruled out: a second effect on the same path: _mint (lines 335-346) reverts when msg.sender is not tx.origin, but an account with real code can send its own transaction and be tx.origin, so that gate is not a loss of its own and nothing about it is filed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
