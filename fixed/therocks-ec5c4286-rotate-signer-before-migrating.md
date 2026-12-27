---
id: therocks-ec5c4286-rotate-signer-before-migrating
format: 2
title: The Rocks mint refuses vouchers if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  name: TheRocks
  code: verified
  code_url: https://etherscan.io/address/0xec5c42864cb41e0e7f508cb958267045fd683381#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8ea007c929058ccdf4a59ed3e38803a2444e2a4a'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setTrustedSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  file: src/TheRocks.sol
  line: 67
  has: require(digest.recover(sig) == trustedSigner, "bad signature");
  says: mint accepts a voucher only when its ECDSA signer equals the stored trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: signer-server
  source: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  file: src/TheRocks.sol
  line: 30
  has: address public trustedSigner;   // endereço público do SIGNER_PRIVATE_KEY (servidor)
  says: the source says trustedSigner is the public address of the server's signing key
  for:
  - action
  - what
- id: setter
  source: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  file: src/TheRocks.sol
  lines:
  - 104
  - 106
  has: function setTrustedSigner(address s) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setopen
  source: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  file: src/TheRocks.sol
  lines:
  - 100
  - 102
  has: function setMintOpen(bool v) external onlyOwner {
  says: the owner can open or close minting
  for:
  - what
- id: withdraw
  source: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  file: src/TheRocks.sol
  lines:
  - 121
  - 124
  has: function withdraw(address payable to) external onlyOwner {
  says: the owner withdraws all ETH the mint collects
  for:
  - whose
- id: owner
  call: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  fn: owner()(address)
  is: '0x8ea007c929058ccdf4a59ed3e38803a2444e2a4a'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x8ea007c929058ccdf4a59ed3e38803a2444e2a4a'
  is: 2
  says: the owner is an account that has sent transactions, so it is live
  for:
  - justification
- id: signer
  call: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  fn: trustedSigner()(address)
  is: '0x9f93e53d34f4db0f35edafb811fbee41afae799e'
  says: the stored voucher signer at the block
  for:
  - what
- id: signer-key
  code: '0x9f93e53d34f4db0f35edafb811fbee41afae799e'
  is: empty
  says: the signer's account has no code at the block, so its vouchers verify today
  for:
  - what
- id: closed
  call: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  fn: mintOpen()(bool)
  is: false
  says: minting is closed at the block
  for:
  - what
- id: minted
  call: '0xec5c42864cb41e0e7f508cb958267045fd683381'
  fn: totalMinted()(uint256)
  is: 0
  says: no token has been minted at the block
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
- who: r-ec5c4286, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: mints need the stored signer''s voucher, and the owner can replace it by a direct
    call'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every mint needs the stored signer's voucher; the live owner replaces it; minting is closed and nothing is minted at the block: PQ-17, INFORMATIONAL."
  claims: "32b23588bd34478a2543c9163eb246ab6cf59bdf85ec1fa0e8f2449249fbc085"
related: []
---

## What happens

This NFT mints only with a voucher signed by its server's key, checked with ECDSA; the owner can replace that key. Minting is closed and nothing is minted yet; the owner can reopen it. If the key's account takes real code, every voucher fails; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xec5c42864cb41e0e7f508cb958267045fd683381#code) requires the ECDSA signer of the voucher to equal trustedSigner, which setTrustedSigner (owner only) replaces.

## Reviewer notes

### Mechanism

mint (TheRocks.sol, lines 52-82) builds an EIP-712 MintAuth digest over the caller, token id, price, salt and deadline, recovers its signer with OpenZeppelin ECDSA and requires it to equal the stored trustedSigner (line 67). setTrustedSigner (lines 104-106, onlyOwner) replaces that address; setMintOpen (lines 100-102, onlyOwner) opens or closes minting. At block 26,438,999 trustedSigner is 0x9f93...799e, an account with no code and nonce 0; mintOpen is false; totalMinted is 0; the owner 0x8ea0...2a4a is an account with no code and nonce 2. withdraw (lines 121-124, onlyOwner) sends all ETH to an address the owner chooses, so mint payments are the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint compares only the ECDSA-recovered address (line 67).
- Ruled out: a path closed for good: mintOpen is false but the owner, an account with no code and nonce 2, can call setMintOpen.
- Ruled out: a direct path without the voucher: mint is the only function that mints, and it always checks the signature.
- Ruled out: a signature rechecked later (a rated finding): a voucher pays nothing until it is used, and the owner can already void vouchers without migrating by closing the mint or replacing the signer.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
