---
id: buzzies-2308742a-rotate-signer-before-migrating
format: 2
title: Buzzies claim signer must be replaced before its key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only if the signer key moves to real code; the owner can replace it, and the claim is
  closed now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  name: Buzzies
  code: verified
  code_url: https://etherscan.io/address/0x2308742aa28cc460522ff855d24a365f99deba7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee5742230270367cb1d73b736328f3a940c6ffcd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 134
impact: liveness
action: Replace the signer with updateSigner before that key's account takes real code, if the claim is reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  file: contracts/Buzzies.sol
  lines:
  - 61
  - 63
  has: keccak256(message).toEthSignedMessageHash().recover(signature) ==
  says: the signature is recovered with ECDSA and compared with the given account
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  file: contracts/Buzzies.sol
  line: 117
  has: require(_verify(encoded, token, signer), "invalid token.");
  says: mint requires the claim to be signed by the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: bearowner
  source: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  file: contracts/Buzzies.sol
  lines:
  - 124
  - 127
  has: partyBearAssets.ownerOf(tokenIds[i]) == msg.sender
  says: the minter must own each Party Bear token it claims for
  for:
  - what
  - whose
- id: rotate
  source: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  file: contracts/Buzzies.sol
  lines:
  - 48
  - 50
  has: function updateSigner(address _signer) public onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setopen
  source: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  file: contracts/Buzzies.sol
  lines:
  - 68
  - 70
  has: function setOpen() external onlyOwner {
  says: the owner can reopen the claim
  for:
  - action
  - what
- id: setmax
  source: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  file: contracts/Buzzies.sol
  lines:
  - 80
  - 82
  has: function updateMaxSupply(uint256 _maxSupply) external onlyOwner {
  says: the owner can raise the supply cap
  for:
  - what
- id: owner
  call: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  fn: owner()(address)
  is: '0xee5742230270367cb1d73b736328f3a940c6ffcd'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0xee5742230270367cb1d73b736328f3a940c6ffcd'
  min: 151
  says: the owner is an account that has sent transactions
  for:
  - justification
  - what
- id: signer
  storage: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  slot: 12
  is: '0x000000000000000000000000be5c87531a1916d74563839c2318f1d3a27fe4d1'
  says: the stored signer is 0xbe5c87531a1916d74563839c2318f1d3a27fe4d1
  for:
  - what
- id: signercode
  code: '0xbe5c87531a1916d74563839c2318f1d3a27fe4d1'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: state
  call: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  fn: state()(uint8)
  is: '2'
  says: the claim is Closed
  for:
  - justification
  - what
- id: supply
  call: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  fn: totalSupply()(uint256)
  is: '12662'
  says: 12,662 tokens are minted
  for:
  - what
- id: max
  call: '0x2308742aa28cc460522ff855d24a365f99deba7b'
  fn: maxSupply()(uint256)
  is: '12662'
  says: the cap is 12,662, so it is reached
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2308742a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Buzzies: claims need the stored signer''s ECDSA signature; the live owner replaces it with updateSigner
    and can reopen the closed claim; INFORMATIONAL PQ-17, dormant. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires the stored signer's ECDSA signature (Buzzies.sol 61, 117); owner-only updateSigner replaces it (48-50); the live owner can reopen the closed claim and raise the cap (68-70, 80-82)"
  claims: "e52a73df44a24524d236f8dd1e09d50d8179de1304c4845f362dcd45bd3bf7fd"
related: []
---

## What happens

Buzzies mints to Party Bear holders only with a claim signed by one stored key, which the owner can replace. The claim is closed and the supply is full; the owner can reopen it and raise the cap. If the key's account takes real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x2308742aa28cc460522ff855d24a365f99deba7b#code) requires an ECDSA signature from the stored signer; the owner-only updateSigner replaces it.

## Reviewer notes

### Mechanism

mint (Buzzies.sol, lines 97-134) requires state Open (line 101) and totalSupply + amount <= maxSupply (lines 111-114), then _verify(encoded, token, signer) (line 117), which recovers the signature with OpenZeppelin ECDSA over the eth-signed hash and compares it with the stored signer (line 62). The caller must own each Party Bear token id (line 125). updateSigner (lines 48-50, onlyOwner) replaces the signer. At block 26,438,999 the signer in slot 12 is 0xbe5c...e4d1, an account without code that has sent no transaction; state() is 2 (Closed); totalSupply equals maxSupply (12,662). The owner 0xee57...ffcd is an EOA with nonce 151 and can call setOpen (lines 68-70) and updateMaxSupply (lines 80-82) to reopen the claim.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verify has none (lines 56-64).
- Ruled out: path closed for good: the claim is Closed and full, but the live owner can call setOpen and updateMaxSupply, so it can reopen.
- Ruled out: a direct path for holders: adminMint (lines 90-92) mints only to the owner, not to holders, so it is no alternative for a claim.
- Ruled out: a break with nobody migrating: the recovery uses the library's default gas forwarding and the dossier lists no replay or fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
