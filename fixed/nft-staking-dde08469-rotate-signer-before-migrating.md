---
id: nft-staking-dde08469-rotate-signer-before-migrating
format: 2
title: Dormant referral mint would stop if its signer moved to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a future signer's account takes real code; the owner can set another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  name: NFT_STAKING
  code: verified
  code_url: https://etherscan.io/address/0xdde08469fc4d193a8df579bb0526c74fef920c62#code
  copies: 2
  family: 0b842bae9a521c4fbcf9ab953f8fe08f
  upgradeable: 'no'
  admin: '0x3364175ce34dcd150ae3767c5a8da5ba25d7a0a0'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before reopening referral mints, set a signer with setSigner that will not take real code, and replace it
  before it does.
evidence_level: source
checks:
- id: recover
  source: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  file: NFT_STAKING.sol
  line: 2779
  has: address signer = ECDSA.recover(message, signature);
  says: the referral signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  file: NFT_STAKING.sol
  line: 2826
  has: require(getSigner(_toAddress, _quantity, _refAddress, _signature) == signerAddress, "Don't cheat");
  says: mintbyref requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  file: NFT_STAKING.sol
  lines:
  - 3089
  - 3090
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  file: NFT_STAKING.sol
  line: 2770
  has: function toggleMintbyRef(bool status) external onlyOwner {
  says: the owner can turn referral minting on
  for:
  - action
  - what
- id: raise-supply
  source: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  file: NFT_STAKING.sol
  line: 2892
  has: function changeMaxSupply(uint256 _newSupply) external onlyOwner {
  says: the owner can raise the supply cap
  for:
  - what
- id: owner
  call: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  fn: owner()(address)
  is: '0x3364175ce34dcd150ae3767c5a8da5ba25d7a0a0'
  says: the owner who can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x3364175ce34dcd150ae3767c5a8da5ba25d7a0a0'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x3364175ce34dcd150ae3767c5a8da5ba25d7a0a0'
  min: 434
  says: the owner has sent 434 transactions
  for:
  - justification
  - what
- id: signer-unset
  storage: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  slot: 35
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'signerAddress (slot 35, after baseURI at 34) is zero: no signer is set'
  for:
  - evidence-2
  - what
- id: ref-off
  call: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  fn: mintbyrefEnable()(bool)
  is: 'false'
  says: referral minting is off
  for:
  - what
- id: supply
  call: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  fn: totalSupply()(uint256)
  is: '500'
  says: 500 tokens are minted
  for:
  - what
- id: max-supply
  call: '0xdde08469fc4d193a8df579bb0526c74fef920c62'
  fn: MAX_SUPPLY()(uint256)
  is: '500'
  says: the supply cap is 500, reached
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dde08469, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT staking (verified): the referral mint accepts a mint only when the ECDSA-recovered address
    equals the stored signer; the owner, a live EOA, can set it with setSigner: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. Dormant: no signer set, referral minting off, 500 of 500 minted, all reopenable
    by the owner (setSigner, toggleMintbyRef, changeMaxSupply). The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT_STAKING.sol 2779/2826 recover and compare to signerAddress, setSigner/toggleMintbyRef/changeMaxSupply are onlyOwner; slot 35 zero, referral off, supply 500 of 500 at the block"
  claims: "a8636b5f97a50a170066c70ce271abe044b123d4dd5b73e99c1dc8b60462b137"
related: []
---

## What happens

This NFT contract's referral mint needs an ECDSA signature from one signer key that the owner sets. It is dormant: no signer is set, referral minting is off and all 500 tokens are minted, but the owner can reopen each. A signer whose account takes real code would stop counting.

## Evidence

- [mintbyref](https://etherscan.io/address/0xdde08469fc4d193a8df579bb0526c74fef920c62#code) recovers the signature with ECDSA and requires it to match the stored signer.
- [setSigner](https://etherscan.io/address/0xdde08469fc4d193a8df579bb0526c74fef920c62#code) lets the owner replace the signer; no signer is set at the block.

## Reviewer notes

### Mechanism

mintbyref (lines 2804-2838) requires mintbyrefEnable and saleEnable, the per-wallet and total supply caps, payment, a non-contract referrer, and then getSigner (lines 2776-2781), which hashes (to, quantity, ref), applies the eth-signed prefix and calls ECDSA.recover; the result must equal signerAddress (line 2826). setSigner (line 3089) is onlyOwner. At the block signerAddress (slot 35) is zero, so no signature matches; mintbyrefEnable is false; totalSupply equals MAX_SUPPLY (500). The owner, an account without code that has sent 434 transactions, can call setSigner, toggleMintbyRef and changeMaxSupply (which only raises the cap) to reopen the path. Plain mint (line 2783) takes no signature, so minting itself does not depend on the signer; only the referral path with its referral fee does.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner uses ECDSA.recover only (lines 2776-2781).
- Ruled out: closed for good: the owner is a live account without code (434 transactions) and can set a signer, enable referral mints and raise the supply cap.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through the precompile with all gas forwarded; no replay of this code is listed.
- Ruled out: a rated issue: no other party holds a signature that is checked later; the signature authorises a mint in the same call.
- Ruled out: the copy of this code: one other address runs it; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
