---
id: sat0redpacketvault-eb682376-rotate-signer-before-migrating
format: 2
title: Red packet vault stops paying claims if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb6823769814931ef340fc091675463364581025'
  name: Sat0RedPacketVault
  code: verified
  code_url: https://etherscan.io/address/0xeb6823769814931ef340fc091675463364581025#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e70aa6eb798952142bc5d3d0af49b7725a210d6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: deposit
  source: '0xeb6823769814931ef340fc091675463364581025'
  file: Sat0RedPacketVault.sol
  lines:
  - 148
  - 149
  has: 'creator: msg.sender, depositedAmount: received'
  says: each packet records the depositor as its creator and the SAT0 it deposited
  for:
  - what
  - whose
- id: claimsig
  source: '0xeb6823769814931ef340fc091675463364581025'
  file: Sat0RedPacketVault.sol
  line: 173
  has: _verify(keccak256(abi.encode(CLAIM_BATCH_TYPEHASH
  says: withdrawClaims requires a signature checked by _verify
  for:
  - what
- id: refundsig
  source: '0xeb6823769814931ef340fc091675463364581025'
  file: Sat0RedPacketVault.sol
  line: 220
  has: _verify(keccak256(abi.encode(REFUND_TYPEHASH
  says: refund requires a signature checked by _verify
  for:
  - what
- id: verify
  source: '0xeb6823769814931ef340fc091675463364581025'
  file: Sat0RedPacketVault.sol
  line: 238
  has: if (_recover(digest, signature) != signer) revert BadSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xeb6823769814931ef340fc091675463364581025'
  file: Sat0RedPacketVault.sol
  line: 253
  has: address recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0xeb6823769814931ef340fc091675463364581025'
  file: Sat0RedPacketVault.sol
  lines:
  - 104
  - 107
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb6823769814931ef340fc091675463364581025'
  fn: signer()(address)
  is: '0xe97020872f7888a5e710b1c6bd29a71df644239b'
  says: a signer key is set at the block
  for:
  - what
- id: owner
  call: '0xeb6823769814931ef340fc091675463364581025'
  fn: owner()(address)
  is: '0x2e70aa6eb798952142bc5d3d0af49b7725a210d6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x2e70aa6eb798952142bc5d3d0af49b7725a210d6'
  is: 49
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0x829f4b62eebe12af653b4dd4ffc480966f7d7f09'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb6823769814931ef340fc091675463364581025'
  is: '486840090659781150'
  says: the vault holds deposited SAT0 at the block
  for:
  - whose
- id: paused
  call: '0xeb6823769814931ef340fc091675463364581025'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: token
  call: '0xeb6823769814931ef340fc091675463364581025'
  fn: SAT0()(address)
  is: '0x829f4b62eebe12af653b4dd4ffc480966f7d7f09'
  says: the vault's token is SAT0 at this address
  for:
  - what
  - whose
- id: signercode
  code: '0xe97020872f7888a5e710b1c6bd29a71df644239b'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xe97020872f7888a5e710b1c6bd29a71df644239b'
  is: 0
  says: the signer key signs off chain and has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eb682376, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sat0RedPacketVault: claims and refunds need the signature of one stored key; the live owner can replace
    it. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims and refunds both need the stored signer by ecrecover; the live owner replaces it by a direct setSigner: PQ-17, covered."
  claims: "fb117d741726be0da35aa12fdca3462f94dc099030c88e2c28d84d87b093053e"
related: []
---

## What happens

Claims and refunds of the SAT0 tokens that creators deposit here need an ECDSA signature from one stored signer key. If that key's account moves to real code, both stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0xeb6823769814931ef340fc091675463364581025#code) recovers the signature with ecrecover and requires the stored signer.
- [setSigner](https://etherscan.io/address/0xeb6823769814931ef340fc091675463364581025#code) lets the owner, an account that has sent transactions, replace that key.

## Reviewer notes

### Mechanism

withdrawClaims (lines 155-203) and refund (lines 205-234) both call _verify (lines 236-239), which builds an EIP-712 digest, recovers it with ecrecover in _recover (line 253) and reverts unless the result equals the stored signer. withdrawClaims and refund are the only transfers out of the vault in the source (lines 201 and 232); there is no owner sweep. setSigner (lines 104-108) is onlyOwner. At the block the signer is an account with no code and nonce 0, the owner is an account with no code and nonce 49, the vault is not paused, and it holds about 0.487 SAT0 (an unpriced token) of 21.7 deposited.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verify and _recover have none (lines 236-256).
- Ruled out: a signature-rechecked rating: the claim and refund signatures are issued by the vault's own signer, and the owner can already void outstanding ones today with setSigner or setPaused (lines 104-113), so migrating adds nothing.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin that forwards all gas (line 253).
- Ruled out: a direct path without a signature: withdrawClaims and refund both call _verify; no other function transfers SAT0 out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
