---
id: es0rigin-2f71f82d-rotate-signer-before-migrating
format: 2
title: ES0rigin free mint stops if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  name: ES0rigin
  code: verified
  code_url: https://etherscan.io/address/0x2f71f82d082cf7ece361f5992679fadd52b645a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0520f2cc6f82b94133fa08e55e328dc0574b4b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Pass startMint a signer whose account has no real code when reopening the mint, and rotate it before that
  account takes real code.
evidence_level: source
checks:
- id: gate
  source: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  file: contracts/ES0rigin/ERC1155Minter.sol
  line: 72
  has: if (!verifySignature(ids, signature)) {
  says: mint refuses a request whose signature does not verify
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  file: contracts/ES0rigin/ERC1155Minter.sol
  line: 178
  has: return ECDSA.recover(digest, signature) == mintConfig.signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 104
  has: _throwError(error);
  says: ECDSA.recover reverts when recovery fails
  for:
  - what
- id: startmint
  source: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  file: contracts/ES0rigin/ERC1155Minter.sol
  line: 102
  has: function startMint(address signer, uint256 maxSupplyPerToken, uint256 maxId) external onlyOwner {
  says: only the owner calls startMint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner
  source: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  file: contracts/ES0rigin/ERC1155Minter.sol
  line: 103
  has: mintConfig.signer = signer;
  says: startMint replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  file: contracts/ES0rigin/ERC1155Minter.sol
  line: 106
  has: isMintOpen = true;
  says: startMint opens the mint
  for:
  - evidence-2
  - what
- id: config
  call: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  fn: mintConfig()(address,uint256,uint256)
  is:
  - '0xd43d480cb3fbb5e0a00d3f327dd95458024530c4'
  - 5000
  - 6
  says: the stored signer is 0xd43d...30c4, with 5,000 per id and ids up to 6
  for:
  - notes
- id: owner
  call: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  fn: owner()(address)
  is: '0xe0520f2cc6f82b94133fa08e55e328dc0574b4b0'
  says: the owner that can call startMint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xe0520f2cc6f82b94133fa08e55e328dc0574b4b0'
  is: contract
  bytes: 171
  says: the owner is a 171-byte proxy contract
  for:
  - notes
- id: open
  call: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  fn: isMintOpen()(bool)
  is: false
  says: the mint is closed at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0x2f71f82d082cf7ece361f5992679fadd52b645a9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: signercode
  code: '0xd43d480cb3fbb5e0a00d3f327dd95458024530c4'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f71f82d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ES0rigin (verified): the only mint needs an ECDSA signature from the stored mintConfig.signer,
    an account without code; only the owner changes it, through startMint. A signer that takes real code stops minting
    until replaced: PQ-17, INFORMATIONAL (was LOW), liveness. Dormant at the block: the mint is closed and not paused,
    and the owner (a 2-of-4 Safe, read by the refuter) can reopen it with startMint. The old note''s claim that
    the signer is the owner was wrong. whose left empty (holds nothing). Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares ECDSA.recover with mintConfig.signer (ERC1155Minter.sol:178); startMint (onlyOwner, :102-106) resets it and reopens; isMintOpen false and paused false read at block"
  claims: "bc7bf33606da702f7810a40192230b7c8d791eac9547183dfab748558117875c"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares ECDSA.recover with mintConfig.signer (ERC1155Minter.sol:178); startMint, onlyOwner, resets it and reopens; the mint is closed and unpaused at the block, as stated"
  claims: "bc7bf33606da702f7810a40192230b7c8d791eac9547183dfab748558117875c"
related: []
---

## What happens

This ERC-1155 collection mints only with an ECDSA signature from one stored signer key, which the owner sets with startMint. The mint is closed; the owner can reopen it. If the signer's account takes real code, every mint reverts; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x2f71f82d082cf7ece361f5992679fadd52b645a9#code) recovers the signer of each request with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0xe0520f2cc6f82b94133fa08e55e328dc0574b4b0) can set a new signer and reopen the mint with startMint; the mint is closed.

## Reviewer notes

### Mechanism

mint (ERC1155Minter.sol 71-94) requires tx.origin == msg.sender, isMintOpen, then verifySignature (176-179): an EIP-712 digest of Mint(wallet, ids) with wallet = the caller, recovered with OpenZeppelin ECDSA 4.5.0 and compared with mintConfig.signer. ECDSA.recover reverts on any recovery error (lines 102-105), so when the precompile returns nothing for a signer whose account has real code, every mint reverts. startMint (102-108, onlyOwner) sets signer, maxSupplyPerToken and maxId and sets isMintOpen to true; stopMint closes it; emergencyPause and unpause (onlyOwner) gate all transfers. There is no ERC-1271 or code-size branch and no mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignature has none (lines 176-179).
- Ruled out: a mint path without the signature: mint is the only minting entry and it calls verifySignature first (lines 71-74).
- Ruled out: the signer already having code: its account is empty at the block, and it is the stored mintConfig.signer (0xd43d...30c4, the same address recovered in the 2022 mints).
- Ruled out: closed for good: the mint is closed and not paused at the block, but the owner (a 171-byte proxy contract, not shown unable to act) can reopen it with startMint, which also sets the signer.
- Ruled out: the old note's claim that the signer is the owner: the stored signer differs from owner().
- Ruled out: callerIsUser (tx.origin == msg.sender) limits minters to accounts that send their own transactions; it does not involve the signature and is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
