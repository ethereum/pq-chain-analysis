---
id: puzzleminterverifier-a4268d43-rotate-signer-before-migrating
format: 2
title: Temple puzzle shard mints stop if the pass signer's account takes real code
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
  address: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  name: PuzzleMinterVerifier
  project: temple
  code: verified
  code_url: https://etherscan.io/address/0xa4268d4331d3c38c085b0a098c66fcd733ebf625#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the pass signer with setSigner, from the executor account, before that key's account takes real
  code.
evidence_level: source
checks:
- id: recover-params2
  source: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  file: contracts/nexus/PuzzleMinterVerifier.sol
  lines:
  - 53
  - 61
  has: return signer == ECDSA.recover(digest, signature);
  says: the three-argument verifyWithParams returns whether the ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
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
  source: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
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
  source: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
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
  source: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  file: contracts/nexus/access/ElevatedAccess.sol
  lines:
  - 70
  - 76
  has: caller == executor || explicitFunctionAccess[caller][fnSelector]
  says: onlyElevatedAccess admits the executor, or an address granted that function
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  fn: signer()(address)
  is: '0xCBd7Ab6abC38985DFF0e295c691cA571f74E680f'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0xcbd7ab6abc38985dff0e295c691ca571f74e680f'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: executor
  call: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  fn: executor()(address)
  is: '0xb072597C4bC596B1330FaD4a1C3a5d7BCFD5Af41'
  says: the executor at the block
  for:
  - action
  - justification
- id: executor-eoa
  code: '0xb072597c4bc596b1330fad4a1c3a5d7bcfd5af41'
  is: empty
  says: the executor's account has no code
  for:
  - action
  - justification
- id: executor-nonce
  nonce: '0xb072597c4bc596b1330fad4a1c3a5d7bcfd5af41'
  is: 6
  says: the executor has sent 6 transactions
  for:
  - action
  - justification
- id: minter-has-this
  bytecode: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  has: a4268d4331d3c38c085b0a098c66fcd733ebf625
  says: the minter's runtime code holds this verifier's address as a constant
  for:
  - what
- id: minter-verifier
  call: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  fn: verifier()(address)
  is: '0xA4268D4331D3c38c085b0A098c66Fcd733EBf625'
  says: the minter's verifier is this address
  for:
  - what
- id: minter-calls
  bytecode: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  has: 7f66a74e10
  says: the minter's code builds a call to verifyWithParams(address,uint256,bytes)
  for:
  - what
- id: minter-bubbles
  bytecode: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  has: fa15801561023e573d6000803e3d6000fd
  says: a failed staticcall to the verifier is re-raised as the minter's own revert
  for:
  - what
- id: shard-open
  call: '0xa8ac8c005067c4be2255070900610854541471f6'
  data: '0xd81d0a15000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  is: 0x
  says: the shard accepts mintBatch(player, [11], [1]) from the minter at the block
  for:
  - what
- id: signer-direct
  call: '0xa8ac8c005067c4be2255070900610854541471f6'
  data: '0xd81d0a15000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xcbd7ab6abc38985dff0e295c691ca571f74e680f'
  reverts_with: '0xc609a45a000000000000000000000000000000000000000000000000000000000000000b'
  says: the signer cannot mint shard 11 on the shard directly
  for:
  - notes
- id: mint-2
  tx: '0x597b117bd54ea330dfdc4271e5c9421190d4986ec3fd40c2d8db7765da148cc6'
  to: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  ok: true
  says: player 0xdc578989 minted through the minter at block 23,530,123
  for:
  - evidence-2
  - whose
- id: mint-1
  tx: '0x3edfc8389db1d9471390ec3ab267163bedfd47490ba09b808317cf14d5e61a87'
  to: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  ok: true
  says: player 0x3987d54a minted through the minter at block 23,428,298
  for:
  - notes
- id: pass-ok
  call: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  fn: verifyWithParams(address,uint256,bytes)(bool)
  args:
  - '0xDC578989421E1B4f591FA1005426c9687Db222F2'
  - '1'
  - '0x3aff78d1bb971530f22a52aaaeaac58bdc1ce0f1335c7e74c1f02bcef4544ca0115e45672189d70da756c57fb19ce66733ab7bfd817562dd9f1d7bc5451f37301c'
  is: 'true'
  says: the pass used in that mint still verifies against the stored signer at the block
  for:
  - evidence-2
- id: player-shard
  call: '0xa8ac8c005067c4be2255070900610854541471f6'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xDC578989421E1B4f591FA1005426c9687Db222F2'
  - '11'
  is: '1'
  says: that player holds the shard 11 it minted
  for:
  - whose
- id: mint-fresh
  call: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  data: '0xdb7fd40800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004160b438a6b33e8114ba44ff4bdc6121b38685f1fdd4e653afba7efe94d3b6b0d122f5ab1f9224ad7a67bf7d865361cea90e8ae6d03943bb05b81611160772863b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0xa4268d4331d3c38c085b0a098c66fcd733ebf625':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the verifier's signer slot set to a test key, the minter's mint(1, pass) from a new caller with that
    key's pass succeeds at the block
  for:
  - what
