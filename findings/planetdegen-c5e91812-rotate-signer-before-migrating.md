---
id: planetdegen-c5e91812-rotate-signer-before-migrating
format: 2
title: PlanetDegen's owner key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints need the owner's ECDSA signature; the key is replaceable and every mint is sold out
  until an upgrade.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  name: PlanetDegen
  code: verified
  code_url: https://etherscan.io/address/0x1fdab049401f5dec1d665e82883ae5cb454712d5#code
  proxy_of: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x168e254c417ba59cf6be9421f7c750cd9a2076b0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a replacement key before the owner's account takes real code.
evidence_level: source
checks:
- id: wl-sig
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  line: 1071
  has: require(_checkSigWL(msg.sender, sig), "User not whitelisted!");
  says: wlMint asks for the caller's whitelist signature before anything else
  for:
  - evidence-1
  - what
- id: wl-owner
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  lines:
  - 1100
  - 1104
  has: ) == owner();
  says: the whitelist signature must recover the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: og-sig
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  line: 1083
  has: require(_checkSigOG(msg.sender, sig), "User not whitelisted!");
  says: ogMint asks for the caller's OG signature the same way
  for:
  - what
- id: og-owner
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  lines:
  - 1093
  - 1097
  has: ) == owner();
  says: the OG signature must recover the stored owner too
  for:
  - what
- id: ecdsa-zero
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  lines:
  - 361
  - 364
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is an error, which EIP-8151 makes of an account with real code
  for:
  - what
- id: ecdsa-throw
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  lines:
  - 305
  - 308
  has: _throwError(error);
  says: recover reverts on that error instead of returning an address
  for:
  - what
- id: owner-read
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: owner()(address)
  is: '0x168E254C417BA59cF6BE9421f7c750cD9a2076b0'
  says: the key a voucher must recover is 0x168e... at the block
  for:
  - notes
- id: owner-code
  code: '0x168e254c417ba59cf6be9421f7c750cd9a2076b0'
  is: empty
  says: the owner account has no code, so its signatures recover today
  for:
  - what
- id: owner-nonce
  nonce: '0x168e254c417ba59cf6be9421f7c750cd9a2076b0'
  is: 19
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: owner-slot
  storage: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  slot: '0x0'
  is: '0x0000000000000000000d0501168e254c417ba59cf6be9421f7c750cd9a2076b0'
  says: the owner is the low 20 bytes of slot 0, packed with initialized and the supply 3333
  for:
  - notes
- id: supply
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: totalSupply()(uint256)
  is: 3333
  says: 3,333 tokens exist at the block
  for:
  - evidence-3
  - justification
  - what
- id: ogres
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: ogRes()(uint16)
  is: 444
  says: the reserve of 444 only lowers the whitelist cap below 3,333
  for:
  - what
- id: sale
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: getSalesStatus()(bool)
  is: true
  says: minting is switched on at the block
  for:
  - notes
- id: refused
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: wlMint(bytes)()
  args:
  - '0xcf0ad76833f1ce9e448b825b67e7084081d3da02a80054a37e3504b56256c3a3353475cbf6877744cff6aeae5b2beaa87383ef3500f7b2f9196d6119d6e420ea1c'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: User not whitelisted!
  says: a valid signature from another key is refused, so the gate is the stored owner
  for:
  - evidence-1
  - what
- id: accepted
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: wlMint(bytes)()
  args:
  - '0xcf0ad76833f1ce9e448b825b67e7084081d3da02a80054a37e3504b56256c3a3353475cbf6877744cff6aeae5b2beaa87383ef3500f7b2f9196d6119d6e420ea1c'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000d05017e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Request exceeds max supply!
  says: with the owner slot set to the signing key the signature passes and the cap blocks the mint
  for:
  - notes
- id: mint-cap
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: mint(uint256)()
  args:
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  reverts_with: Request exceeds max supply!
  says: the paid mint reverts on the supply cap before any payment is checked
  for:
  - evidence-3
  - what
