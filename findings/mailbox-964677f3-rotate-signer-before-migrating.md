---
id: mailbox-964677f3-rotate-signer-before-migrating
format: 2
title: "Lombard transfers stay undelivered if four notary validators take real code"
status: confirmed
severity: HIGH
justification: "If four of 12 validators take real code, LBTC on its way here is stuck unless the live owner upgrades the consortium."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x964677f337d6528d659b1892d0045b8b27183fc0'
  name: Mailbox
  project: lombard-finance
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x964677f337d6528d659b1892d0045b8b27183fc0#code
  proxy_of: '0x052359563d104867a42c48cb7e688b1af22f0080'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x4dbd4b9af0adc43df500c56971a0eeee6059d52b'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: "Rotate the notary set, signed by nine validators, or upgrade the consortium, before four validators' accounts take real code."
evidence_level: source
checks:
- id: deliver
  source: '0x052359563d104867a42c48cb7e688b1af22f0080'
  file: contracts/gmp/Mailbox.sol
  lines:
  - 441
  - 447
  has: whenNotPaused
  says: deliverAndHandle has no role or sender check beyond the pause
  for:
  - what
  - evidence-1
  - justification
- id: proof
  source: '0x052359563d104867a42c48cb7e688b1af22f0080'
  file: contracts/gmp/Mailbox.sol
  line: 497
  has: $.consortium.checkProof(payloadHash, proof);
  says: a message is delivered only when the consortium accepts its proof
  for:
  - what
  - evidence-1
- id: init-only
  source: '0x052359563d104867a42c48cb7e688b1af22f0080'
  file: contracts/gmp/Mailbox.sol
  lines:
  - 100
  - 110
  has: $.consortium = consortium_;
  says: the consortium is written only in the initializer
  for:
  - what
  - evidence-2
  - action
- id: consortium
  call: '0x964677f337d6528d659b1892d0045b8b27183fc0'
  fn: consortium()(address)
  is: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  says: the mailbox's consortium is Lombard's notary consortium
  for:
  - what
  - evidence-1
- id: cons-impl
  storage: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ed43b662a6a69d3b2cdd651763435507e920ebe5'
  says: the consortium proxy runs the verified Consortium code
  for:
  - evidence-1
