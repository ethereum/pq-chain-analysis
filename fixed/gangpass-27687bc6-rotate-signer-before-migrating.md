---
id: gangpass-27687bc6-rotate-signer-before-migrating
format: 2
title: Gang Pass allowlist signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The allowlist mint stops if the signer's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  name: GangPass
  code: verified
  code_url: https://etherscan.io/address/0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1a7559274bc1e92c355c7244255dc291afedb00'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new allowlist signer with setWhitelistSigner before the signer's account takes real code, if the signed
  sale reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  file: contracts/gang.sol
  line: 77
  has: address signer = digest.recover(signature);
  says: mintToken recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  file: contracts/gang.sol
  line: 79
  has: require(signer == whitelistSigner, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  file: contracts/gang.sol
  lines:
  - 114
  - 116
  has: function setWhitelistSigner(address _newWhitelistSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: toggle
  source: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  file: contracts/gang.sol
  lines:
  - 126
  - 128
  has: saleIsActive = !saleIsActive;
  says: the owner can switch the signed sale back on
  for:
  - what
- id: signer
  storage: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  slot: '0x5'
  is: '0x000000000000000000000000b1a7559274bc1e92c355c7244255dc291afedb00'
  says: the stored signer is 0xb1a7…db00 at the block
  for:
  - what
- id: owner
  call: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  fn: owner()(address)
  is: '0xb1a7559274bc1e92c355c7244255dc291afedb00'
  says: the owner is the same address as the signer
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xb1a7559274bc1e92c355c7244255dc291afedb00'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - action
- id: ownernonce
  nonce: '0xb1a7559274bc1e92c355c7244255dc291afedb00'
  is: 74
  says: the owner account has sent 74 transactions
  for:
  - what
- id: sale
  call: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  fn: saleIsActive()(bool)
  is: 'false'
  says: the signed sale is off at the block
  for:
  - what
- id: public
  call: '0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0'
  fn: publicSaleIsActive()(bool)
  is: 'false'
  says: the public sale is off at the block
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
- who: r-27687bc6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: GangPass allowlist mint checks one stored signer (also the owner) by ECDSA; sales
    off but the live owner can reopen them and replace the signer; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintToken recovers with ECDSA and requires the stored whitelistSigner (gang.sol:77,79); slot 5 holds the owner key, setWhitelistSigner (114-116) rotates it, both sale flags read false."
  claims: "d1603c61f5da2701ac52115ce0dfba61e3fd7b3df6f27e6ad32a4fc6c140ab74"
related: []
---

## What happens

Gang Pass mints an allowlist pass only with a signature recovered with ECDSA that matches one stored signer key. If that signer's account takes real code, the signed mint stops; an EIP-7702 delegation keeps working. Both sales are closed at this block; the owner can reopen them.

## Evidence

- [mintToken](https://etherscan.io/address/0x27687bc6899b30f2b3ac3aefeb2356ca1e97c2a0#code) recovers the signature and requires it to match the stored signer; setWhitelistSigner lets the owner replace it.

## Reviewer notes

### Mechanism

mintToken (gang.sol, lines 61-84) requires the sale flag, one mint per sender and supply left, builds an EIP-712 digest of the sender and tier, recovers it with OpenZeppelin ECDSA (line 77) and requires the result to equal the stored whitelistSigner (line 79). whitelistSigner sits in storage slot 5 and holds 0xb1a7…db00 at the block, which is also owner(), an account with no code and nonce 74. setWhitelistSigner (lines 114-116) is onlyOwner and replaces it; onlyOwner checks msg.sender, so the owner can still rotate after its own account takes real code. saleIsActive and publicSaleIsActive are both false at the block; setSaleState and setPublicSaleState (lines 126-132) let the owner toggle them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintToken compares the ECDSA result only (lines 77-79).
- Ruled out: a closed path: the sale flags are off, but the owner is an account with no code and nonce 74 and can toggle them back with setSaleState.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which calls the precompile with all gas available.
- Ruled out: copies: the copies table lists no proxy or clone running this code.
- Ruled out: publicMint (lines 86-97) mints without a signature when the owner opens the public sale, and giveAway (lines 99-108) lets the owner mint reserved passes; neither depends on the signer, so they are alternatives the owner controls, not a signer's direct path.
- Ruled out: the msg.sender == tx.origin gate on both mints is not filed on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
