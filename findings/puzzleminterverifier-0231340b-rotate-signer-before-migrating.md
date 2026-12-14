---
id: puzzleminterverifier-0231340b-rotate-signer-before-migrating
format: 2
title: Temple STRAT relic mints stop if the pass signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the executor, a live account, can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  name: PuzzleMinterVerifier
  project: temple
  code: verified
  code_url: https://etherscan.io/address/0x0231340bbaf990b3aa9f2b095b9dc11e493059c1#code
  copies: 2
  family: 299eda3f126c50221a9fb2ca2341ea97
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the pass signer with setSigner, from the executor account, before that key's account takes real
  code.
evidence_level: source
checks:
- id: recover-verify
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: contracts/nexus/PuzzleMinterVerifier.sol
  lines:
  - 35
  - 38
  has: address _signer = ECDSA.recover(digest, signature);
  says: verify compares an ECDSA recovery with the stored signer
  for:
  - notes
- id: recover-params
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: contracts/nexus/PuzzleMinterVerifier.sol
  lines:
  - 41
  - 50
  has: return signer == ECDSA.recover(digest, signature);
  says: verifyWithParams returns whether the ECDSA recovery of the EIP-712 digest equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is reported as InvalidSignature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 163
  - 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on that error
  for:
  - justification
  - what