- id: skip
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 227
  - 229
  has: if (signer != validators[i]) {
  says: a signature whose recovered address is not the stored validator is skipped
  for:
  - what
  - evidence-1
- id: threshold
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 239
  - 240
  has: revert NotEnoughSignatures();
  says: the proof reverts when the signed weight is below the set's threshold
  for:
  - what
  - evidence-1
- id: rotate
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 91
  - 118
  has: checkProof(payloadHash, proof);
  says: setNextValidatorSet installs the next epoch's set only with a proof signed by the current set
  for:
  - what
  - evidence-2
  - justification
  - action
- id: initonce
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 66
  - 68
  has: revert ValSetAlreadySet();
  says: the owner's setInitialValidatorSet reverts once an epoch is set
  for:
  - evidence-2
  - justification
- id: epoch
  call: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  fn: curEpoch()(uint256)
  is: '23'
  says: the consortium is at epoch 23
  for:
  - what
  - action
- id: valset
  call: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  fn: getValidatorSet(uint256)((address[],uint256[],uint256))
  args:
  - '23'
  is:
  - - '0xf44925c34508ecd28605a41970f992907e12bce6'
    - '0x68f830fb84b7d10f130561d7decf22d00d0edb1a'
    - '0x299ecf4b514e78313aa362794559e8ab1ae24f9d'
    - '0x725c9e107bc3696dd65e43fd8247ebc590dd8dea'
    - '0xe6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3'
    - '0x8770bedc9faeff7f08681f66108d2ed5f1f19fe0'
    - '0xf75896276f13fd92e3f824bf49d3cf90034e777b'
    - '0x3163dae4376e93d9caf227e4e2a56494ab16e8cd'
    - '0x484f56e434c91a5fae0273ba697564bb038a2478'
    - '0x35cb24c2d047763876d1e9c985041e5fb606b1f9'
    - '0x3b0f3c1f61171428cba9210b31b4f169ebce649f'
    - '0xfd2de0eb5801d343335ad89cd777b3ae1a1b96f5'
  - - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
    - '1'
  - '9'
  says: epoch 23 has 12 validators of weight 1 and a threshold of 9
  for:
  - what
  - evidence-1
  - action
- id: cons-admin
  storage: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001629ae77cc70daac95ec479caaea23ece77c67c5'
  says: the consortium proxy has a proxy admin that can upgrade it
  for:
  - what
  - justification
  - action
- id: cons-admin-owner
  call: '0x1629ae77cc70daac95ec479caaea23ece77c67c5'
  fn: owner()(address)
  is: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
  says: the consortium's proxy admin belongs to the timelock 0x055e84e7
  for:
  - what
  - justification
  - action
- id: timelock-delay
  call: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: the timelock waits one day before an upgrade runs
  for:
  - what
- id: timelock-roles
  logs: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 19973818
  to: 19973818
  count: 6
  says: "every role of the timelock was granted in its first block, to itself, to the Safe 0x251a604e and to the account 0x3f6bf1c3"
  for: [notes]
- id: timelock-proposer
  call: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x251a604e8e8f6906d60f8dedc5aaeb8cd38f4892"]
  is: true
  says: "the Safe 0x251a604e may propose an upgrade"
  for: [what, justification, action, notes]
- id: timelock-executor
  call: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x251a604e8e8f6906d60f8dedc5aaeb8cd38f4892"]
  is: true
  says: "and is the one account that may run it"
  for: [what, justification, action, notes]
- id: timelock-proposer-2
  call: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x3f6bf1c36ccbb59eaf8415301a0cec73c344a079"]
  is: true
  says: "the plain account 0x3f6bf1c3 may propose too"
  for: [what, justification, action, notes]
- id: timelock-safe
  call: "0x251a604e8e8f6906d60f8dedc5aaeb8cd38f4892"
  fn: getThreshold()(uint256)
  is: 3
  says: "that Safe acts on three of its five owners' signatures"
  for: [justification, notes]
- id: project
  source: '0x052359563d104867a42c48cb7e688b1af22f0080'
  file: contracts/gmp/Mailbox.sol
  line: 21
  has: '@author Lombard.Finance'
  says: the mailbox's verified source names Lombard
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: actor-live
  call: "0x251a604e8e8f6906d60f8dedc5aaeb8cd38f4892"
  fn: "nonce()(uint256)"
  is: 205
  says: "that Safe has carried out 205 transactions, so it is live"
  for: [justification, action, notes]
- id: timelock-safe-owners
  call: "0x251a604e8e8f6906d60f8dedc5aaeb8cd38f4892"
  fn: "getOwners()(address[])"
  is: ["0xd7b78bf124eb327f23f75f5c49de0c3fa5d2265a", "0x116744098070508c080b120a555b5453422b66ef", "0x70b9b04b19d9015efbe1db37bbe30dd304737950", "0xd775959eb15f6dff24a267f988f6c2e2f769deda", "0xdd48b7cfd0c2256e008b7c690fbe47ca77cd6071"]
  at: 26726400
  says: "the five owners of that Safe"
  for: [what, justification, action, notes]
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valset is 12 validators and threshold 9, so four with real code leave 8. rotate needs the current set, and the timelocked upgrade is the HIGH fix."
  claims: "8923fb89e8ef06b70b4dc24883273b8290573478e009ba5bf43655e973c4ce53"
related:
- consortium-dad58dfa-rotate-signer-before-migrating
---

## What happens

Lombard's mailbox delivers a message, such as an LBTC mint, only with signatures of 9 of 12 notary validators. If four validators' accounts take real code, no message arrives, and the set can't change, because that needs the same signatures. Only a timelocked upgrade frees the transfers.

## Evidence

- [deliverAndHandle](https://etherscan.io/address/0x052359563d104867a42c48cb7e688b1af22f0080#code) takes a message with no role check once the [consortium](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) accepts 9 of 12 validators' ECDSA signatures.
- The mailbox sets its consortium only at [initialization](https://etherscan.io/address/0x052359563d104867a42c48cb7e688b1af22f0080#code); a new validator set needs the current set's proof.

## Reviewer notes

### Mechanism

deliverAndHandle (Mailbox.sol 441-463) carries no role check, only the pause; _deliver checks the message path and _verifyPayload has the consortium check the proof (497), then _handle calls the recipient, such as the asset router that mints LBTC. The consortium (Consortium.sol 165-242) recovers one ECDSA signature per validator of the current epoch, skips those that do not recover to the validator (227-229) and reverts below the threshold (239-240): 9 of 12 at epoch 23. setNextValidatorSet needs a proof from the current set (91-118), and the owner's setInitialValidatorSet reverts once an epoch exists (66-68). The mailbox writes its consortium only in its initializer (100-110). Relayers submit, so a validator's code never runs to vouch. Four validators with code leave 8, below 9: no message is delivered and the set cannot change; only upgrades of the mailbox or the consortium remain. An update exists, the timelocked upgrade, and only it prevents the lock: HIGH. A live Safe, 3 of 5, proposes it and carries it out (`timelock-proposer`, `timelock-executor`, `actor-live`).

### Checks

- eth_getCode at block 26,660,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x052359563d104867a42c48cb7e688b1af22f0080
- EIP-1967 admin slot at block 26,660,000: 0x4dbd4b9af0adc43df500c56971a0eeee6059d52b
- Sourcify/Blockscout/Routescan for 0x964677f337d6528d659b1892d0045b8b27183fc0: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x052359563d104867a42c48cb7e688b1af22f0080: verified, name Mailbox
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The consortium's own rotate notice is filed separately and is not re-read here.
- Who runs the timelock: read from its RoleGranted and RoleRevoked logs up to block 26,730,000. All grants are in its first block; the only change since took the canceller role from 0x3f6bf1c3. The Safe 0x251a604e (3 of 5) proposes and is the only executor; the plain account 0x3f6bf1c3 can only propose. None of these keys belongs to a validator of epoch 23, so the validators' migration doesn't block the upgrade.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review corrected the face: a timelocked upgrade of the consortium can also replace the validator set; justification, what happens and action now say so.
- 2026-12-28: INFORMATIONAL to HIGH: transfers on their way need the validators' signatures, and only an upgrade frees them (the census's rule on #6055, #6070).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
- 2026-12-28: the timelock's proposers and executor read from its logs (#5805).
- 2026-12-28: the Safe's five owners read too.
- 2026-12-29: a line on messages not read is dropped; the rating doesn't rest on them (#6034).
