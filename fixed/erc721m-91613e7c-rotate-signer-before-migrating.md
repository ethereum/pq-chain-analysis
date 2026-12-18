---
id: erc721m-91613e7c-rotate-signer-before-migrating
format: 2
title: 'Dormant NFT mint: a cosigner it gets must rotate before taking real code'
status: confirmed
severity: INFORMATIONAL
justification: No cosigner is set and the sale ended; a cosigner the owner sets later is replaceable with setCosigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  name: ERC721M
  code: verified
  code_url: https://etherscan.io/address/0x91613e7c85f5a69224d5a2a53d34e12175b66570#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef59f379b48f2e92abd94adcbf714d170967925d'
value:
  usd: 29
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before setting a cosigner, pick one whose account keeps no real code or answers ERC-1271; replace it with
  setCosigner before it moves.
evidence_level: source
checks:
- id: gate
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: contracts/ERC721M.sol
  line: 405
  has: if (_cosigner != address(0)) {
  says: a mint checks a cosign signature only when a cosigner is set
  for:
  - what
- id: sigcheck
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: contracts/ERC721M.sol
  lines:
  - 572
  - 577
  has: SignatureChecker.isValidSignatureNow(
  says: assertValidCosign checks the cosigner's signature with SignatureChecker and reverts if it fails
  for:
  - evidence-1
  - what
- id: version
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: v4.7.1
  says: the library is OpenZeppelin SignatureChecker 4.7.1
  for:
  - evidence-1
- id: ecdsa-first
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: ECDSA.tryRecover(hash, signature);
  says: it first recovers with ECDSA and accepts when the cosigner comes back
  for:
  - action
  - evidence-1
  - what
- id: erc1271-after
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: IERC1271.isValidSignature.selector
  says: only after that does it ask the cosigner through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: setter
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: contracts/ERC721M.sol
  lines:
  - 115
  - 116
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner replaces the cosigner with setCosigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-stages
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: contracts/ERC721M.sol
  line: 159
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
  says: the owner can set new sale stages
  for:
  - what
- id: cosigner-unset
  storage: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  slot: '0xa'
  is: '0x00000000000000000000000000000000000000000000000000000000012c0001'
  says: slot 10 packs _mintable=1, expiry 300 seconds and a zero _cosigner
  for:
  - justification
  - what
- id: cosigner-unset-call
  call: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  fn: getCosignDigest(address,uint32,uint64)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 0
  reverts_with: '0xa77a9f66'
  says: 'getCosignDigest reverts with CosignerNotSet: no cosigner is set'
  for:
  - justification
  - what
- id: stages-one
  call: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  fn: getNumberStages()(uint256)
  is: 1
  says: there is one sale stage
  for:
  - what
- id: stage-ended
  call: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1794969479
  reverts: true
  says: at the block's time no stage is active (InvalidStage)
  for:
  - justification
  - what
- id: owner
  call: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  fn: owner()(address)
  is: '0xef59f379b48f2e92abd94adcbf714d170967925d'
  says: the owner
  for:
  - what
- id: owner-eoa
  nonce: '0xef59f379b48f2e92abd94adcbf714d170967925d'
  is: 270
  says: the owner is an account that has sent 270 transactions
  for:
  - what
- id: owner-nocode
  code: '0xef59f379b48f2e92abd94adcbf714d170967925d'
  is: empty
  says: 'the owner''s account has no code: it is a key, which signs owner calls directly'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  is: 16000000000000000
  says: the contract holds 0.016 ETH of mint proceeds
  for:
  - whose
- id: withdraw
  source: '0x91613e7c85f5a69224d5a2a53d34e12175b66570'
  file: contracts/ERC721M.sol
  lines:
  - 474
  - 476
  has: function withdraw() external onlyOwner {
  says: only the owner withdraws the ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91613e7c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC721M mint: cosigned mints check the cosigner with OpenZeppelin SignatureChecker 4.7.1 (ECDSA
    first, ERC-1271 only after it fails); dormant: no cosigner set and the only stage ended 2023-12-20; the owner
    (no code, 270 transactions) can set stages and a cosigner again. LOW -> INFORMATIONAL PQ-17. Holds 0.016 ETH
    of mint proceeds only the owner can withdraw. The refuter agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: SignatureChecker 4.7.1 ECDSA-first order, the unset cosigner, the ended stage, and the owner-only setters. PQ-17 INFORMATIONAL fits as a dormant migration notice."
  claims: "0346419d36ff969d86e3fde259ea9bc901f1288d258625ab705f4b86e894d572"
related: []
---

## What happens

This NFT mint checks a cosigner's signature first by ECDSA, then by ERC-1271, when the owner has set a cosigner. No cosigner is set and its only sale stage ended in December 2023; the owner can set both again. A cosigner moving to real code without ERC-1271 would then block cosigned mints.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x91613e7c85f5a69224d5a2a53d34e12175b66570#code) checks the cosigner with OpenZeppelin 4.7.1 SignatureChecker, ECDSA before ERC-1271; setCosigner replaces it.

## Reviewer notes

### Mechanism

mint and crossmint call _mintInternal, which checks a signature only when _cosigner is non-zero (line 405): assertValidCosign (lines 570-577) calls OpenZeppelin 4.7.1 SignatureChecker.isValidSignatureNow, which first runs ECDSA.tryRecover and accepts if it returns the cosigner (lines 30-33), else asks the cosigner through ERC-1271 isValidSignature (lines 35-40). Under EIP-8151 a cosigner with real code no longer recovers, so only an ERC-1271 answer keeps cosigned mints working. At the block _cosigner is zero (storage slot 10 packs _mintable=1, expiry 300 and a zero cosigner; getCosignDigest reverts CosignerNotSet), and the single stage ended at 1703030401, so getActiveStageFromTimestamp reverts InvalidStage: no mint goes through today. The owner, an EOA with 270 transactions, can restart it with setStages/updateStage and set a cosigner with setCosigner (onlyOwner, lines 115-116).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a code-first ERC-1271 check: OpenZeppelin 4.7.1 SignatureChecker tries ECDSA first and ERC-1271 only after (lines 30-40), so a cosigner whose new code does not answer ERC-1271 loses the path.
- Ruled out: a rated issue under EIP-8151 alone: no cosigner is set, no signature is checked at the block, and the dossier lists no replays or recent calls; the recovery forwards all gas through OpenZeppelin ECDSA.
- Ruled out: the owner's own migration: owner functions use msg.sender, not a signature.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
