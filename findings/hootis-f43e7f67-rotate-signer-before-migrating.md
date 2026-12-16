---
id: hootis-f43e7f67-rotate-signer-before-migrating
format: 2
title: Hootis mint signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  name: Hootis
  code: verified
  code_url: https://etherscan.io/address/0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11#code
  copies: 1
  upgradeable: 'no'
  admin: '0x206c3367b7cf6112b4462ec1c1114bd12d07597b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist and waitlist signers with setAllowlistSigner and setWaitlistSigner before either signer
  moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  file: contracts/Hootis.sol
  line: 158
  has: return _hash.toEthSignedMessageHash().recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  file: contracts/Hootis.sol
  lines:
  - 103
  - 111
  has: signerAddressAllowlist,
  says: mintAllowlist reverts unless the allowlist signer signed the caller's address
  for:
  - evidence-1
  - what
- id: wait
  source: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  file: contracts/Hootis.sol
  lines:
  - 123
  - 131
  has: signerAddressWaitlist,
  says: mintWaitlist reverts unless the waitlist signer signed the caller's address
  for:
  - what
- id: setters
  source: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  file: contracts/Hootis.sol
  lines:
  - 169
  - 175
  has: function setWaitlistSigner(address signer) external onlyOwner {
  says: the owner replaces the allowlist and waitlist signers
  for:
  - action
  - evidence-2
  - justification
- id: stagefn
  source: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  file: contracts/Hootis.sol
  lines:
  - 161
  - 163
  has: function setSaleStage(uint256 newStage) external onlyOwner {
  says: the owner sets the sale stage
  for:
  - evidence-2
- id: stage
  call: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  fn: saleStage()(uint8)
  is: 0
  says: the sale stage is Stop
  for:
  - what
- id: supply
  call: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  fn: totalSupply()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: owner
  call: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  fn: owner()(address)
  is: '0x206c3367b7cf6112b4462ec1c1114bd12d07597b'
  says: the owner that can replace the signers
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x206c3367b7cf6112b4462ec1c1114bd12d07597b'
  is: 58
  says: the owner account has sent 58 transactions
  for:
  - evidence-2
  - justification
- id: sig-allow
  storage: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  slot: '0xd'
  is: '0x0000000000000000000000006dc1de4197697e67bc739461a571c1a0903eccbd'
  says: the allowlist signer is set
  for:
  - what
- id: sig-wait
  storage: '0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11'
  slot: '0xe'
  is: '0x000000000000000000000000a3910ba8efd5dfe30a072ea98f0aec08ae6d23ea'
  says: the waitlist signer is set and the stage byte packed with it is 0
  for:
  - what
- id: owner-code
  code: '0x206c3367b7cf6112b4462ec1c1114bd12d07597b'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f43e7f67, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hootis NFT mints to allowlist and waitlist buyers only with an ECDSA signature from one stored
    signer per list; no ERC-1271 path. The owner (a live account) replaces either signer with setAllowlistSigner
    or setWaitlistSigner, so it breaks only if a signer migrates unprepared: a migration notice, PQ-17 INFORMATIONAL
    (was LOW). The sale is stopped and nothing is minted; the owner can reopen it with setSaleStage. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (Hootis.sol:158) compares an ECDSA recovery with stored signers that the live EOA owner replaces via setAllowlistSigner/setWaitlistSigner (169-175); stage 0 and supply 0 read"
  claims: "1aef25628315d08047c562402c407730154773d6f847786ee29f85c954a7f386"
related: []
---

## What happens

This NFT mints to allowlist and waitlist buyers only with an ECDSA signature from one stored signer per list. If a signer's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale is stopped and nothing has been minted.

## Evidence

- The [verified source](https://etherscan.io/address/0xf43e7f67b2d419e09882a2e16ceb5f2d129d4e11#code) recovers the signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x206c3367b7cf6112b4462ec1c1114bd12d07597b) can replace either signer and reopen the sale with setSaleStage.

## Reviewer notes

### Mechanism

mintAllowlist and mintWaitlist (Hootis.sol lines 95-133) check the sale stage, then call _verify, which recovers the signature over the caller's address with OpenZeppelin ECDSA and compares it with signerAddressAllowlist or signerAddressWaitlist (line 158); a mismatch reverts with Hootis__InvalidSigner. setAllowlistSigner and setWaitlistSigner (lines 169-175, onlyOwner) replace the stored signers. setSaleStage (lines 161-163, onlyOwner) opens or stops the sale. At the block the stage is Stop (0), totalSupply is 0, the stored signers are 0x6dc1...ccbd and 0xa391...23ea (both without code, nonce 0), and the owner 0x206c...597b is an account without code that has sent 58 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _verify has none (line 158).
- Ruled out: a direct mint without the signature for buyers: only mintDev (onlyOwner, mints to the owner) mints otherwise (lines 135-140).
- Ruled out: a closed path: the sale is stopped but the live owner can reopen it with setSaleStage, so the notice stands.
- Ruled out: a user signature: buyers do not sign; the signed message is the caller's address, signed by the list signer.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
