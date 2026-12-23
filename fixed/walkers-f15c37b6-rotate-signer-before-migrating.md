---
id: walkers-f15c37b6-rotate-signer-before-migrating
format: 2
title: Walkers mints stop if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer key's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  name: Walkers
  code: verified
  code_url: https://etherscan.io/address/0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7ab13feeaf6950e11bdf39e7f74e7e1639d50f8'
value:
  usd: 177
  whose: operator
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  file: src/Walkers.sol
  lines:
  - 246
  - 249
  has: return _signer == keccak256(abi.encodePacked(
  says: the signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pubgate
  source: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  file: src/Walkers.sol
  line: 117
  has: if (!_verifySignature(signature, quantity, 'PUBLIC')) revert InvalidSignature();
  says: publicMint reverts unless the signer signed
  for:
  - evidence-1
  - what
- id: multigate
  source: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  file: src/Walkers.sol
  line: 135
  has: if (!_verifySignature(signature, quantity, 'MULTI')) revert InvalidSignature();
  says: multilistMint reverts unless the signer signed
  for:
  - evidence-1
- id: setter
  source: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  file: src/Walkers.sol
  lines:
  - 214
  - 215
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  fn: owner()(address)
  is: '0xb7ab13feeaf6950e11bdf39e7f74e7e1639d50f8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xb7ab13feeaf6950e11bdf39e7f74e7e1639d50f8'
  is: 24
  says: the owner is a live account that has sent 24 transactions
  for:
  - action
  - justification
- id: signer
  call: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  fn: signer()(address)
  is: '0x5a4692b80bbc701f082ff788995a576e142aa28d'
  says: one signer key is stored
  for:
  - what
- id: signercode
  code: '0x5a4692b80bbc701f082ff788995a576e142aa28d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: salestate
  call: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  fn: saleState()(uint8)
  is: 1
  says: the sale is in the PUBLIC state at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  fn: totalSupply()(uint256)
  is: 754
  says: 754 tokens exist, below the 5,555 cap
  for:
  - notes
- id: splitter
  source: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  file: src/Walkers.sol
  line: 98
  has: PaymentSplitter(payees, shares_)
  says: sale revenue is split among the team's payees
  for:
  - whose
- id: release
  source: '0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48'
  file: src/Walkers.sol
  lines:
  - 228
  - 230
  has: if (msg.sender != account) revert AccountMismatch();
  says: each payee releases its own share by a direct call
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f15c37b6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Walkers (verified): signed mints need the one stored signer key; public sale open (state PUBLIC,
    754 of 5,555 minted); the live owner (nonce 24) can replace the key with setSigner. 0.098 ETH is sale revenue
    split to payees (operator). Project empty: the @author line names a person. PQ-17, INFORMATIONAL. Refuter agreed;
    no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Walkers (verified): signed mints need the one stored signer key; public sale open (state PUBLIC, 754 of 5,555 minted); the live owner (nonce 24) can replace the key with setSigner. 0.098 ETH is sal..."
  claims: "226f56ec00ec8c5ce76d3c86e9a778c7d06d191f88aebf02a17eee4139037eb2"
related: []
---

## What happens

Multiversal Walkers sells NFTs in a public sale, open at this block, where each mint needs a signature from one stored signer key. If that key's account takes real code, mints by signature stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [publicMint and multilistMint](https://etherscan.io/address/0xf15c37b6fb44eddcb2f4fd6caa0ec85e45cf4d48#code) mint only if the signature recovers to the stored signer.
- The [owner](https://etherscan.io/address/0xb7ab13feeaf6950e11bdf39e7f74e7e1639d50f8) can replace the signer with setSigner; the public sale is open at this block.

## Reviewer notes

### Mechanism

publicMint (line 106) and multilistMint (line 129) call _verifySignature (lines 241-250), which hashes msg.sender, the quantity and the phase as an Ethereum signed message, recovers it with OpenZeppelin ECDSA and requires the result to equal the stored _signer. setSigner (lines 214-218, onlyOwner) replaces _signer. At block 26,438,999 saleState is 1 (PUBLIC), publicTokens is 5,555 (the cap), totalSupply is 754, the signer is an account with no code and nonce 0, and the owner is an account with no code and nonce 24. The contract holds 0.098 ETH of sale revenue that PaymentSplitter pays to its payees; release requires the payee to call it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: _verifySignature only compares the recovered address with _signer (lines 241-250).
- Ruled out: Path closed: saleState is PUBLIC (1) at the block and the supply cap is not reached (totalSupply 754 of 5,555); the owner, an account with nonce 24, can also change the sale state with setSaleState (line 193).
- Ruled out: Key unset or already code: the signer 0x5a4692b80bbc701f082ff788995a576e142aa28d has no code and nonce 0; it was recovered in 397 calls up to block 15,506,890 (dossier lead). Who holds it is not shown on chain, so the action goes to the owner, who can replace it.
- Ruled out: Direct path: ownerMint (line 148) lets the owner mint without a signature; buyers have no unsigned mint path.
- Ruled out: Breaks by itself: the recovery uses the precompile with all gas forwarded (no fixed gas amount); the family has no replays listed. No copies of this code.
- Ruled out: Project: the only author line names a person (ItsCuzzo), not a team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
