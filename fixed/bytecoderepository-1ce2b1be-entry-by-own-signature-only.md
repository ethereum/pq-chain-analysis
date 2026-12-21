---
id: bytecoderepository-1ce2b1be-entry-by-own-signature-only
format: 2
title: Gearbox bytecode authors can no longer upload once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an author moves its account to real code, and the author can upload what it needs
  first.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  name: BytecodeRepository
  project: gearbox-protocol
  label: 'Gearbox: Bytecode Repository'
  code: verified
  code_url: https://etherscan.io/address/0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a#code
  copies: 2
  family: ce8154430d257cb425f57c454b0105dc
  upgradeable: 'no'
  admin: '0xb1576bba248d48cbdf50000db84a0df8cde7b3ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 126
impact: liveness
action: Upload any bytecode an author still needs to publish before moving that author's account to real code.
evidence_level: source
checks:
- id: upload-sender
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 243
  has: if (block.chainid == 1 && msg.sender != bytecode.author) revert CallerIsNotBytecodeAuthorException(msg.sender);
  says: on mainnet only the author itself can call uploadBytecode
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: upload-recover
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  lines:
  - 244
  - 245
  has: address author = ECDSA.recover(_hashTypedDataV4(bytecodeHash), bytecode.authorSignature);
  says: the upload reverts unless the ECDSA signature recovers to the author
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upload-head
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 233
  has: function uploadBytecode(Bytecode calldata bytecode) external override nonZeroAddress(bytecode.author) {
  says: uploadBytecode carries no pause or role modifier, only a non-zero author check
  for:
  - what
- id: no-pause
  selector: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  fn: paused()
  absent: true
  says: the runtime code has no paused() function
  for:
  - what
- id: ecdsa-lib
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: lib/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and asks no contract
  for:
  - evidence-1
  - what
- id: team
  source: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  file: contracts/global/BytecodeRepository.sol
  line: 2
  has: Gearbox Protocol
  says: the verified source names Gearbox Protocol
  for:
  - project
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  is: '0'
  says: the repository holds no ETH
  for:
  - notes
- id: owner
  call: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  fn: owner()(address)
  is: '0xb1576bba248d48cbdf50000db84a0df8cde7b3ca'
  says: the repository's immutable owner
  for:
  - notes
- id: tx-upload
  tx: '0x5c434858036ebad5193eed579dff4f5af5df1b19cb258e0c04f005f4d0661006'
  to: '0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a'
  ok: true
  says: a successful uploadBytecode call to this repository
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ce2b1be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with one sentence added by its author for the rule change of #1193: uploadBytecode is live
    at the block, with no pause and no allowlist, guarded only by the type and version checks, the caller being
    the author on mainnet, and the author''s ECDSA signature; a recent upload succeeded. To fit the length limit
    the author moved ''holds no ETH'' to the notes; the owner''s byte size stays dropped after the earlier card
    check. PQ-21, INFORMATIONAL, as before. The refuter had agreed.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: uploadBytecode needs msg.sender == author and an ECDSA signature recovering to the author (BytecodeRepository.sol:243-245), no 1271, no other store path; no pause, live"
  claims: "2e9795fb597286723df45b0aecf768eed5fe7bb46ab575e24cb7a2fe6fb0e9b7"
related: []
---

## What happens

This repository stores the code Gearbox deploys from. On mainnet an author must send its upload itself and sign it with ECDSA. An author whose account takes real code can no longer upload; an EIP-7702 delegation keeps working. Uploads are live at the block: no pause or allowlist guards them.

## Evidence

- [uploadBytecode](https://etherscan.io/address/0x1ce2b1be96a082b1b1539f80d5d8f82ec06a0f9a#code) requires the caller to be the author and recovers the author's signature with ECDSA, with no other check.
- A successful [upload](https://etherscan.io/tx/0x5c434858036ebad5193eed579dff4f5af5df1b19cb258e0c04f005f4d0661006), which on mainnet its author must send and sign itself.

## Reviewer notes

### Mechanism

uploadBytecode (lines 233-264) hashes the Bytecode struct with EIP-712, requires msg.sender == bytecode.author on chain id 1 (line 243), then recovers the author's signature with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all gas (ECDSA.sol line 139), and reverts unless it equals bytecode.author (lines 244-245). There is no ERC-1271 branch and no other function that stores bytecode. Under EIP-8151 an author with real code recovers nothing, so its uploads revert. For public domains, allowPublicContract makes the first author the contract type's owner and refuses later bytecode by any other author (lines 383-390), so a migrated owner of a public type can publish no new version until the repository owner (immutable, 0xb157...b3ca, a contract) calls removePublicContractType (lines 398-419). The path is live: its only guards are a non-zero author, a valid type and version (pure checks, lines 233-238), that this type and version is not yet allowed (lines 239-241), the caller and the signature; the code has no pause and the repository holds no ETH. No setter gates uploads; the owner-only removePublicContractType clears allowed versions, and forbidInitCode affects only deploy. Bytecode already uploaded and allowed is deployed by deploy (lines 174-200) without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for authors with code: uploadBytecode has none (lines 243-245); ECDSA.recover only calls ecrecover.
- Ruled out: a direct path without a signature: the caller check on line 243 is required in addition to the signature, not instead of it.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas; the dossier lists no replay of this code.
- Ruled out: auditors: submitAuditReport (lines 319-336) recovers an approved auditor's signature with ECDSA; the owner can add or remove auditors (lines 500-512), and five auditors are approved at the block. That is a separate key-rotation notice for the auditors, not folded in here.
- Ruled out: the earlier claim that a real transaction reverts with code at the signer: the dossier lists no replay for this code, so the card rests on source only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
