---
id: goharaminting-aa7d2c66-rotate-signer-before-migrating
format: 2
title: USP sales stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa7d2c66d4558e14a4d0b4517ffe55873f3c2017'
  name: GoharaMinting
  code: verified
  code_url: https://etherscan.io/address/0x70698399f45254586bd297e7286556b85ff51e08#code
  proxy_of: '0x70698399f45254586bd297e7286556b85ff51e08'
  copies: 1
  upgradeable: 'yes'
  admin: '0x581068706618afeefaa4d56330650edf419a7b3f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x70698399f45254586bd297e7286556b85ff51e08'
  file: contracts/GoharaMinting.sol
  line: 134
  has: return ECDSA.recover(hashBuyUSPRequest(request), signature) == signer;
  says: the quote's signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x70698399f45254586bd297e7286556b85ff51e08'
  file: contracts/GoharaMinting.sol
  line: 149
  has: if (!verifyBuyUSPRequest(request, signature)) revert InvalidSignature(signature);
  says: buyUSP reverts unless the signature recovers the stored signer
  for:
  - evidence-1
  - what
- id: pay
  source: '0x70698399f45254586bd297e7286556b85ff51e08'
  file: contracts/GoharaMinting.sol
  lines:
  - 152
  - 155
  has: '(bool success, ) = revenueTreasury.call{value: request.price}("");'
  says: on a valid quote the buyer's ETH price goes to the revenue treasury
  for:
  - what
- id: setsigner
  source: '0x70698399f45254586bd297e7286556b85ff51e08'
  file: contracts/GoharaMinting.sol
  lines:
  - 91
  - 93
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xaa7d2c66d4558e14a4d0b4517ffe55873f3c2017'
  fn: owner()(address)
  is: '0x581068706618afeefaa4d56330650edf419a7b3f'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x581068706618afeefaa4d56330650edf419a7b3f'
  is: empty
  says: the owner is an account without code, a key that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0xaa7d2c66d4558e14a4d0b4517ffe55873f3c2017'
  slot: 6
  is: '0x47cbc607feca94004010dc19afd93a2d1c18d321'
  says: the stored signer key is set (slot 6)
  for:
  - what
- id: treasury
  call: '0xaa7d2c66d4558e14a4d0b4517ffe55873f3c2017'
  fn: revenueTreasury()(address)
  is: '0x4873bb840047105ca98686bc4878e228d3ea5d08'
  says: the revenue treasury is set, so the guard at line 140 passes
  for:
  - what
- id: muc
  call: '0xaa7d2c66d4558e14a4d0b4517ffe55873f3c2017'
  fn: mucToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no payment token is set, so token purchases revert at line 139
  for:
  - what
- id: signercode
  code: '0x47cbc607feca94004010dc19afd93a2d1c18d321'
  is: empty
  says: the signer account has no code, so its quotes recover today
  for:
  - what
- id: mucguard
  source: '0x70698399f45254586bd297e7286556b85ff51e08'
  file: contracts/GoharaMinting.sol
  line: 139
  has: if (!request.isNative && address(mucToken) == address(0)) revert MucTokenNotSet();
  says: token purchases revert while no payment token is set
  for:
  - what
- id: setmuc
  source: '0x70698399f45254586bd297e7286556b85ff51e08'
  file: contracts/GoharaMinting.sol
  lines:
  - 71
  - 73
  has: function setMucToken(address _mucToken) external onlyOwner {
  says: the owner can set the payment token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aa7d2c66, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GoharaMinting proxy: USP purchases need a quote whose ECDSA signature recovers the stored signer,
    which the owner, an account without code, replaces with setSigner; ETH purchases are open, token payments off.
    Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyUSP reverts unless ECDSA.recover equals the stored signer (recover, gate); the code-less owner can setSigner (setsigner, owner, ownercode); token payments off (muc)"
  claims: "047711c4d02e01fbd9a63fc794d37adef4843e43e34c4fedb162e85ecabce410"
related: []
---

## What happens

This contract sells USP, an off-chain currency, for ETH against a quote signed by its stored signer key; token payments are off until the owner sets a token. If the signer's account moves to real code, every quote fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [buyUSP](https://etherscan.io/address/0x70698399f45254586bd297e7286556b85ff51e08#code) recovers the quote's signature with ECDSA and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0x70698399f45254586bd297e7286556b85ff51e08#code) lets the [owner](https://etherscan.io/address/0x581068706618afeefaa4d56330650edf419a7b3f) replace the signer.

## Reviewer notes

### Mechanism

The proxy runs GoharaMinting. buyUSP (lines 138-162) requires the caller to be the request's buyer, marks the request id as used, checks the deadline, then verifyBuyUSPRequest (line 134) recovers an EIP-191 hash of buyer, isNative, price, uspAmount, deadline and request id with OpenZeppelin ECDSA.recover and compares it with the stored `signer` (slot 6; the inherited OpenZeppelin 5 contracts use namespaced storage, Blacklist's mapping takes slot 0). A mismatch reverts. On a match the buyer pays the price in ETH or in mucToken straight to revenueTreasury. Guards on the path: the sender's blacklist flag (owner-set); revenueTreasury non-zero (line 140), set at the block; mucToken non-zero for token payments (line 139), zero at the block, so only ETH purchases pass until the owner calls setMucToken. The signer and the owner are accounts without code at the block. setSigner (lines 91-93) is onlyOwner; the owner can also upgrade the proxy (lines 65-69).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: verifyBuyUSPRequest compares the ECDSA result only (line 134).
- Ruled out: a signature another party holds and relies on later: the quote is checked in the same call that pays, so a buyer loses nothing when it fails.
- Ruled out: a direct-call path beside the signed one: no function sells USP without the signer's quote (lines 138-162).
- Ruled out: the implementation alone: its constructor disables initializers (line 57); this card is the proxy users call.

### Questions

- Whose money is at stake: buyers' payments pass through to the revenue treasury in the same call, so is this the users' or the operator's?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
