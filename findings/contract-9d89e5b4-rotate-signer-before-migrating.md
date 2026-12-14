---
id: contract-9d89e5b4-rotate-signer-before-migrating
format: 2
title: Risk-premium oracle's only signer must rotate its key before taking real code
status: candidate
severity: INFORMATIONAL
justification: One signer key signs the premiums; if its account takes real code the oracle stops updating until
  that key is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  code: bytecode
  code_url: https://etherscan.io/address/0x9d89e5b4ec94640eac8c00c84b545983479a63be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 309
impact: liveness
action: 'Replace the signer key before that account takes real code: queue the new key, wait out the three-day timelock,
  then activate it.'
evidence_level: bytecode
checks:
- id: desc
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: description()(string)
  is: Morpho Blue USDC/cbBTC Borrow Risk Premium
  says: the contract describes itself as a Morpho Blue USDC/cbBTC borrow risk premium oracle
  for:
  - what
- id: tenors
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: tenorBucketCount()(uint256)
  is: 5
  says: it publishes premiums for five tenor buckets
  for:
  - what
- id: signers
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: getSigners()(address[])
  is:
  - '0x75e6754903125d606a544ee30b010b60f5a0da35'
  says: the signer set holds exactly one address
  for:
  - evidence-2
  - justification
  - what
- id: required
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: requiredSignatures()(uint256)
  is: 1
  says: one signature is required to post
  for:
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x75e6754903125d606a544ee30b010b60f5a0da35'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - what
- id: ecrecover
  bytecode: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  has: '0x60015afa'
  says: the code calls the ecrecover precompile (push 0x01, gas, staticcall)
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check exists beside the recovery
  for:
  - notes
- id: post-any
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0x00cb36f900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000006aeba412000000000000000000000000000000000000000000000000000000006aeba6e2000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000278d0000000000000000000000000000000000000000000000000000000000004f1a00000000000000000000000000000000000000000000000000000000000076a7000000000000000000000000000000000000000000000000000000000000ed4e000000000000000000000000000000000000000000000000000000000001e1338000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000022794a1b6262a800000000000000000000000000000000000000000000000000289efbe882fbea00000000000000000000000000000000000000000000000000352b04324fb8be0000000000000000000000000000000000000000000000000036b749cff1896c0000000000000000000000000000000000000000000000000038be04a387fa2c00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000015a89cbe1a756b000000000000000000000000000000000000000000000000001768b6b94398e0000000000000000000000000000000000000000000000000002236dce17dee4e00000000000000000000000000000000000000000000000000217281f7e7b25000000000000000000000000000000000000000000000000000210efbfe2cff820000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000415a92d947291d6111e345b1b13703a841fd89f63f5c490c6a1ed2ddc31af762360dda75a50e63b7c492e661881fe66c21d902e4b14b259ddd76fb203eae7313611b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 26344163
  is: 0x
  says: 'a real post replays successfully from an unrelated sender: the signature, not the caller, authorises it'
  for:
  - evidence-1
  - what
- id: post-cleared
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0x00cb36f900000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000006aeba412000000000000000000000000000000000000000000000000000000006aeba6e2000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000278d0000000000000000000000000000000000000000000000000000000000004f1a00000000000000000000000000000000000000000000000000000000000076a7000000000000000000000000000000000000000000000000000000000000ed4e000000000000000000000000000000000000000000000000000000000001e1338000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000022794a1b6262a800000000000000000000000000000000000000000000000000289efbe882fbea00000000000000000000000000000000000000000000000000352b04324fb8be0000000000000000000000000000000000000000000000000036b749cff1896c0000000000000000000000000000000000000000000000000038be04a387fa2c00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000015a89cbe1a756b000000000000000000000000000000000000000000000000001768b6b94398e0000000000000000000000000000000000000000000000000002236dce17dee4e00000000000000000000000000000000000000000000000000217281f7e7b25000000000000000000000000000000000000000000000000000210efbfe2cff820000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000415a92d947291d6111e345b1b13703a841fd89f63f5c490c6a1ed2ddc31af762360dda75a50e63b7c492e661881fe66c21d902e4b14b259ddd76fb203eae7313611b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 26344163
  override:
    '0x9d89e5b4ec94640eac8c00c84b545983479a63be':
      stateDiff:
        '0x8e875bec2890142d3f80fab1274942c0c33239a018fc4f200fd2adcf681fb506': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe74c68bb'
  says: clearing the recovered signer's record makes the same post revert with the signer's address
  for:
  - evidence-1
  - what
- id: signer-flag
  storage: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  slot: '0x8e875bec2890142d3f80fab1274942c0c33239a018fc4f200fd2adcf681fb506'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer's record is set in the isSigner mapping
  for:
  - evidence-2
- id: owner-queue
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0xa19c023800000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
  is: 0x
  says: the owner can queue adding a signer at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: not-owner
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0xa19c023800000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: a sender that is not the owner is refused as not the owner
  for:
  - notes
- id: activate-none
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0x3bc2c3ec'
  from: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
  reverts_with: '0x7d80cb82'
  says: with nothing queued, activating a signer change reverts with 0x7d80cb82
  for:
  - notes
- id: activate-pending
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0x3bc2c3ec'
  from: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
  override:
    '0x9d89e5b4ec94640eac8c00c84b545983479a63be':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000100000000000000000000000000000000000000aa'
        '0x0000000000000000000000000000000000000000000000000000000000000014': '0x000000000000000000000000000000000000000000000000000000006afd0f87'
  is: 0x
  says: a queued signer change whose activation time has arrived is applied by the owner
  for:
  - action
  - evidence-3
  - what
