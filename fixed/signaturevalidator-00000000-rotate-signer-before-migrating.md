---
id: signaturevalidator-00000000-rotate-signer-before-migrating
format: 2
title: SignatureValidator fails if its signer takes real code without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code without ERC-1271; the owner can name a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000000c7f9ab97259c28778192b4da9d89'
  name: SignatureValidator
  code: verified
  code_url: https://etherscan.io/address/0x000000000000c7f9ab97259c28778192b4da9d89#code
  copies: 2
  family: bad8e0753f1ed324b32976cda03e5c6f
  upgradeable: 'no'
  admin: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner, or give its new code ERC-1271, before the signer key's account takes
  real code.
evidence_level: source
checks:
- id: ivs
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  lines:
  - 75
  - 82
  has: bool isValid = isValidSignatureNowCalldata(signer, hash, signature);
  says: isValidSignature returns the ERC-1271 magic value only when the stored signer's signature passes
  for:
  - evidence-1
  - what
- id: recover
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  line: 108
  has: let recovered := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the signature is recovered by the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  line: 109
  has: isValid := gt(returndatasize(), shl(96, xor(account, recovered)))
  says: the ECDSA step passes only when the precompile returns data and the recovered address is the signer; an
    empty return fails it
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  lines:
  - 114
  - 124
  has: isValid := staticcall(gas(), account, m, add(signature.length, 0x64), d, 0x20)
  says: only when the ECDSA step fails is the signer asked isValidSignature with the full signature, needing the
    magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  lines:
  - 64
  - 68
  has: function setSigner(address _newSigner) external onlyOwner {
  says: setSigner stores any new signer
  for:
  - action
  - evidence-1
  - justification
- id: onlyowner
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  lines:
  - 36
  - 39
  has: require(msg.sender == owner, "Not owner");
  says: owner-only functions accept only the stored owner
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x000000000000c7f9ab97259c28778192b4da9d89'
  fn: owner()(address)
  is: '0x0734d56DA60852A03e2Aafae8a36FFd8c12B32f1'
  says: the owner is 0x0734d56d
  for:
  - action
  - justification
- id: owner-code
  code: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
  is: empty
  says: 'the owner account has no code: a plain key'
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
  is: 864
  says: the owner has sent 864 transactions by block 26,438,999
  for:
  - justification
- id: owner-nonce-deploy
  nonce: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
  is: 846
  at: 21990700
  says: the owner had sent 846 at the deployment block, so 18 since
  for:
  - notes
- id: before
  code: '0x000000000000c7f9ab97259c28778192b4da9d89'
  is: empty
  at: 21990699
  says: no code at block 21,990,699
  for:
  - notes
- id: deployed
  code: '0x000000000000c7f9ab97259c28778192b4da9d89'
  is: contract
  at: 21990700
  says: the contract exists from block 21,990,700
  for:
  - notes
- id: signer
  call: '0x000000000000c7f9ab97259c28778192b4da9d89'
  fn: signer()(address)
  is: '0x4491fB95F2d51416688D4862f0cAeFE5281Fa3d9'
  says: the stored signer is 0x4491fb95
  for:
  - action
  - what
- id: signer-slot
  storage: '0x000000000000c7f9ab97259c28778192b4da9d89'
  slot: '0x1'
  is: '0x0000000000000000000000004491fb95f2d51416688d4862f0caefe5281fa3d9'
  says: storage slot 1 holds the signer
  for:
  - what
- id: signer-code
  code: '0x4491fb95f2d51416688d4862f0caefe5281fa3d9'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: signer-nonce
  nonce: '0x4491fb95f2d51416688d4862f0caefe5281fa3d9'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: sim-code-today
  call: '0x000000000000c7f9ab97259c28778192b4da9d89'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x000000000000c7f9ab97259c28778192b4da9d89':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x00'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with a test key installed as signer and given code that does nothing, its ECDSA signature still passes today
  for:
  - justification
  - what
- id: sim-1271
  call: '0x000000000000c7f9ab97259c28778192b4da9d89'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4491fb95f2d51416688d4862f0caefe5281fa3d9':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: when the ECDSA step fails, a signer whose code answers ERC-1271 with the magic value still passes
  for:
  - action
  - justification
  - what
- id: sim-no1271
  call: '0x000000000000c7f9ab97259c28778192b4da9d89'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4491fb95f2d51416688d4862f0caefe5281fa3d9':
      code: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when the ECDSA step fails, a signer whose code does not answer ERC-1271 fails
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x000000000000c7f9ab97259c28778192b4da9d89'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: compact-reg
  logs: '0x00000000000018df021ff2467df97ff846e09f48'
  topic: '0xc54dcaa67a8fd7b4a9aa6fd57351934c792613d5ec1acbd65274270e6de8f7e4'
  from: 21990785
  to: 21990785
  count: 1
  has: 000000000000000000000000000000000000c7f9ab97259c28778192b4da9d89
  says: The Compact logged AllocatorRegistered(uint96,address) for this contract in block 21,990,785
  for:
  - what
- id: compact-reg-tx
  tx: '0x51ec6032b616f66a7b98919297d0122597a3ec74ef0c72263a4e73b011c914e8'
  to: '0x00000000000018df021ff2467df97ff846e09f48'
  ok: true
  says: the registering transaction went to The Compact and succeeded
  for:
  - what
- id: compact-signedby
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/lib/ValidityLib.sol
  line: 78
  has: bool hasValidSigner = expectedSigner.isValidSignatureNowCalldata(messageHash.withDomain(domainSeparator),
    signature);
  says: The Compact checks a signature against the expected signer, over a hash that includes its own domain
  for:
  - evidence-2
  - what
- id: compact-bypass
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/lib/ValidityLib.sol
  line: 82
  has: if iszero(or(hasValidSigner, eq(expectedSigner, caller()))) {
  says: it reverts unless the signature passes or the expected signer is itself the caller
  for:
  - notes
- id: compact-1271
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/lib/SignatureCheckerLib.sol
  lines:
  - 66
  - 89
  has: let f := shl(224, 0x1626ba7e)
  says: when ECDSA does not recover the signer, The Compact asks the signer's isValidSignature and needs the magic
    value
  for:
  - evidence-2
  - what
- id: compact-claim
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/lib/ClaimProcessorLib.sol
  line: 97
  has: qualificationMessageHash.signedBy(allocator, allocatorSignature, domainSeparator);
  says: every claim needs the allocator's signature
  for:
  - evidence-2
  - what
- id: compact-transfer
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/lib/TransferLogic.sol
  line: 180
  has: messageHash.signedBy(allocator, transferPayload.allocatorSignature, _domainSeparator());
  says: every allocated transfer or withdrawal needs the allocator's signature
  for:
  - evidence-2
  - what
- id: compact-forced
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/TheCompact.sol
  lines:
  - 170
  - 172
  has: return _processForcedWithdrawal(id, recipient, amount);
  says: a depositor can call forcedWithdrawal
  for:
  - notes
- id: compact-forced-nosig
  source: '0x00000000000018df021ff2467df97ff846e09f48'
  file: src/lib/WithdrawalLogic.sol
  lines:
  - 93
  - 112
  has: return _withdraw(msg.sender, recipient, id, amount);
  says: a forced withdrawal pays the depositor once the reset period has passed, with no allocator signature
  for:
  - notes
- id: ivs-view
  source: '0x000000000000c7f9ab97259c28778192b4da9d89'
  file: SignatureValidator.sol
  lines:
  - 75
  - 78
  has: external view
  says: isValidSignature is a view function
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
- who: r-00000000, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SignatureValidator 0x00000000 (0x000000000000c7f9...). isValidSignature returns the ERC-1271
    magic value when its one stored signer 0x4491fb95 (no code, nonce 0) signs, trying ECDSA first and asking the
    signer''s ERC-1271 only after that fails. The Compact 0x00000000000018df... logged AllocatorRegistered for it
    at block 21,990,785. Its signedBy runs ECDSA, then this contract''s isValidSignature, for every claim (ClaimProcessorLib
    l.97) and allocated transfer or withdrawal (TransferLogic l.180), and reverts without the magic value. The caller
    bypass does not apply because this contract never makes calls. Depositors keep forcedWithdrawal. The owner 0x0734d56d
    (no code, 864 txs) can setSigner. The contract holds no ETH. Live. INFORMATIONAL PQ-17 rotate-signer-before-migrating,
    liveness: it breaks only if the signer''s account takes real code without ERC-1271. An EIP-7702 delegation keeps
    working. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish the live signer, failure without ERC-1271 after migration, and owner rotation; no duplicate exists."
  claims: "8277aff22308dec16611287368656fc6f3115f0bf354e80c71f4638c459a282e"
related: []
---

## What happens

It answers ERC-1271 for itself from one stored signer: ECDSA, then that signer's ERC-1271. It is an allocator on The Compact, which needs its approval for claims and allocated transfers. Signer code with ERC-1271, or an EIP-7702 delegation, keeps approving; real code without it stops those.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x000000000000c7f9ab97259c28778192b4da9d89#code) recovers the stored signer by ECDSA and asks its ERC-1271 only when that fails; setSigner, owner only, replaces it.
- [The Compact](https://etherscan.io/address/0x00000000000018df021ff2467df97ff846e09f48#code) checks the allocator's signature, ECDSA then ERC-1271, for every claim and allocated transfer.

## Reviewer notes

### Mechanism

isValidSignature (lines 75-82) returns 0x1626ba7e when isValidSignatureNowCalldata(signer, hash, signature) passes. That older Solady copy (lines 85-127) fails a zero signer (line 90), calls ecrecover with all remaining gas for a 64- or 65-byte signature (line 108) and passes on the stored signer (line 109); only then does it ask the signer's ERC-1271 (lines 114-125). Under EIP-8151 a signer with real code makes ecrecover return nothing, so the answer rests on the signer's code: code that returns the ERC-1271 magic value keeps approving, code that does not fails. Simulated at the block: a test signer given code still passes by ECDSA today; when ECDSA fails, signer code returning the magic value passes and code without ERC-1271 fails. The Compact 0x00000000 logged AllocatorRegistered for this address in block 21,990,785. Each claim (ClaimProcessorLib line 97) and allocated transfer or withdrawal (TransferLogic line 180) calls signedBy (ValidityLib lines 78, 82): ECDSA against this address, then this contract's isValidSignature, reverting unless it returns the magic value. setSigner (lines 64-68) lets the owner 0x0734d56d, a no-code account with 864 transactions (846 before deployment block 21,990,700), store any new signer. The signer 0x4491fb95 has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271-first check: this older Solady copy tries ecrecover first (lines 108-109) and asks the signer's ERC-1271 only after (lines 114-124) (recover, ecdsa-first, fallback). The fallback keeps a migrated signer approving if its code answers ERC-1271 (sim-1271) and fails it if not (sim-no1271), so the notice is limited to real code without ERC-1271.
- Ruled out: a break with nobody migrating: ecrecover and the ERC-1271 call both get all remaining gas (lines 108, 123).
- Ruled out: the caller bypass in The Compact: signedBy also passes when the allocator itself is the caller (ValidityLib line 82), but this contract never calls out: isValidSignature is a view and the owner functions only write storage (lines 54-82) (compact-bypass, ivs-view, setsigner).
- Ruled out: locked deposits: a depositor can still leave The Compact by forcedWithdrawal once the reset period passes, with no allocator signature (compact-forced, compact-forced-nosig); claims and allocated transfers are what stop.
- Ruled out: an unset or already-migrated key: the signer is 0x4491fb95, an account with no code (signer, signer-code).
- Ruled out: a dead owner: the owner has no code and has sent transactions since the deployment block (owner-code, owner-nonce, owner-nonce-deploy).
- Ruled out: a second signer or path: the contract stores one signer and has no other function that answers for it (lines 16-19, 54-82).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
