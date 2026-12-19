---
id: thetentaverse-dd7d4bd3-rotate-signer-before-migrating
format: 2
title: 'Dormant Tentaverse sale: a future signer must rotate before taking real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  name: TheTentaverse
  code: verified
  code_url: https://etherscan.io/address/0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signer whose account stays an EOA, or replace it with setSigner before that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  file: contracts/Blimpie/Signed.sol
  line: 32
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  file: contracts/Blimpie/Signed.sol
  line: 36
  has: return extracted == _signer;
  says: the recovered address must equal the one stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  file: contracts/Blimpie/Signed.sol
  lines:
  - 22
  - 24
  has: function setSigner( address signer ) external onlyOwner{
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  file: contracts/TheTentaverse.sol
  lines:
  - 56
  - 57
  has: verifySignature( quantity.toString(), signature );
  says: mint checks the signature while isVerified is true
  for:
  - evidence-1
  - what
- id: setactive
  source: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  file: contracts/TheTentaverse.sol
  lines:
  - 83
  - 87
  has: function setActive(bool isActive_, bool isVerified_) external onlyDelegates{
  says: a delegate opens or closes the sale and turns the signature check on or off
  for:
  - what
- id: active
  call: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  fn: isActive()(bool)
  args: []
  is: false
  says: the sale is closed at the block
  for:
  - evidence-2
  - what
- id: verified
  call: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  fn: isVerified()(bool)
  args: []
  is: true
  says: the signature check is on
  for:
  - what
- id: supply
  call: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no token has been minted
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the signer slot (slot 9 by the layout) is empty: no signer is set'
  for:
  - evidence-2
  - what
- id: owner
  call: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  fn: owner()(address)
  args: []
  is: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  min: 1
  says: 'the owner has sent transactions: a live key'
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: delegate
  call: '0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638'
  fn: isDelegate(address)(bool)
  args:
  - '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  from: '0xcbd9087bc13ed74994824e927aae5f58de780d3f'
  is: true
  says: the owner is a delegate and can call setActive
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dd7d4bd3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheTentaverse NFT: its mint checks an ECDSA signature recovered to one stored signer (slot 9),
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if a signer''s account
    takes real code, and the owner, a live account without code and a delegate, can set a signer with setSigner.
    Dormant at the block: no signer set, sale closed, nothing minted; the owner can reopen it. The refuter agreed
    on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers with ECDSA and compares to the stored _signer (Signed.sol:32,36), owner-only setSigner (22-24); node shows isActive false, slot 9 zero, owner a live EOA delegate"
  claims: "bb57d29e158949956ec9b77903f6fc838e6c22ad83fcbaae9027766aa3b3322c"
related: []
---

## What happens

Public mints of The Tentaverse NFT need a signature from one stored signer key while the check is on. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The sale is closed, no signer is set and nothing is minted; the owner can set one and reopen it.

## Evidence

- [mint](https://etherscan.io/address/0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638#code) recovers the signature with ECDSA and requires it to match the one stored signer, which setSigner replaces.
- The [contract](https://etherscan.io/address/0xdd7d4bd379450ef23a3b902f44b4cdb7b3331638#readContract) reports isActive false and totalSupply 0, and its signer storage is empty.

## Reviewer notes

### Mechanism

mint (TheTentaverse.sol 49-62) requires isActive, then, while isVerified is true, calls verifySignature (Signed.sol 39-42): createHash binds the contract, msg.sender, the quantity and a stored secret; getSigner recovers it with OpenZeppelin ECDSA (line 32) and isAuthorizedSigner compares it with the stored _signer (line 36). setSigner (lines 22-24) is onlyOwner. Storage layout: _name 0, _symbol 1, _offset 2, _owners 3, _tokenApprovals 4, _operatorApprovals 5, Ownable _owner 6 (read: the owner), _delegates 7, _secret 8, _signer 9 (read: zero), MAX_ORDER 10 (20), MAX_SUPPLY 11 (6676), PRICE 12 (1 ETH). With _signer zero no signature passes (OpenZeppelin recover reverts on a zero result). The owner is an EOA with nonce 114 and is a delegate, so it can set a signer and call setActive (lines 83-87) to open the sale, or turn isVerified off so mint needs no signature. Delegates can also mint with mintTo (lines 65-81) without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isAuthorizedSigner only compares the recovered address (Signed.sol line 36).
- Ruled out: a path closed for good: the owner is a live EOA (nonce 114, no code) that can call setSigner and setActive.
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile, and the signature is checked in the same call that mints, never later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