- id: mint-again
  call: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  data: '0xdb7fd40800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004160b438a6b33e8114ba44ff4bdc6121b38685f1fdd4e653afba7efe94d3b6b0d122f5ab1f9224ad7a67bf7d865361cea90e8ae6d03943bb05b81611160772863b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xDC578989421E1B4f591FA1005426c9687Db222F2'
  override:
    '0xa4268d4331d3c38c085b0a098c66fcd733ebf625':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xddefae28'
  says: the minter refuses a caller that already minted with AlreadyMinted()
  for:
  - notes
- id: mint-unsigned
  call: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  data: '0xdb7fd40800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004160b438a6b33e8114ba44ff4bdc6121b38685f1fdd4e653afba7efe94d3b6b0d122f5ab1f9224ad7a67bf7d865361cea90e8ae6d03943bb05b81611160772863b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x8baa579f'
  says: without the stored signer's pass the minter reverts with InvalidSignature()
  for:
  - notes
- id: signer-slot
  storage: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
  slot: '0x5'
  is: '0x000000000000000000000000cbd7ab6abc38985dff0e295c691ca571f74e680f'
  says: slot 5 holds the stored signer
  for:
  - notes
- id: player-delegated
  code: '0xdc578989421e1b4f591fa1005426c9687db222f2'
  is: delegation
  says: that player's account holds an EIP-7702 delegation
  for:
  - notes
- id: copy-code
  code: '0xdf4561b6e28d74d327a83869d1858d3540ce1c8d'
  is: contract
  bytes: 5782
  says: the earlier copy runs 5,782 bytes of code
  for:
  - notes
- id: minter-lacks-copy
  bytecode: '0x087417f7327ad749b2bc01870ce6e420c6fc9821'
  has: df4561b6e28d74d327a83869d1858d3540ce1c8d
  absent: true
  says: the minter's code does not hold the earlier copy's address
  for:
  - notes
- id: team
  source: '0xa4268d4331d3c38c085b0a098c66fcd733ebf625'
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
- who: r-a4268d43, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PuzzleMinterVerifier 0xa426 (added in review): Temple''s puzzle minter 0x0874 holds this verifier
    as a constant and mints shard 11 only when the stored signer 0xcbd7''s ECDSA pass verifies here; OZ recover
    reverts on a zero recovery. The signer has no direct mint (PQ-17); the executor 0xb072 (no code) can setSigner.
    Open, not paused: a real pass still verifies and the shard accepts a mint from the minter; shard 11 last minted
    at block 23,530,123. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks establish the live ECDSA-gated mint, propagated recovery failure, and executor's signer rotation path; no duplicate finding exists."
  claims: "685a8d8863a3ac222ae5462b1df20ea0e2b06aa910223ed968d3ff0515e137c5"
related: []
---

## What happens

Temple's puzzle minter gives a player shard 11 only with a pass this verifier checks by ECDSA against one stored signer key. If that key's account takes real code, the check reverts and so does every mint; an EIP-7702 delegation keeps working. At the block a new player with a pass can still mint.

## Evidence

- [verifyWithParams](https://etherscan.io/address/0xa4268d4331d3c38c085b0a098c66fcd733ebf625#code) compares an ECDSA recovery with the stored signer; the executor replaces it with setSigner.
- [A player's mint](https://etherscan.io/tx/0x597b117bd54ea330dfdc4271e5c9421190d4986ec3fd40c2d8db7765da148cc6) used a pass that still verifies against the stored signer at the block.

## Reviewer notes

### Mechanism

The minter 0x087417f7 (unverified; read from bytecode) holds this verifier as a constant. Its mint(uint256 puzzleId, bytes signature) reverts AlreadyMinted if the caller already minted, staticcalls verifyWithParams(caller, puzzleId, signature) on this address with all gas and re-raises any revert, reverts InvalidSignature on false, marks the caller as minted and calls the shard 0xa8ac8c00 mintBatch(caller, [11], [1]). verifyWithParams (lines 53-61) builds an EIP-712 digest and returns signer == ECDSA.recover(digest, signature). OpenZeppelin 5.0 recover calls ecrecover; a zero result becomes InvalidSignature and recover reverts with ECDSAInvalidSignature (ECDSA.sol 142-145, 163-167). Under EIP-8151 a signer with real code recovers as zero, so verifyWithParams reverts and the minter re-raises it: every mint fails. setSigner (lines 28-32, never zero) is open to the executor or an address it grants that selector (ElevatedAccess 70-76, 84-87). At the block the signer 0xcbd7ab6a and the executor 0xb072597c have no code; the executor has sent 6 transactions. A real pass from block 23,530,123 still verifies, and a mintBatch call from the minter to the shard succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify and both verifyWithParams only run ECDSA recovery (lines 35-61).
- Ruled out: a direct call by the signer key for the same act: mintBatch on the shard from the signer reverts with CannotMint(11), and the minter has no mint without a pass.
- Ruled out: breaks by itself: recovery goes through Solidity's ecrecover with all gas, and the minter forwards all gas to the verifier; no fixed gas amount.
- Ruled out: path closed: the signer is set to an account with no code and the executor is a live account; simulated at the block with the stored signer replaced by a test key, the minter mints for a new caller with that key's pass and refuses a caller that already minted with AlreadyMinted.
- Ruled out: the players' own accounts: the minter checks the caller, not a player's signature; one player that minted holds an EIP-7702 delegation.
- Ruled out: the earlier copy 0xdf4561b6e28d74d327a83869d1858d3540ce1c8d runs the same code with the same signer and executor, but the minter's code does not hold its address; it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
