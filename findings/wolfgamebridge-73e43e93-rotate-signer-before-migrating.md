---
id: wolfgamebridge-73e43e93-rotate-signer-before-migrating
format: 2
title: WolfGameBridge mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints work until the stored signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  name: WolfGameBridge
  code: verified
  code_url: https://etherscan.io/address/0x62074e272aeff86303062ba3a7a97e51a947972e#code
  proxy_of: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with updateSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062074e272aeff86303062ba3a7a97e51a947972e'
  says: the proxy runs WolfGameBridge at 0x62074e27
  for:
  - what
- id: impl-then
  storage: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062074e272aeff86303062ba3a7a97e51a947972e'
  at: 26368559
  says: the proxy ran the same implementation just before the cited mint
  for:
  - evidence-2
- id: recover
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  lines:
  - 63
  - 67
  has: address _recoveredAddress = ECDSA.recover(
  says: mint recovers the signer of the caller and mintId with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 68
  has: require(signerAddress == _recoveredAddress, "Invalid signature");
  says: the recovered address must be the stored signer, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa148
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: recip
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 74
  has: recipients[0] = msg.sender;
  says: the minted token goes to the caller
  for:
  - what
  - whose
- id: migrate
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 78
  has: woolfGen2.migrate(recipients, tokenIds);
  says: mint has the Wolf Gen2 contract issue the token
  for:
  - what
  - whose
- id: gen2-name
  call: '0x9e8db19882f365fbdc95a98ff28201182e360ccb'
  fn: name()(string)
  args: []
  is: Wolf Gen2
  says: the contract the bridge mints through is the Wolf Gen2 token
  for:
  - what
- id: gen2
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: woolfGen2()(address)
  args: []
  is: '0x9e8db19882F365FBDc95a98fF28201182e360Ccb'
  says: the bridge mints through 0x9e8db198
  for:
  - what
- id: setter
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 88
  has: function updateSignerAddress(address newSignerAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-write
  source: '0x62074e272aeff86303062ba3a7a97e51a947972e'
  file: contracts/abstract-migration/WolfGameBridge.sol
  line: 90
  has: signerAddress = newSignerAddress;
  says: updateSignerAddress writes the stored signer
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: owner()(address)
  args: []
  is: '0x31D97c2fB910232C9B458eFf69a9fc1267e39765'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
  is: empty
  says: the owner is a key without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
  min: 297
  says: the owner key has sent transactions, so it is live
  for:
  - action
  - justification
- id: signer
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: signerAddress()(address)
  args: []
  is: '0x621497209057bb725418eBf39A5D738FebAA3075'
  says: the stored signer at the block
  for:
  - justification
- id: signer-code
  code: '0x621497209057bb725418ebf39a5d738febaa3075'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - justification
- id: minted
  call: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  fn: mintIds(uint256)(uint256)
  args:
  - '4570'
  is: '26208'
  says: the cited mint's mintId 4570 is recorded with token 26208
  for:
  - evidence-2
- id: tx
  tx: '0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73'
  to: '0x73e43e93078f3a03d86891a811d81f111e17f879'
  ok: true
  says: a real mint to this proxy succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-73e43e93, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WolfGameBridge proxy: mints need the stored signer''s ECDSA signature, no ERC-1271; the live owner
    (codeless, 297+ txs) can replace it with updateSignerAddress. INFORMATIONAL PQ-17; related to this address''s
    LOW sender-gas-limits card. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ECDSA.recover == signerAddress (WolfGameBridge.sol:63-68), updateSignerAddress (88-90) is onlyOwner with a live EOA owner; mints ran recently"
  claims: "2939e54ce20b73271020d52df9e4f973d4ea17c179d60e7588c5de76024b81ac"
related: []
---

## What happens

WolfGameBridge mints a Wolf Gen2 NFT to a caller who presents an ECDSA signature from the stored signer. If that signer's account takes real code, every mint is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x62074e272aeff86303062ba3a7a97e51a947972e#code) recovers the signer with ECDSA and requires the stored signerAddress; updateSignerAddress lets the owner replace it.
- [A mint](https://etherscan.io/tx/0x01a0826823fa8562c8301fc3c43f580ef65773cc998c69f2467c00cbd752ba73) through this proxy succeeded at block 26,368,560, so the signed path is in use.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) delegates to WolfGameBridge at 0x62074e27. mint (WolfGameBridge.sol 60-79) refuses a used mintId (61), hashes the caller and mintId (63), recovers the signer with OpenZeppelin ECDSA.recover (64-67, ecrecover at ECDSA.sol 148), requires it to equal signerAddress (68), records the mintId and calls woolfGen2.migrate to send the next token id to the caller (70-78). updateSignerAddress (88-91, onlyOwner) writes a new non-zero signerAddress; _authorizeUpgrade (95) is onlyOwner too. At block 26,438,999 the signer is 0x62149720...3075 (no code, nonce 0, a key that signs off-chain), the owner is 0x31d97c2f...9765 (no code, nonce 297, a live key), woolfGen2 is 0x9e8db198...0Ccb (name() 'Wolf Gen2') and currentTokenId is 26,254, above the 24,689 set at initialize. Under EIP-8151 a signer account with real code recovers nothing, so line 68 reverts every mint until the owner calls updateSignerAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: WolfGameBridge.sol and its imports contain no isValidSignature; mint has only the ECDSA check (60-79).
- Ruled out: the signer already being a contract or unset: signerAddress is 0x621497209057bb725418eBf39A5D738FebAA3075, with no code at the block.
- Ruled out: an owner that cannot act: owner 0x31d97c2f...9765 has no code and has sent 297 transactions by the block.
- Ruled out: the implementation 0x62074e27 as the card's address: it disables initializers in its constructor (line 25); this proxy is the address in use (mint tx 0x01a08268 to it).
- Ruled out: breaking by itself: no gas amount is fixed in the code (recovery and proxy forward all gas); a tight sender gas limit on a real mint is a separate rated finding on this address (wolfgamebridge-73e43e93-sender-gas-limits), not folded in here.
- Ruled out: whether Wolf Gen2 lets anyone else mint or migrate without this bridge was not read (its code is unverified here); the card makes no claim about other paths in that contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
