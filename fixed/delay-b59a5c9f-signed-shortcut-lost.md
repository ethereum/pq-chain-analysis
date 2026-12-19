---
id: delay-b59a5c9f-signed-shortcut-lost
format: 2
title: Delay module signers lose only plain-signature queuing when accounts take code
status: confirmed
severity: INFORMATIONAL
justification: A signer whose account takes real code loses only its plain-signature queuing; direct queuing and
  ERC-1271 keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  name: Delay
  code: verified
  code_url: https://etherscan.io/address/0x01f8cabb808d7de0df4202d4b60c8310d2f1339b#code
  proxy_of: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  copies: 137
  family: 7008ed6afadfddd0cc421a426357408f
  upgradeable: 'no'
  admin: '0xc41598f47c6dfe549c664c44d203f3efef64988e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Queue through the modifier directly, or give the module's signer code an ERC-1271 answer, once that account
  takes real code.
evidence_level: source
checks:
- id: modcheck
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: '@gnosis-guild/zodiac-core/contracts/core/Modifier.sol'
  lines:
  - 78
  - 94
  has: if (modules[signer] == address(0)) { revert NotAuthorized(msg.sender);
  says: a queued call from a non-module must carry a signature that recovers to an enabled module, or it reverts
  for:
  - evidence-1
  - justification
  - what
- id: queueentry
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: contracts/Delay.sol
  lines:
  - 128
  - 133
  has: ) public override moduleOnly returns (bool success) {
  says: the queue's entry function carries the module check
  for:
  - what
- id: execnext
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: contracts/Delay.sol
  lines:
  - 176
  - 201
  has: block.timestamp - txCreationTimestamp >= txCooldown
  says: a queued transaction runs only once its cooldown has passed
  for:
  - what
- id: exec
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: '@gnosis-guild/zodiac-core/contracts/core/Module.sol'
  lines:
  - 43
  - 51
  has: IAvatar(target).execTransactionFromModule(to, value, data, operation);
  says: the executed queued transaction goes to the delay's target, its avatar
  for:
  - what
- id: recover
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: '@gnosis-guild/zodiac-core/contracts/signature/SignatureChecker.sol'
  lines:
  - 62
  - 64
  has: return (hash, ecrecover(hash, v, r, s));
  says: the plain-signature branch recovers the signer with ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: '@gnosis-guild/zodiac-core/contracts/signature/SignatureChecker.sol'
  lines:
  - 50
  - 61
  has: _isValidContractSignature(signer, hash, data[start:end])
  says: a contract signature (v 0) is validated by asking the signer through ERC-1271
  for:
  - evidence-2
- id: magic
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: '@gnosis-guild/zodiac-core/contracts/signature/SignatureChecker.sol'
  lines:
  - 127
  - 153
  has: bytes4 private constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the contract-signature branch accepts only the final ERC-1271 magic value
  for:
  - evidence-2
- id: setmodules
  source: '0x01f8cabb808d7de0df4202d4b60c8310d2f1339b'
  file: '@gnosis-guild/zodiac-core/contracts/core/Modifier.sol'
  lines:
  - 116
  - 135
  has: function enableModule(address module) public override onlyOwner {
  says: the owner replaces the stored module set with disableModule and enableModule calls
  for:
  - action
  - justification
  - what
- id: modules
  call: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0xc41598f47c6dfe549c664c44d203f3efef64988e'
  - '0x0000000000000000000000000000000000000001'
  says: the only enabled module at the block was the Safe that owns this delay
  for:
  - evidence-3
  - what
- id: safecontract
  code: '0xc41598f47c6dfe549c664c44d203f3efef64988e'
  is: contract
  says: that module is a contract, not a signing key
  for:
  - evidence-3
  - what
- id: safemaster
  storage: '0xc41598f47c6dfe549c664c44d203f3efef64988e'
  slot: '0x0'
  is: '0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a'
  says: its proxy slot names the Safe 1.4.1 singleton, so the module is a Safe proxy
  for:
  - evidence-3
- id: owner
  call: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  fn: owner()(address)
  is: '0xc41598f47c6dfe549c664c44d203f3efef64988e'
  says: the delay's owner, which can replace the module set, is that Safe
  for:
  - action
  - evidence-3
  - what
- id: avatar
  call: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  fn: avatar()(address)
  is: '0xc41598f47c6dfe549c664c44d203f3efef64988e'
  says: the delay queues and executes transactions for that Safe
  for:
  - what
- id: safemod
  call: '0xc41598f47c6dfe549c664c44d203f3efef64988e'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  is: true
  says: the delay is enabled on that Safe, whose transactions its queue gates
  for:
  - notes
- id: cooldown
  call: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  fn: txCooldown()(uint256)
  is: 7776000
  says: the queue's cooldown is 7,776,000 seconds, ninety days
  for:
  - what
- id: qnonce
  call: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  fn: queueNonce()(uint256)
  is: 2
  says: two transactions had been queued at the block
  for:
  - evidence-3
- id: tnonce
  call: '0xb59a5c9f708d824fd30dfe2a65c8c2b566d6f6f7'
  fn: txNonce()(uint256)
  is: 1
  says: one of them had been executed, leaving one waiting
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b59a5c9f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is the wrong pattern; it should be PQ-19 - the holder can still do the same act
    by a direct call (the modules[msg.sender] branch of moduleOnly, Modifier.sol 78-96, the path the Safe itself
    uses here), and a code-bearing signer is still asked through ERC-1271 (SignatureChecker.sol 113-135), so only
    the plain-ECDSA encoding stops; patterns.md''s order settles this as PQ-19, as the settled sibling card delay-2e2b3bbe-signed-shortcut-lost
    already does for this same code; title: signer  (the card was edited after this answer)'
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Zodiac Delay (a 45-byte clone of 0x01f8cabb..., verified source): the row moves from rotate-signer-before-migrating
    (PQ-17) to signed-shortcut-lost (PQ-19) on the first refuter''s choosing-rule objection - the queue takes a
    call only from an enabled module or a signature recovering to one, and the direct modules[msg.sender] branch
    (Modifier.sol 78-96, the very path this address''s own 1-of-1 Safe uses) performs the same act without any signature,
    while a code-bearing signer is still asked through the final ERC-1271 interface (0x1626ba7e, which EIP-8151
    does not touch); only the plain-ECDSA encoding stops, exactly the settled sibling shape delay-2e2b3bbe-signed-shortcut-lost.
    At the block the only enabled module is the Safe that is also this clone''s owner, avatar and target, so no
    signing key exists on the path today and the card states that dormancy. INFORMATIONAL (the row was LOW): the
    migration-notice shape - nothing needs replacing for a signer to keep acting. The same check asks contract signers
    through ERC-1271 and an EIP-7702 delegation still recovers; 137 addresses run this code, the card covers this
    address''s own state only, and the other copies (which can carry other module sets) are on the task''s copy-hunt
    list. Refuter agreed after the rework (13 node/source checks re-verified; its pattern, title, justification
    and action objections all answered by the move); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: moduleOnly (Modifier.sol:78-94) and the ecrecover/ERC-1271 branches (SignatureChecker.sol:50-64,153) match the cited lines; node reads show the Safe is the only module, owner and avatar, so PQ-19 fits."
  claims: "19ed4a705cbffb1877a8f66cf83fbd64390b3d277e063807d9156b3ba2900f0f"
related: []
---

## What happens

This delay module queues its Safe's transactions behind a 90-day cooldown, taking a call only from an enabled module or a signature recovering to one. Its only enabled module is the Safe itself, so no signing key exists here today; one the Safe adds stops counting once its account takes real code.

## Evidence

- [moduleOnly](https://etherscan.io/address/0x01f8cabb808d7de0df4202d4b60c8310d2f1339b#code) lets a queued call through only from an enabled module or with a signature that recovers to one.
- [The same check](https://etherscan.io/address/0x01f8cabb808d7de0df4202d4b60c8310d2f1339b#code) asks a contract signer through the final ERC-1271 interface; an EIP-7702 delegation still counts.
- At the block the only enabled module was [the Safe](https://etherscan.io/address/0xC41598F47c6dfe549C664C44D203F3Efef64988E) that owns this delay, and one transaction was waiting in its queue.

## Reviewer notes

### Mechanism

execTransactionFromModule and execTransactionFromModuleReturnData are the queue's entry points and carry moduleOnly. A caller that is not in the stored modules linked list must append a 32-byte salt and a signature to the calldata; moduleTxSignedBy splits the trailing bytes, hashes the call under an EIP-712 domain (chainId, the delay itself) and, for v != 0, recovers the signer with ecrecover; for v == 0 it treats r as the signer contract and asks it isValidSignature(bytes32,bytes) for the final magic value 0x1626ba7e. The recovered or named signer must be an enabled module and the hash must be fresh (consumed map); the call then queues the transaction. executeNextTx runs the queued transaction on the target (the avatar, the same Safe) once the 7,776,000-second cooldown has passed; expiration is 0, so it never expires. enableModule and disableModule, owner-only, replace the module set; the owner is the Safe itself, which is also the avatar and target. At the block the set's only member was that Safe, so the recover branch had no signer key it could match: a contract address has no private key, and under EIP-8151 ecrecover returns nothing for an account with real code. The queue is fed by the Safe's own calls, which pass on msg.sender and need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 137 addresses run this code.
- Ruled out: A signer with code is asked another way: the same check's contract-signature branch asks the signer through the final ERC-1271 interface and accepts only the magic value 0x1626ba7e, which the change does not touch.
- Ruled out: The scanner's one unnamed call target in this code is the queue's execution call to the delay's target Safe, not a signature check.
- Ruled out: No recoveries are recorded for this address: the dossier's traced latest transactions recovered no signer through it, and the study's tables list no recoveries or replays for its family.
- Ruled out: 137 addresses run this code; this card covers this address alone, whose module set, owner, avatar, target and queue were read at the block. Other copies can carry other module sets and get their own rows.
- Ruled out: The Safe's own owner keys and their migration belong to the Safe's own card; the delay's queue keeps working through the Safe's direct calls, which need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
