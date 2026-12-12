---
id: primordialand-142c2f34-rotate-signer-before-migrating
format: 2
title: Primordia Land mint signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the voucher key's account takes real code; an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  name: PrimordiaLand
  code: verified
  code_url: https://etherscan.io/address/0x142c2f340d12b612f36ccd8da78ebc9ea07bce12#code
  copies: 2
  family: edd7c3678678978e9f2aaddf04c02b78
  upgradeable: 'no'
  admin: '0x98229a914d556728f9350d5a2401b0f8192456ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: proxy
  storage: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  says: the proxy 0xfbb87a6a… runs this address's code through its EIP-1967 implementation slot
  for:
  - notes
- id: owner
  call: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  fn: owner()(address)
  is: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  says: initialize ran at this address itself and set this owner
  for:
  - notes
- id: initpause
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 91
  has: _pause();
  says: initialize leaves the contract paused
  for:
  - evidence-2
- id: paused
  call: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  fn: paused()(bool)
  is: true
  says: the contract at this address is paused, so the whenNotPaused signed mints cannot run here
  for:
  - evidence-2
  - what
- id: supply
  call: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  fn: totalSupply()(uint256)
  is: 0
  says: nothing was ever minted at this address
  for:
  - evidence-2
  - what
- id: proxysupply
  call: '0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c'
  fn: totalSupply()(uint256)
  is: 2888
  says: the proxy that runs the same code has minted 2,888 tokens of its own
  for:
  - notes
- id: signer
  call: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  fn: signer()(address)
  is: '0x98301099437b8e51c82000ed9ca771cb95511b1e'
  says: the voucher key stored at this address
  for:
  - what
- id: admin
  call: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  fn: isAdmin(address)(bool)
  args:
  - '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: true
  says: the owner is an admin here and could unpause or call setSigner
  for:
  - action
  - justification
  - what
- id: whennotpaused
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 105
  has: whenNotPaused
  says: the signed holder mint runs only when not paused
  for:
  - notes
- id: ecdsa
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 424
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the voucher is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 425
  has: require(recoveredSigner == signer, "Unauthorized holder mint request");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 190
  has: function setSigner(address signer_) external onlyAdmin {
  says: an admin can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unpause
  source: '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  file: contracts/PrimordiaLand.sol
  line: 206
  has: function unpause() external onlyAdmin {
  says: only an admin can unpause
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x142c2f340d12b612f36ccd8da78ebc9ea07bce12'
  is: 0
  says: this address holds no ETH
  for:
  - what
- id: ownernonce
  nonce: '0x98229a914d556728f9350d5a2401b0f8192456ba'
  is: 45
  says: 'the owner and admin key has sent 45 transactions: a live key'
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-142c2f34, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the implementation was initialized at its own address (owner and signer set) and is
    only paused; its owner is a live EOA admin who can unpause, so the signed path here is dormant, not closed,
    and the row stays a notice stating the dormancy (paused, nothing minted, owner can unpause); reopened: unpause()
    (line 206, onlyAdmin) by the live owner 0x98229a... reopens the voucher-signed mints at this address (the card
    was edited after this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PrimordiaLand: voucher mints need one stored ECDSA signer key. The author proposed removal as an
    implementation behind proxy 0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c; the refuter objected and I agreed: initialize
    ran at this address itself, the owner (an admin with no code, nonce 45) and the signer are stored here, and
    the contract is only paused, so the owner can unpause and setSigner and signed mints run here again. Dormant,
    not closed: PQ-17 INFORMATIONAL notice, kept a candidate because whose cannot be shown at an address where nothing
    was minted. The proxy gets its own row in a later batch. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed mints recover with ECDSAUpgradeable.recover and require the stored signer (PrimordiaLand.sol:424-425,435-439,449-450); setSigner/unpause are onlyAdmin, owner is a live admin; paused, supply 0"
  claims: "a32caf63125026532a66005ca8557509ae89edc53fedacee8cec6690fc32b2f5"
related: []
---

## What happens

PrimordiaLand mints NFTs against vouchers signed by one stored key, checked with ECDSA only. Here it is paused, with nothing minted and no ETH; an admin can unpause it. If the key's account takes real code, vouchers fail until an admin replaces it; an EIP-7702 delegation still works.

## Evidence

- [Each mint voucher](https://etherscan.io/address/0x142c2f340d12b612f36ccd8da78ebc9ea07bce12#code) is recovered with ECDSA and must equal the stored signer; an admin replaces it with setSigner.
- [The contract](https://etherscan.io/address/0x142c2f340d12b612f36ccd8da78ebc9ea07bce12#code) is paused at this address and has minted no tokens; only an admin can unpause it.

## Reviewer notes

### Mechanism

moonrunnersHolderMint, dragonhordeHolderMint, withStakedTokensMint, whitelistMint and publicMint recover an EIP-712 voucher with ECDSAUpgradeable.recover (OpenZeppelin 4.9, ECDSA only) and require it to equal the stored signer (lines 424-425, 435-439, 449-450), then onlyInSupply and whenNotPaused. initialize ran at this address itself (owner set), stored the signer and paused (line 91). An admin (the owner is one) can call unpause (line 206) and setSigner (line 190), so the signed path is dormant, not closed. The proxy 0xfbb87a6a4876820d996a9bbe106e4f73a5e4a71c runs the same code through its EIP-1967 slot, with its own state.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: none in PrimordiaLand or its bases; recovery is ECDSAUpgradeable.recover only.
- Ruled out: a direct twin of the signed mint: paperMint is limited to three fixed Paper addresses, claim burns a Primordia Key, adminMint is the admins' own act.
- Ruled out: closed for good: the owner is an admin with a live key and can unpause and set the signer.
- Ruled out: the proxy 0xfbb87a6a… that runs the same code (2,888 minted) is a separate address with its own state; not covered by this card.

### Questions

- Whose service is at stake at this address, where nothing was minted and the contract is paused?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
