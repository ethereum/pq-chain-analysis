---
id: holdingcontract-4ab2db7a-rotate-signer-before-migrating
format: 2
title: NFT burns stop if the KYC signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  name: HoldingContract
  code: verified
  code_url: https://etherscan.io/address/0x4ab2db7a957e02ab1830793534b07e1898ee253e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0aa1f3d61e7c325ae795737266c5fd6839819b86'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: burnsig
  source: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  file: HoldingContract.sol
  lines:
  - 62
  - 64
  has: require(_verifySignature(signer, hash, signature), "Invalid signature");
  says: burnTokens needs a signature by the stored signer over the caller's address
  for:
  - evidence-1
  - what
- id: verify
  source: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  file: HoldingContract.sol
  line: 122
  has: return _signer == ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(_hash), _signature);
  says: the signature is checked only by ECDSA recovery and an address comparison
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  slot: '0x2'
  is: '0x000000000000000000000000bd9fcc23c6b8a5966318dc2b4800e2d06180aeb4'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0xbd9fcc23c6b8a5966318dc2b4800e2d06180aeb4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: setsigner
  source: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  file: HoldingContract.sol
  lines:
  - 128
  - 130
  has: function setSigner(address wallet) public onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  fn: owner()(address)
  is: '0x0aa1f3d61e7c325ae795737266c5fd6839819b86'
  says: the owner that can replace the signer and lift the pause
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x0aa1f3d61e7c325ae795737266c5fd6839819b86'
  is: 3841
  says: the owner is an account that sends transactions
  for:
  - action
- id: paused
  call: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  fn: isPaused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: setpaused
  source: '0x4ab2db7a957e02ab1830793534b07e1898ee253e'
  file: HoldingContract.sol
  lines:
  - 141
  - 143
  has: function setPaused(bool state) public onlyOwner {
  says: the owner can lift the pause
  for:
  - what
- id: signernonce
  nonce: '0xbd9fcc23c6b8a5966318dc2b4800e2d06180aeb4'
  is: 0
  says: the signer key has never sent a transaction, so it is presumed live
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
- who: r-4ab2db7a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HoldingContract: burnTokens accepts a deposit only with an ECDSA signature from the stored signer
    (code-less); owner (live EOA) can rotate with setSigner; paused at the block, owner can resume with setPaused.
    Migration notice, INFORMATIONAL (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: burnTokens (HoldingContract.sol:62-64,122) trusts a stored signer replaceable by onlyOwner setSigner (:128); signer slot 2, owner EOA (no code, nonce 3841) and isPaused=true read on node; path dormant."
  claims: "0d2944f16c3ba69307464d8e709e0a20d4b34f38d51aeac7de4e43ca3d3dfc9b"
related: []
---

## What happens

This contract takes in allowed NFTs from a wallet that shows an ECDSA signature by one stored signer key, a KYC approval. If that signer's account takes real code, no burn passes; an EIP-7702 delegation keeps working. The contract is paused at this block, and its owner can resume it.

## Evidence

- [burnTokens](https://etherscan.io/address/0x4ab2db7a957e02ab1830793534b07e1898ee253e#code) requires an ECDSA signature by the stored signer over the caller's address; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

burnTokens (lines 62-82) is notPaused and hashes msg.sender, then _verifySignature (lines 121-123) compares the stored signer with ECDSA.recover of the EIP-191 hash of it; on success it pulls each allowed ERC-721 or ERC-1155 batch from the caller into the contract. The signer sits in storage slot 2 (0xbd9fcc23...aeb4, an account with no code and nonce 0). setSigner (lines 128-130) is onlyOwner; the owner is an EOA with nonce 3,841. isPaused is true at the block; setPaused (lines 141-143) is onlyOwner, so the path is dormant and the owner can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature only compares the recovered address (lines 121-123).
- Ruled out: another way to make the same deposit without the signature: burnTokens is the only function that pulls tokens in and emits TokensDeposited; adminTransfer (lines 98-114) only sends tokens out, for addresses the owner marks admin.
- Ruled out: a closed path: the pause is lifted by setPaused, and the owner is an EOA that has sent 3,841 transactions.
- Ruled out: a fault under EIP-8151 alone: the recovery goes through OpenZeppelin ECDSA in the contract's own code, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