- id: activate-early
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  data: '0x3bc2c3ec'
  from: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
  override:
    '0x9d89e5b4ec94640eac8c00c84b545983479a63be':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000100000000000000000000000000000000000000aa'
        '0x0000000000000000000000000000000000000000000000000000000000000014': '0x000000000000000000000000000000000000000000000000000000006afd136f'
  reverts_with: '0x810c4f2a'
  says: before the queued activation time the same activation reverts
  for:
  - notes
- id: timelock
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: SIGNER_TIMELOCK()(uint256)
  is: 259200
  says: a signer change waits 259,200 seconds (three days)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pending-none
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: pendingSignerChange()(address,bool,uint256)
  is:
  - '0x0000000000000000000000000000000000000000'
  - false
  - 0
  says: no signer change is queued at the block
  for:
  - notes
- id: safe-threshold
  call: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-3
  - what
- id: safe-owners
  call: '0x3ad86338cd0c36b3064f6250eaf21d91fcbdc45c'
  fn: getOwners()(address[])
  is:
  - '0x8c39196cbe5a2ad365c9264e4af8bd3459e569d9'
  - '0x616074f143306b4cefe272e546f73044e85c6d6d'
  says: the Safe has two owners, neither of them the signer
  for:
  - evidence-3
  - what
- id: paused
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: isPaused()(bool)
  is: false
  says: the oracle is not paused at the block
  for:
  - notes
- id: last-post
  call: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  fn: lastPostTimestamp()(uint256)
  is: 1794964631
  says: the last premium post was on 2026-11-18, the day of the block
  for:
  - notes
- id: tx-real
  tx: '0xa94d6045bb0b4e6a5e855d3fe26f4d06c9b971fd3a9a4648b7d668e70ca48365'
  to: '0x9d89e5b4ec94640eac8c00c84b545983479a63be'
  ok: true
  says: the real post is a transaction to this contract that succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d89e5b4, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The oracle''s code is unverified, so the card rests on bytecode and node calls, and the author tested
    the gates with state overrides: the stored signer is an EOA whose signature the post requires (empty and non-signer
    signatures revert), and the owner Safe can queue and activate a replacement only after the 259,200-second timelock.
    The refuter agreed after trying to break it and noted three things the card already handles: the Morpho market
    is only what description() says, since no contract in the dossier calls this oracle; the signer''s loss is the
    study''s simulated case because a hot EOA can only take an EIP-7702 delegation, which EIP-8151 still recovers;
    and the action''s rotation is an addition, since removing the sole signer is blocked while requiredSignatures()
    is 1. PQ-17, INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real premium post replays from another sender and reverts 0xe74c68bb with the signer's address once its isSigner record is cleared, and the owner-only timelocked queue/activate path is read on the node."
  claims: "365808b6617d90d4ae2638136ab78e115dde20f6b415fd1db18d9e2ea928e576"
related: []
---

## What happens

Risk-premium oracle for a Morpho Blue USDC/cbBTC market. A post needs a signature from a registered signer, and only one address is registered. The owner replaces a signer through a three-day timelock. That signer must be replaced before its account takes real code, or no premium is posted.

## Evidence

- [A real post](https://etherscan.io/tx/0xa94d6045bb0b4e6a5e855d3fe26f4d06c9b971fd3a9a4648b7d668e70ca48365) replayed from another sender succeeds; clearing the signer's record makes it revert.
- getSigners() returns 0x75e67549…da35 and requiredSignatures() is 1; recovery is a staticcall to ecrecover ([code](https://etherscan.io/address/0x9d89e5b4ec94640eac8c00c84b545983479a63be#code)).
- The owner, a 2-of-2 Safe, queues a signer change and activates it only after SIGNER_TIMELOCK of 259,200 seconds ([code](https://etherscan.io/address/0x9d89e5b4ec94640eac8c00c84b545983479a63be#code)).

## Reviewer notes

### Mechanism

postRiskPremiums(uint256[] tenors,int256[] upRates,int256[] loRates,uint256 observedAt,uint256 deadline,bytes[] signatures) recovers each signature with the contract's only staticcall, to the ecrecover precompile 0x01 at offset 0x3aef, and requires every recovered address to be set in the isSigner mapping at slot 15; otherwise it reverts 0xe74c68bb with that address. requiredSignatures() is 1 and the set holds one signer. queueAddSigner and queueRemoveSigner are owner-only (0x118cdaa7 otherwise) and write a pending change into slots 0x13 (address, add flag at bit 160) and 0x14 (block.timestamp + 259,200). activateSignerChange is owner-only, reverts 0x7d80cb82 with nothing pending and 0x810c4f2a before the stored time, then adds (0x3692) or removes (0x35b7) the signer and clears both slots. Removal needs the remaining count to exceed requiredSignatures, so the rotation is an addition.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not signature-rechecked: the post carries the data and its signatures in one call, and the signature is checked as it is used.
- Ruled out: not a lost signed shortcut: the recovered address is compared with the stored signer set, not with the caller or a named user; the same post succeeds from an unrelated sender.
- Ruled out: no ERC-1271 path: the dispatcher has no isValidSignature selector, and the signature check is a staticcall to the ecrecover precompile.
- Ruled out: not a fixed gas amount and not a sender's gas limit: the recovery forwards all gas (GAS then STATICCALL), and the study's replay of a real post at block 26,405,091 succeeds today and under the change (183,457 to 183,657 gas).
- Ruled out: not an idle or retired copy: 309 transactions called it in the 90 days to the block, the last at block 26,438,964, and the last post is dated 2026-11-18.
- Ruled out: nothing is queued at the block: pendingSignerChange() is zero and slots 0x13 and 0x14 are zero.
- Ruled out: the signer is not one of the owner Safe's two owners, so the rotation is the team's action, not the signer's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
