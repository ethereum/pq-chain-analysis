---
id: kaijulegends-49ee64bc-rotate-signer-before-migrating
format: 2
title: Kaiju Legends presale stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code, and the owner or treasury can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  name: KaijuLegends
  code: verified
  code_url: https://etherscan.io/address/0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe76ce42ceb560c24e3ea6b5c65bd77c5e57789c6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before the owner key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  file: contracts/KaijuLegends.sol
  lines:
  - 329
  - 332
  has: recoveredAddress == address(whitelistSigner)
  says: the recovered signer must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  file: contracts/KaijuLegends.sol
  lines:
  - 355
  - 361
  has: _validatePrivateSaleSignature(signature_);
  says: the payable private sale mint for buyers checks the signature
  for:
  - what
  - whose
- id: rotate
  source: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  file: contracts/KaijuLegends.sol
  lines:
  - 211
  - 216
  has: whitelistSigner = whitelistSigner_;
  says: setWhitelistSigner replaces the signer
  for:
  - action
  - evidence-1
  - justification
- id: guard
  source: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  file: contracts/KaijuLegends.sol
  line: 113
  has: treasury == _msgSender() || owner() == _msgSender()
  says: the setters are callable by the treasury or the owner
  for:
  - action
  - justification
- id: setpaused
  source: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  file: contracts/KaijuLegends.sol
  line: 133
  has: function setPaused(bool paused_) external onlyTreasuryOrOwner {
  says: the owner or treasury can unpause
  for:
  - what
- id: cap
  source: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  file: contracts/KaijuLegends.sol
  line: 54
  has: uint256 public constant COLLECTION_SUPPLY = 7777;
  says: the collection is capped at 7,777 tokens
  for:
  - evidence-2
  - what
- id: signer
  call: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  fn: whitelistSigner()(address)
  is: '0xe76ce42ceb560c24e3ea6b5c65bd77c5e57789c6'
  says: the signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  fn: owner()(address)
  is: '0xe76ce42ceb560c24e3ea6b5c65bd77c5e57789c6'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xe76ce42ceb560c24e3ea6b5c65bd77c5e57789c6'
  is: empty
  says: the owner and signer account has no code
  for:
  - evidence-2
- id: paused
  call: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - evidence-2
  - what
- id: active
  call: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  fn: privateSaleActive()(bool)
  is: false
  says: the private sale is switched off
  for:
  - what
- id: supply
  call: '0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325'
  fn: totalSupply()(uint256)
  is: 7777
  says: all 7,777 tokens are minted
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-49ee64bc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kaiju Legends private sale: accepts only an ECDSA signature from the stored whitelistSigner (the
    owner, a plain account), with no ERC-1271 path; the sale is dormant (paused, switched off, all 7,777 minted)
    but can reopen, and the owner or treasury can replace the signer with setWhitelistSigner. A key-rotation notice:
    re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5455ed7d92f21be85de276e259975d60c7379b022753f7d459a89a294832d007"
related: []
---

## What happens

Its private sale mints only for buyers with an ECDSA signature from the stored signer, today the owner key. The sale is dormant: paused, switched off, and all 7,777 tokens minted. If reopened after that key takes real code, no signature passes; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x49ee64bc2b365e1e1aad0e4f31bd46b3806ab325#code) requires the recovered address to equal whitelistSigner; setWhitelistSigner replaces it.
- The signer is the [owner](https://etherscan.io/address/0xe76ce42ceb560c24e3ea6b5c65bd77c5e57789c6), an account without code; the contract is paused and its supply is at the 7,777 cap.

## Reviewer notes

### Mechanism

privateSaleMint (lines 355-366) is whenNotPaused, runs _validateMint (sale flag, total supply plus quantity at most the constant COLLECTION_SUPPLY of 7,777, privateSaleSupply within privateSaleMaxSupply, per-wallet cap, price) and then _validatePrivateSaleSignature (lines 317-335), which recovers an EIP-712 signature over the buyer's address with OpenZeppelin ECDSA and requires it to equal whitelistSigner. setWhitelistSigner (lines 211-217), setPaused, setSales, setMaxSupply and setEnableBurn are onlyTreasuryOrOwner. At the block: paused, privateSaleActive false, totalSupply 7,777, privateSaleSupply 4,656 of a 4,656 cap, enableBurn false. Reopening needs the owner or treasury to unpause, switch the sale on, raise the private cap, and the total supply to fall below 7,777, which only burns can do (burn requires enableBurn, which the owner or treasury can set). whitelistSigner equals owner(), an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: no. The total-supply cap is a constant, but burns lower totalSupply (ERC721A line 118) and setEnableBurn can turn burning on; the other guards have owner-or-treasury setters, and the owner is an account without code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _validatePrivateSaleSignature has none (lines 317-335).
- Ruled out: a direct path for buyers without a signature: none; batchMint (line 398) mints without a signature but only for the owner or treasury.
- Ruled out: a rated issue under EIP-8151 alone: the recovery goes through OpenZeppelin ECDSA in Solidity with all gas forwarded; the dossier lists no replays and no fixed gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