- id: setsigner
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: contracts/nexus/PuzzleMinterVerifier.sol
  lines:
  - 28
  - 32
  has: function setSigner(address _signer) external override onlyElevatedAccess {
  says: setSigner replaces the stored signer with any non-zero address, behind onlyElevatedAccess
  for:
  - action
  - evidence-1
  - justification
- id: elevated
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: contracts/nexus/access/ElevatedAccess.sol
  lines:
  - 72
  - 76
  has: caller == executor || explicitFunctionAccess[caller][fnSelector]
  says: onlyElevatedAccess admits the executor, or an address granted that function
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  fn: signer()(address)
  is: '0xCBd7Ab6abC38985DFF0e295c691cA571f74E680f'
  says: the stored signer at the block
  for:
  - what
- id: signer-slot
  storage: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  slot: '0x5'
  is: '0x000000000000000000000000cbd7ab6abc38985dff0e295c691ca571f74e680f'
  says: slot 5 holds the stored signer
  for:
  - notes
- id: signer-eoa
  code: '0xcbd7ab6abc38985dff0e295c691ca571f74e680f'
  is: empty
  says: the signer's account has no code
  for:
  - justification
- id: executor
  call: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  fn: executor()(address)
  is: '0xC785695710292c042a2de8A0Ba16F3a054cC2eAD'
  says: the executor at the block
  for:
  - action
  - evidence-1
  - justification
- id: executor-eoa
  code: '0xc785695710292c042a2de8a0ba16f3a054cc2ead'
  is: empty
  says: the executor's account has no code
  for:
  - action
  - justification
- id: executor-nonce
  nonce: '0xc785695710292c042a2de8a0ba16f3a054cc2ead'
  is: 43
  says: the executor has sent 43 transactions
  for:
  - justification
- id: rotate-sim
  call: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xC785695710292c042a2de8A0Ba16F3a054cC2eAD'
  is: 0x
  says: setSigner from the executor succeeds at the block
  for:
  - action
  - justification
- id: rotate-denied
  call: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  data: '0x6c19e783000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0xc0185c64'
  says: setSigner from another address reverts with InvalidAccess()
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  is: '0'
  says: the verifier holds no ETH
  for:
  - notes
- id: minter-verifier
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  fn: verifier()(address)
  is: '0x0231340BBAf990B3Aa9f2B095b9DC11e493059c1'
  says: the StratRelic minter's verifier is this address
  for:
  - evidence-2
  - what
- id: minter-mint
  source: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  file: contracts/nexus/partners/StratRelic.sol
  lines:
  - 122
  - 144
  has: _mintPostValidation(to, puzzleId, nonce, signature);
  says: mint and mintAllowList both go through _mintPostValidation with the pass
  for:
  - evidence-2
  - what
- id: minter-calls
  source: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  file: contracts/nexus/partners/StratRelic.sol
  lines:
  - 180
  - 193
  has: bool verified = verifier.verifyWithParams(to, puzzleId, nonce, signature);
  says: _mintPostValidation asks the verifier, reverts InvalidSignature on false, then mints the next token and
    advances the index
  for:
  - evidence-2
  - what
- id: active
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  fn: isActive()(bool)
  is: 'true'
  says: the minter's mint is active
  for:
  - what
- id: allowlist-off
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  fn: isAllowListActive()(bool)
  is: 'false'
  says: the minter's allow list is off, so mint is open
  for:
  - what
- id: next-id
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  fn: nextTokenId()(uint256)
  is: '1'
  says: the index is still at its start, 1, so no token has been minted
  for:
  - what
- id: supply
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  fn: totalSupply()(uint256)
  is: '0'
  says: the minter has no tokens
  for:
  - what
- id: mint-sim
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  data: '0x731133e9000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418c4d470b47c834045dfabc0a22fd5dd48097534ebd8c8292661bcdfe504783f541b6bb4c3f8ce2e2af37ad3a66916917d5b6df447e3626c27f0545b0cf666c731b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the verifier's signer slot set to a test key, the minter's mint(0xbeef, 1, 1, pass) with that key's
    pass succeeds at the block
  for:
  - what
- id: mint-unsigned
  call: '0x6515e7d6051263aceb9f4e1dc8205196abb992b4'
  data: '0x731133e9000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418c4d470b47c834045dfabc0a22fd5dd48097534ebd8c8292661bcdfe504783f541b6bb4c3f8ce2e2af37ad3a66916917d5b6df447e3626c27f0545b0cf666c731b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x8baa579f'
  says: without the stored signer's pass the minter reverts with InvalidSignature()
  for:
  - evidence-2
  - what
- id: minter2-verifier
  call: '0x5e5c4e247ba075d1191480bae2ae260e71ab1b1d'
  fn: verifier()(address)
  is: '0x0231340BBAf990B3Aa9f2B095b9DC11e493059c1'
  says: the second StratRelic minter's verifier is also this address
  for:
  - notes
- id: minter2-paused
  call: '0x5e5c4e247ba075d1191480bae2ae260e71ab1b1d'
  fn: isActive()(bool)
  is: 'false'
  says: the second minter's mint is paused
  for:
  - notes
- id: minter2-exec
  call: '0x5e5c4e247ba075d1191480bae2ae260e71ab1b1d'
  fn: executor()(address)
  is: '0xC785695710292c042a2de8A0Ba16F3a054cC2eAD'
  says: the second minter's executor is 0xc7856957
  for:
  - notes
- id: minter2-setactive
  source: '0x5e5c4e247ba075d1191480bae2ae260e71ab1b1d'
  file: contracts/nexus/partners/StratRelic.sol
  lines:
  - 108
  - 112
  has: function setMintActive(bool active) external override onlyElevatedAccess {
  says: the executor sets the second minter active with setMintActive
  for:
  - notes
- id: twin-code
  code: '0x8d3671d794d511bb0e3d28e260f8e2233c0653ab'
  is: contract
  bytes: 5335
  says: the twin runs 5,335 bytes of code
  for:
  - notes
- id: twin-signer
  call: '0x8d3671d794d511bb0e3d28e260f8e2233c0653ab'
  fn: signer()(address)
  is: '0xC785695710292c042a2de8A0Ba16F3a054cC2eAD'
  says: the twin's signer is the executor 0xc7856957
  for:
  - notes
- id: team
  source: '0x0231340bbaf990b3aa9f2b095b9dc11e493059c1'
  file: contracts/nexus/PuzzleMinterVerifier.sol
  line: 3
  has: // Temple (nexus/PuzzleMinterVerifier.sol)
  says: the verified source names Temple as its project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0231340b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PuzzleMinterVerifier 0x0231340b (Temple): verifyWithParams returns signer == OZ ECDSA.recover
    of an EIP-712 pass; OZ recover reverts on a zero recovery. StratRelic minter 0x6515e7d6 (verified on Sourcify)
    has this as verifier() and mints only with a pass that verifies here; at block 26,438,999 it is active, allow
    list off, nextTokenId 1 (nothing minted yet). Second StratRelic 0x5e5c4e24 also points here but is paused (isActive
    false). Signer 0xcbd7ab6a and executor 0xc7856957 (nonce 43) have no code; setSigner from the executor succeeds
    in simulation, from another address reverts InvalidAccess. Simulated mint with a test key in signer slot 5 succeeds.
    Holds no ETH. No ERC-1271 path. Rated INFORMATIONAL PQ-17 (rotate-signer-before-migrating), liveness, whose
    null. Twin 0x8d3671d7 (5,335 bytes, signer = executor) is not used by either minter''s verifier() and is its
    own row. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish the live ECDSA-only mint path, its failure under signer migration, and working executor key rotation; no duplicate exists."
  claims: "97d315a17ec3326791cb81f61572a8806b11289310b22839e8e5f1e0338ca9df"
related: []
---

## What happens

Temple's STRAT relic minter mints only with a pass this verifier checks by ECDSA against one stored signer key. If that key's account takes real code, the check reverts and so does every mint; an EIP-7702 delegation keeps working. At the block the mint is open and nobody has minted.

## Evidence

- [verifyWithParams](https://etherscan.io/address/0x0231340bbaf990b3aa9f2b095b9dc11e493059c1#code) compares an ECDSA recovery with the stored signer; the executor replaces it with setSigner.
- [The minter's mint](https://etherscan.io/address/0x6515e7d6051263aceb9f4e1dc8205196abb992b4#code) asks this verifier and reverts InvalidSignature when it returns false.

## Reviewer notes

### Mechanism

The StratRelic minter 0x6515e7d6 (verified on Sourcify) stores this address as verifier. Its mint and mintAllowList (lines 122-144) call _mintPostValidation, which calls verifyWithParams(to, puzzleId, nonce, signature) on this verifier with all gas, reverts InvalidSignature on false and mints the next token to `to` (lines 180-193). verifyWithParams (lines 41-50) builds an EIP-712 digest of player, puzzleId and nonce and returns signer == ECDSA.recover(digest, signature). OpenZeppelin 5 recover turns a zero ecrecover result into InvalidSignature and reverts with ECDSAInvalidSignature (ECDSA.sol 142-145, 163-167). Under EIP-8151 a signer with real code recovers as zero, so every pass reverts and every mint with it. setSigner (lines 28-32) replaces the signer with any non-zero address behind onlyElevatedAccess, which admits the executor or an address granted that function (ElevatedAccess.sol 72-76, 84-85). At block 26,438,999 the signer 0xcbd7ab6a and the executor 0xc7856957 have no code; a simulated setSigner from the executor succeeds and one from another address reverts InvalidAccess. The minter is active, its allow list is off and nextTokenId is 1, so no token has been minted; simulated with the signer slot set to a test key, mint(0xbeef, 1, 1, pass) from a new caller succeeds, and without the stored signer's pass it reverts InvalidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify and verifyWithParams only run ECDSA recovery (lines 35-50).
- Ruled out: a direct call by the signer key for the same act: the minter's only mints, mint and mintAllowList, both go through the pass check (lines 122-144, 180-193).
- Ruled out: breaks by itself: recovery goes through Solidity's ecrecover with all gas, and the minter's call to the verifier forwards all gas; no fixed gas amount.
- Ruled out: path closed: the minter is active and the signer and executor are set to accounts with no code.
- Ruled out: the second StratRelic minter 0x5e5c4e247ba075d1191480bae2ae260e71ab1b1d also has this verifier as verifier(), but its mint is paused (isActive false); its executor 0xc7856957 can reopen it with setMintActive.
- Ruled out: the twin 0x8d3671d794d511bb0e3d28e260f8e2233c0653ab runs 5,335 bytes of code like this address, with the executor 0xc7856957 as its signer; neither minter's verifier() returns it, so it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
