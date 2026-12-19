---
id: sickersnft-407c35c3-rotate-signer-before-migrating
format: 2
title: Sickers allowlist mint stops if its signer moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x407c35c3caf47285baa7d1958ef781e200290255'
  name: SickersNFT
  code: verified
  code_url: https://etherscan.io/address/0x407c35c3caf47285baa7d1958ef781e200290255#code
  copies: 1
  upgradeable: 'no'
  admin: '0x892849857d71aedfad1abe5d5ced44ee6ab3343e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new allowlist signer with setAllowancesSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SignedAllowance.sol
  line: 90
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the recovered address must equal the stored allowance signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: mintcall
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SickersNFT.sol
  line: 58
  has: _useAllowance(to, nonce, signature);
  says: the allowlist mint checks the signed allowance
  for:
  - evidence-1
  - what
- id: salegate
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SickersNFT.sol
  line: 45
  has: require (saleState, "Presale not active");
  says: the allowlist mint needs saleState
  for:
  - what
- id: sale
  call: '0x407c35c3caf47285baa7d1958ef781e200290255'
  fn: saleState()(bool)
  is: true
  says: the allowlist sale is open at the block
  for:
  - what
- id: signer
  call: '0x407c35c3caf47285baa7d1958ef781e200290255'
  fn: allowancesSigner()(address)
  is: '0x812aba50f10f92fd3fd6f8eb5862a998c4229011'
  says: the stored allowance signer
  for:
  - what
- id: signercode
  code: '0x812aba50f10f92fd3fd6f8eb5862a998c4229011'
  is: empty
  says: the signer has no code at the block, so it still signs
  for:
  - what
- id: setter
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SickersNFT.sol
  lines:
  - 168
  - 170
  has: function setAllowancesSigner(address newSigner) external onlyOwner {
  says: the owner can set a new allowance signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: store
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SignedAllowance.sol
  line: 115
  has: _allowancesSigner = newSigner;
  says: the setter overwrites the stored signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0x407c35c3caf47285baa7d1958ef781e200290255'
  fn: owner()(address)
  is: '0x892849857d71aedfad1abe5d5ced44ee6ab3343e'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0x892849857d71aedfad1abe5d5ced44ee6ab3343e'
  is: 12
  says: the owner is a live account that has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: adminmint
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SickersNFT.sol
  line: 73
  has: function adminMint(address to, uint256 qty) public onlyOwner {
  says: the owner can mint without a signature
  for:
  - what
- id: publicgate
  source: '0x407c35c3caf47285baa7d1958ef781e200290255'
  file: src/SickersNFT.sol
  lines:
  - 162
  - 164
  has: publicSaleState = !publicSaleState;
  says: the owner can open the public sale, which needs no signature
  for:
  - what
- id: public
  call: '0x407c35c3caf47285baa7d1958ef781e200290255'
  fn: publicSaleState()(bool)
  is: false
  says: the public sale is closed at the block
  for:
  - what
- id: ownerempty
  code: '0x892849857d71aedfad1abe5d5ced44ee6ab3343e'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-407c35c3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: SickersNFT allowlist mint checks one stored signer; owner can setAllowancesSigner.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "40783791a67cd1afa9042122790d33d9f0fc4a939e449c8f842a5d830e96f1bc"
related: []
---

## What happens

Sickers mints allowlist NFTs only with an ECDSA signature from one stored signer, and that sale is open. If that signer's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. The owner can replace the signer, or mint directly or open the closed public sale.

## Evidence

- The [verified source](https://etherscan.io/address/0x407c35c3caf47285baa7d1958ef781e200290255#code) requires the recovered address to equal the stored allowance signer.
- Its [owner](https://etherscan.io/address/0x892849857d71aedfad1abe5d5ced44ee6ab3343e), an account without code, can replace that signer with setAllowancesSigner.

## Reviewer notes

### Mechanism

mint(to, nonce, signature) requires saleState, checks payment and supply, then _useAllowance -> validateSignature -> _validateSignature, which hashes (account, nonce, this) as an eth-signed message, recovers it with OpenZeppelin ECDSA.recover (ecrecover; a zero result reverts) and requires it to equal _allowancesSigner, then marks the message used. setAllowancesSigner (onlyOwner) overwrites _allowancesSigner. At the block saleState is true, publicSaleState is false, totalSupply is 40 of 5,555, the signer 0x812a...9011 has no code and nonce 0, and the owner 0x8928...343e has no code and nonce 12. publicMint (gated by publicSaleState, which the owner toggles) and adminMint (onlyOwner) mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature only compares the ECDSA result (SignedAllowance.sol line 90).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a key already unset or already code: allowancesSigner() returns 0x812a...9011, which has no code at the block.
- Ruled out: a signature another party holds and relies on later: a signed allowance is only a right to buy at mint; the owner already can void it by changing the signer, so this is a notice, not a rated finding.
- Ruled out: not a proxy, and no copies listed: the card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
