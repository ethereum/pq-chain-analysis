---
id: sealededitions-ac77c8ee-rotate-signer-before-migrating
format: 2
title: New edition mints stop if the sequencer or a seller moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the sequencer or a seller moves its account to real code; the owner can replace the
  sequencer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  name: SealedEditions
  code: verified
  code_url: https://etherscan.io/address/0xac77c8eea00786d6d19c4316cd4d65a861d77882#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
value:
  usd: 325
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the sequencer key with changeAdminConfig before moving that account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/shared/EIP712Base.sol
  line: 35
  has: ecrecover(keccak256(abi.encodePacked(
  says: every signature is recovered with plain ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: offer
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  line: 144
  has: address seller = _verifySellMintOffer(offer);
  says: mintNew recovers the seller from the offer signature
  for:
  - evidence-1
  - what
- id: seller
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  line: 95
  has: require(seller != address(0) && UserCollection(offer.nftContract).isAdmin(seller), "!auth");
  says: a new edition needs a recovered seller that is an admin of the collection
  for:
  - what
- id: seq
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  line: 113
  has: require(_verifyAttestation(attestation) == sequencer, "!sequencer");
  says: the attestation signer must equal the stored sequencer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  lines:
  - 33
  - 35
  has: function changeAdminConfig(address _sequencer, uint _feeMultiplier) external onlyOwner
  says: the owner sets a new sequencer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: senderhash
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  line: 98
  has: msg.sender,
  says: the attested offer hash binds the transaction's sender
  for:
  - notes
- id: owner
  call: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  fn: owner()(address)
  is: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
  says: the owner that can replace the sequencer
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: owners
  call: '0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c'
  fn: getOwners()(address[])
  is:
  - '0xf5d3dbda5f41a0e26d71b948e29522398e71cfae'
  - '0x8ef62804ab7ffddf5c90ec36d60ae99f899c7342'
  - '0xecd5f3309a0293126609104fbc034158c8aacd30'
  says: the Safe has 3 owners
  for:
  - evidence-2
- id: sequencer
  call: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  fn: sequencer()(address)
  is: '0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac'
  says: the stored sequencer key at the block
  for:
  - action
- id: seqcode
  code: '0xca2a693a03b49bbc3a25ae7ccc3c36335235eeac'
  is: empty
  says: the sequencer account has no code at the block
  for:
  - notes
- id: fee
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  lines:
  - 57
  - 58
  has: uint256 amountWithoutFee = (total * feeMultiplier) / 1e18;
  says: the payment receiver gets the sale less the fee, which stays in the contract
  for:
  - whose
- id: withdraw
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  lines:
  - 43
  - 44
  has: function withdrawFees(address payable receiver) external onlyOwner
  says: only the owner takes the ETH the contract holds
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  is: '180322042800000000'
  says: the contract holds 0.18 ETH of fees
  for:
  - whose
- id: direct
  source: '0xac77c8eea00786d6d19c4316cd4d65a861d77882'
  file: contracts/editions/SealedEditions.sol
  line: 231
  has: function mint(uint amount, address nftContract
  says: existing editions mint by a direct call that checks no signature
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ac77c8ee, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SealedEditions: a new edition needs an ECDSA signature from a collection admin seller and from the
    stored sequencer. The owner (a live 2-of-3 Safe) replaces the sequencer with changeAdminConfig, a migrated seller
    vouches for its own offer, and a failed check only reverts the buyer''s payment; existing editions mint without
    a signature. So the amended text covers it: PQ-17 INFORMATIONAL with no unfixed; the old ''not covered (third-party)''
    reading does not hold. The 0.18 ETH is the operator''s fee share. Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintNew recovers the seller (line 144) and requires a collection admin (line 95) and the stored sequencer (line 113); the onlyOwner changeAdminConfig (lines 33-35) replaces the sequencer; node reads match."
  claims: "264c6a77592f67a424ccee04afcbb4398634b15fb0cb1d0009c0787368ea0f97"
- who: "CPerezz:lead-01a252b1.Fix4253, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: offer/seller/seq confirm mintNew's two-signature gate, senderhash (line 98) shows the attested hash binds msg.sender so a seller can send mintNew itself, rotate/owner confirm the Safe replaces the sequencer."
  claims: "591dbd19b3bb235a7fc15a136d711945730eefebe9ac435edb01fe59e9c282c7"
related: []
---

## What happens

A new edition mints only when a seller who administers the collection and the stored sequencer both sign with ECDSA. If either account moves to real code, new editions stop until the owner replaces the sequencer or another admin signs; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xac77c8eea00786d6d19c4316cd4d65a861d77882#code) recovers the seller and the sequencer with ecrecover and requires the stored sequencer.
- The [owner](https://etherscan.io/address/0xe4fa009d01b2cd9c9b0f81fd3e45095ef0f1005c), a 2-of-3 Safe, can set a new sequencer with changeAdminConfig.

## Reviewer notes

### Mechanism

mintNew and mintNewWithMerkle recover the seller from an EIP-712 SellOffer signature (_verifySellMintOffer, ecrecover in EIP712Base line 35). For an offer not minted yet, verifyNewMint requires the seller to be nonzero and an admin of the collection (isAdmin, line 95), then recovers the attestation signer and requires it to equal the stored sequencer (line 113), and mints through the collection. A seller or sequencer whose account has real code recovers as nothing under EIP-8151, so new editions revert with !auth or !sequencer. changeAdminConfig (lines 33-39, onlyOwner) replaces the sequencer. Editions already created stay mintable through the public mint and mintWithMerkle functions, which check no signature (lines 205-235). Sale proceeds go to the offer's paymentReceiver; the contract keeps 2% (feeMultiplier 0.98e18), which withdrawFees (onlyOwner) sends out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a seller or sequencer with code: _verifySig only calls ecrecover (EIP712Base lines 32-37).
- Ruled out: a rated signature-rechecked finding: the buyer pays in the same transaction that checks the signatures, so a failed check reverts and the buyer loses nothing.
- Ruled out: a direct path for new editions: editMint and airdrop require an edition already minted (minted > 0); mint and mintWithMerkle serve only existing editions.
- Ruled out: unfixed: the sequencer key is replaced on a direct owner call (changeAdminConfig), and mintNew has no caller gate: its attested offer hash binds msg.sender (check senderhash, line 98), so a seller that migrated can send mintNew itself and vouch for its own offer; no one but the seller and the operator loses sales.
- Ruled out: the sequencer key at the block is an account with no code and nonce 0 (it signs off chain); presumed live.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: corrected after casparschwa's second reading on #4253
