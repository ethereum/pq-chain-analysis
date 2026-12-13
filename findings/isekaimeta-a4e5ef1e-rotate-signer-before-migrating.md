---
id: isekaimeta-a4e5ef1e-rotate-signer-before-migrating
format: 2
title: Isekai Meta mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the mint signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  name: IsekaiMeta
  code: verified
  code_url: https://etherscan.io/address/0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b#code
  copies: 2
  family: 055368fd33b4391b60da02304dfc7e24
  upgradeable: 'no'
  admin: '0x017f26a2fa1bdf5578ee279da718b8cb37854a32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a mint signer whose account has no real code before reopening a sale, and replace it with setSigner
  before it moves.
evidence_level: source
checks:
- id: verify
  source: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  file: IsekaiMeta.sol
  lines:
  - 274
  - 281
  has: _signer ==
  says: the recovered ECDSA signer of (msg.sender, phase) must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: raffle
  source: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  file: IsekaiMeta.sol
  line: 106
  has: if (!_verifySignature(signature, 'RAFFLE')) revert InvalidSignature();
  says: raffleMint requires the signer's signature
  for:
  - what
- id: summon
  source: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  file: IsekaiMeta.sol
  line: 122
  has: if (!_verifySignature(signature, 'SUMMON')) revert InvalidSignature();
  says: summonMint requires the signer's signature
  for:
  - what
- id: public
  source: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  file: IsekaiMeta.sol
  line: 141
  has: if (!_verifySignature(signature, 'PUBLIC')) revert InvalidSignature();
  says: publicMint requires the signer's signature
  for:
  - what
- id: setsigner
  source: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  file: IsekaiMeta.sol
  lines:
  - 175
  - 177
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner sets a new signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setstate
  source: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  file: IsekaiMeta.sol
  lines:
  - 182
  - 186
  has: function setSaleState(uint256 newSaleState) external onlyOwner {
  says: the owner opens or closes a sale phase
  for:
  - action
  - what
- id: state
  call: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  fn: saleState()(uint8)
  is: 0
  says: the sale is CLOSED
  for:
  - what
- id: signer
  call: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set
  for:
  - what
- id: owner
  call: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  fn: owner()(address)
  is: '0x017f26a2fa1bdf5578ee279da718b8cb37854a32'
  says: the owner is a nonzero address
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x017f26a2fa1bdf5578ee279da718b8cb37854a32'
  is: empty
  says: the owner's account has no code and can still sign transactions
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x017f26a2fa1bdf5578ee279da718b8cb37854a32'
  is: 5
  says: the owner has sent transactions
  for:
  - notes
- id: supply
  call: '0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b'
  fn: totalSupply()(uint256)
  is: 100
  says: only the 100 reserved tokens exist
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4e5ef1e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: IsekaiMeta: all three paid mint phases need an ECDSA signature from one stored signer, no ERC-1271
    path; the owner (codeless, nonce 5) can replace it with setSigner. Dormant (sale closed, signer zero) but the
    live owner can reopen it, so not closed. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: raffle/summon/public mints require _verifySignature against _signer (IsekaiMeta.sol:106,122,141,269-282); owner-only setSigner/setSaleState; node: state 0, signer 0, owner codeless"
  claims: "eb71ec99340f7a992982e2422285c51d70f7661b17938b100619ee097dad431f"
related: []
---

## What happens

This NFT sells mints in its raffle, summon and public phases only with an ECDSA signature of one stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The sale is closed and no signer is set; the owner can set both again.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xa4e5ef1efd3aa4d92232b8e9fd09ddc4e6d0a48b#code) recovers the mint signature with ECDSA and requires the stored signer; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

raffleMint (line 106), summonMint (line 122) and publicMint (line 141) each require _verifySignature, which recovers an eth_sign digest of (msg.sender, phase) with OpenZeppelin ECDSA.recover and compares it with the stored _signer (lines 269-282). ECDSA.recover reverts on a zero result (ECDSA.sol lines 170-172), so an unset signer matches nothing. Each mint also needs saleState to equal its phase (checkState, lines 87-91). setSigner (lines 175-177) and setSaleState (lines 182-189) are onlyOwner. At block 26,438,999 saleState is 0 (CLOSED), signer() is the zero address, totalSupply is 100 (the reserved tokens minted at deployment), and the owner is an account without code and nonce 5, which can still set a signer and reopen a sale.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _verifySignature calls only ECDSA.recover (lines 269-282), no isValidSignature.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the path being closed for good: the signer is unset and the sale closed, but the owner, a live account without code, can call setSigner and setSaleState; renounceOwnership has not been called (owner is not zero).
- Ruled out: a direct path for buyers: ownerMint (lines 167-171) mints without a signature, but only for the owner; teamMint needs an allocation set by the owner, not a signature.
- Ruled out: a signature another party holds and acted on: the mint signature is checked in the same call that mints.
- Ruled out: another address running this code: the study counts two addresses in this code family; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