- id: reserve
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  lines:
  - 1011
  - 1013
  has: function mintFromReserve(uint amount, address to) external onlyOwner {
  says: mintFromReserve mints to any recipient on the owner's own call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reserve-cap
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  line: 1013
  has: require(amount + tokenId < 3334);
  says: the direct mint is capped by the same 3,333 tokens
  for:
  - notes
- id: batch
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  line: 1017
  has: function batchMintFromReserve(uint[] memory amount, address[] memory to) external onlyOwner {
  says: the batch reserve mint is owner-only and needs no signature either
  for:
  - evidence-2
  - what
- id: reserve-blocked
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: mintFromReserve(uint256,address)()
  args:
  - 1
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  from: '0x168E254C417BA59cF6BE9421f7c750cD9a2076b0'
  reverts: true
  says: the owner's direct mint reverts on the same cap at the block
  for:
  - evidence-2
  - evidence-3
  - what
- id: admin-slot
  storage: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000168e254c417ba59cf6be9421f7c750cd9a2076b0'
  says: the proxy's admin is the same owner key
  for:
  - evidence-3
  - what
- id: impl-slot
  storage: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001fdab049401f5dec1d665e82883ae5cb454712d5'
  says: the proxy runs the verified PlanetDegen code at 0x1fdab049...
  for:
  - notes
- id: upgrade
  source: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  file: PlanetDegenProxy.sol
  line: 405
  has: function upgradeTo(address _newImplementation) external onlyAdmin {
  says: the admin can replace the implementation, which is the only way to reopen the mint
  for:
  - justification
  - what
- id: onlyadmin
  source: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  file: PlanetDegenProxy.sol
  lines:
  - 384
  - 386
  has: require(msg.sender == _getAdmin(), "Only Admin Function!");
  says: only the admin may call it
  for:
  - notes
- id: upgrade-ok
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: upgradeTo(address)()
  args:
  - '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  from: '0x168E254C417BA59cF6BE9421f7c750cD9a2076b0'
  is: []
  says: the owner key, as admin, can upgrade the proxy
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: gas
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  line: 361
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the builtin ecrecover, which gets all remaining gas
  for:
  - notes
- id: impl-code
  code: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  is: contract
  says: the implementation is a deployed contract
  for:
  - notes
- id: proxy-code
  code: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  is: contract
  bytes: 2713
  says: the address runs the 2,713-byte proxy
  for:
  - notes
- id: transfer-src
  source: '0x1fdab049401f5dec1d665e82883ae5cb454712d5'
  file: PlanetDegen.sol
  lines:
  - 157
  - 160
  has: function transferOwnership(address newOwner) external virtual onlyOwner {
  says: the source has transferOwnership, onlyOwner, so the key can be replaced
  for:
  - action
  - justification
- id: transfer-ok
  call: '0xc5e9181202026fcc60f79bd12d1b84aa0dd04c00'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x168E254C417BA59cF6BE9421f7c750cD9a2076b0'
  is: 0x
  says: the owner can hand ownership to a replacement key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r3-c5e91812, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: Reviewer notes, wording only, no claim affected: four ''Ruled out'' lines are cut mid-word at 163
    characters to stay under the 3,000-character cap (''no isValidSign'', ''do the ac'', ''reverts Reque'', ''call
    upgradeTo:''); they should be shortened rather than truncated, so a re-checker can read them. (the card was
    edited after this answer)'
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PlanetDegen proxy 0xc5e91812 (EIP-1967 to the verified implementation, admin the same owner key):
    whitelist and OG mints recover with ECDSA over the wallet and a type flag and require the recovered address
    to equal owner(), which transferOwnership replaces. Kept PQ-17, INFORMATIONAL: every mint is dormant at the
    block (all 3,333 tokens exist, the cap is hard-coded and no burn exists), so no direct twin does the act now
    and only an upgrade by the owner can reopen it; the key must rotate before its account takes real code. Fix:
    transferOwnership to a replacement key. Corrections from three refuters: re-patterned from PQ-19 because the
    reserve mint also reverts on the cap, the evidence now says the twin is closed, the transferOwnership claims
    carry a source and a call check, and four truncated notes lines were shortened.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation and admin slots, the two signed mints and their comparison with owner(), a refused signature and the gate passing under a slot override, the zero-recovery revert, the supply and cap reads, the reserve and batch mints reverting, the owner and its empty code and nonce, transferOwnership's source and call, upgradeTo and its admin guard, both ERC-1271 selectors absent, and the all-gas recovery. PQ-17 INFORMATIONAL follows: a stored owner key with a live setter whose migration stops the signed mints."
  claims: "39f2e24e3bf97f6aa8eabb273d0b4667b3df525606711b857496c51f1e4556bc"
related: []
---

## What happens

Whitelist and OG mints take only the owner's signature. If its account takes real code they revert; an EIP-7702 delegation still signs. No mint can create a token: all 3,333 exist, the cap is hard-coded, and only an upgrade reopens the path. The owner is a live key that can upgrade the proxy.

## Evidence

- [wlMint](https://etherscan.io/address/0x1fdab049401f5dec1d665e82883ae5cb454712d5#code) recovers the signer with ECDSA and accepts only the stored owner; a signature from another key is refused.
- [mintFromReserve](https://etherscan.io/address/0x1fdab049401f5dec1d665e82883ae5cb454712d5#code) is the owner-only twin, but it reverts on the same supply cap at the block, so the direct act is closed too.
- All 3,333 tokens exist, so no token can be minted; the [owner](https://etherscan.io/address/0x168e254c417ba59cf6be9421f7c750cd9a2076b0), also the proxy's admin, can only reopen it by upgrading.

## Reviewer notes

### Mechanism

wlMint (PlanetDegen.sol 1069-1079) requires minting enabled and then _checkSigWL(msg.sender, sig) (1071), which recovers keccak256(abi.encodePacked(wallet, uint256(1))) under the eth_sign prefix with OpenZeppelin ECDSA and returns whether the result equals owner() (1100-1105); ogMint (1081-1091) does the same with the OG message (1093-1098). ECDSA.recover reverts when the precompile returns nothing (305-308, 361-364), which is what EIP-8151 makes it do for an account with real code. owner() is _owner in storage slot 0, set by initialize (997-1009) and replaced by transferOwnership (157-166); at the block it is 0x168e254c..., an account with no code and nonce 19. The owner's direct twin: mintFromReserve (1011-1015, onlyOwner) and batchMintFromReserve (1017-1056) mint the same tokens to any recipient with no signature. Every mint is capped: mint (1061), ogMint (1085), mintFromReserve (1013) and batchMintFromReserve (1053) require amount + totalSupply < 3334, and wlMint (1073) requires totalSupply < 3333 - ogRes; totalSupply is 3333, ogRes is 444, _mint only increments totalSupply (883-886) and no function burns. Only an upgrade reopens it: the proxy's EIP-1967 admin slot holds the same 0x168e254c..., which may call upgradeTo (PlanetDegenProxy.sol 384-387, 405-407).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner whose account has real code: the recovered address is compared with owner() (1104, 1097) and the code has no
- Ruled out: the direct twin: mintFromReserve and batchMintFromReserve are owner-only but revert at the block on the same supply cap, so the owner cannot do the
- Ruled out: the owner unset or already an account with real code: owner() is 0x168e... at the block, its code is empty and its nonce is 19.
- Ruled out: a live signed mint: a valid signature from another key is refused; with the owner slot set to that key the same call passes the gate and reverts
- Ruled out: closed for good: all 3,333 tokens exist and no function raises the cap or lowers the supply, but the admin is the owner key, which can call
- Ruled out: a fixed gas amount: the code calls the builtin ecrecover (361), which gets all remaining gas, so this is not a gas finding.
- Ruled out: another party's signature re-checked later: each voucher is checked in the call that uses it, not later.
- Ruled out: a replay: the dossier's record holds none for this address, so the card rests on source and calls.
- Ruled out: the implementation 0x1fdab049...: it was never initialized on its own; this card is about the proxy in use, initialized with 3,333 tokens minted.
- Ruled out: a live mint at the block: totalSupply is 3,333 of 3,333 and every mint, signed or direct, reverts on the cap; only an upgrade can reopen it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
