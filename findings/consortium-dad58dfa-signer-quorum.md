---
id: consortium-dad58dfa-signer-quorum
format: 2
title: "Consortium proofs rest on nine of 12 validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys pass any proof; the proxy admin's owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  name: "Consortium"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4#code
  proxy_of: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
value:
  usd: 169753324
  whose: users
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [207, 208]
  has: ".tryRecover(_payloadHash, 27, r, s);"
  says: "each validator's signature is recovered with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "skip"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [227, 229]
  has: "if (signer != validators[i]) {"
  says: "a signature whose recovered address is not the stored validator is skipped"
  for: [evidence-1, what, justification, action, notes]
- id: "threshold"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [239, 240]
  has: "revert NotEnoughSignatures();"
  says: "the proof reverts when the signed weight is below the set's threshold"
  for: [evidence-1, what, justification, action, notes]
- id: "rotate"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [91, 118]
  has: "checkProof(payloadHash, proof);"
  says: "setNextValidatorSet installs the next epoch's set only with a proof signed by the current set"
  for: [evidence-2, what, notes]
- id: "initonce"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [66, 68]
  has: "revert ValSetAlreadySet();"
  says: "the owner's setInitialValidatorSet reverts once an epoch is set"
  for: [what, notes]
- id: "ownercode"
  code: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  is: "contract"
  says: "the ProxyAdmin's owner is a contract, not a zero or dead address"
  for: [what, notes]
- id: "open-submit"
  source: "0xed43b662a6a69d3b2cdd651763435507e920ebe5"
  file: "contracts/consortium/Consortium.sol"
  lines: [84, 87]
  has: ") public view override {"
  says: "checkProof has no sender restriction: any account may submit a proof"
  for: [what, notes]
- id: "recent"
  tx: "0x3b05fae8e5f538b0cd43ed20316dcc279c4f9cbcbd4258392b68d276f19c887b"
  ok: true
  says: "a call that had this contract check a proof succeeded in block 26,702,426"
  for: [notes]
- id: "proxy-admin"
  storage: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000001629ae77cc70daac95ec479caaea23ece77c67c5"
  says: "the proxy's admin contract is 0x1629…67c5"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
  fn: "owner()(address)"
  is: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  says: "the admin contract's owner is 0x055e…7e59"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
  data: "0x9623609d000000000000000000000000dad58dfa5c1a7a34419afdbe1f0d610efeea95e4000000000000000000000000ed43b662a6a69d3b2cdd651763435507e920ebe500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x055e84e7fe8955e2781010b866f10ef6e1e77e59"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x055e…7e59 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x1629ae77cc70daac95ec479caaea23ece77c67c5"
  data: "0x9623609d000000000000000000000000dad58dfa5c1a7a34419afdbe1f0d610efeea95e4000000000000000000000000ed43b662a6a69d3b2cdd651763435507e920ebe500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "epoch"
  call: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  fn: "curEpoch()(uint256)"
  is: 23
  says: "the current epoch is 23"
  for: [what, justification, action, notes]
- id: "set23"
  call: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  fn: "getValidatorSet(uint256)((address[],uint256[],uint256))"
  args: [23]
  is: [["0xf44925c34508ecd28605a41970f992907e12bce6", "0x68f830fb84b7d10f130561d7decf22d00d0edb1a", "0x299ecf4b514e78313aa362794559e8ab1ae24f9d", "0x725c9e107bc3696dd65e43fd8247ebc590dd8dea", "0xe6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3", "0x8770bedc9faeff7f08681f66108d2ed5f1f19fe0", "0xf75896276f13fd92e3f824bf49d3cf90034e777b", "0x3163dae4376e93d9caf227e4e2a56494ab16e8cd", "0x484f56e434c91a5fae0273ba697564bb038a2478", "0x35cb24c2d047763876d1e9c985041e5fb606b1f9", "0x3b0f3c1f61171428cba9210b31b4f169ebce649f", "0xfd2de0eb5801d343335ad89cd777b3ae1a1b96f5"], [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1], 9]
  says: "epoch 23 has 12 validators of weight 1 and threshold 9"
  for: [evidence-1, what, justification, action, notes]
- id: "mailbox-consortium"
  call: "0x964677f337d6528d659b1892d0045b8b27183fc0"
  fn: "consortium()(address)"
  is: "0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4"
  says: "Lombard's mailbox asks this consortium to check its proofs"
  for: [what, whose, notes]
- id: "mailbox-paused"
  call: "0x964677f337d6528d659b1892d0045b8b27183fc0"
  fn: "paused()(bool)"
  is: false
  says: "the mailbox is not paused at the block"
  for: [what, notes]
- id: "mailbox-proof"
  source: "0x052359563d104867a42c48cb7e688b1af22f0080"
  file: "contracts/gmp/Mailbox.sol"
  lines: [496, 498]
  has: "$.consortium.checkProof(payloadHash, proof);"
  says: "the mailbox verifies a payload with this consortium's checkProof"
  for: [what, notes]
- id: "mailbox-handle"
  source: "0x052359563d104867a42c48cb7e688b1af22f0080"
  file: "contracts/gmp/Mailbox.sol"
  line: 537
  has: "IHandler(payload.msgRecipient).handlePayload(payload)"
  says: "after the proof the mailbox calls the recipient, such as the asset router that mints LBTC"
  for: [what, whose, notes]
- id: "lbtc"
  call: "0x8236a87084f8b84306f72007f36f2618a5634494"
  fn: "symbol()(string)"
  is: "LBTC"
  says: "the token is LBTC"
  for: [whose, notes]
- id: "lbtc-decimals"
  call: "0x8236a87084f8b84306f72007f36f2618a5634494"
  fn: "decimals()(uint8)"
  is: 8
  says: "LBTC has 8 decimals"
  for: [whose, notes]
- id: "lbtc-supply"
  call: "0x8236a87084f8b84306f72007f36f2618a5634494"
  fn: "totalSupply()(uint256)"
  is: "351953687549"
  says: "LBTC's whole supply is 3,519.54 LBTC"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold at epoch 23: 12 validators, threshold 9; LBTC supply and the mailbox link read."
  claims: "53610964973d5135036f2b81487004dd013b0f9c27c44c7476868ea9a4ef2f18"
related:
- consortium-dad58dfa-rotate-signer-before-migrating
---

## What happens

Contracts ask this one whether nine of 12 validators signed a proof with ECDSA before they mint or pay. A quantum attacker who derives nine of those keys can pass any proof, and install a validator set of its own.

## Evidence

- [checkProof](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) recovers each validator's signature with ECDSA, skips a mismatch and requires the set's weight threshold of 9 at epoch 23.
- [setNextValidatorSet](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) installs the next set only with a proof signed by the current one.

## Reviewer notes

### Mechanism

_checkProof (165-242) reads the epoch's set, recovers each 64-byte signature with ECDSA.tryRecover, skips one that isn't its validator's, adds the weights and needs weightThreshold. At the block epoch is 23: 12 validators of weight 1 each and threshold 9. Anyone submits a proof. setNextValidatorSet (91-118) installs the next set on the same check. The proxy admin's owner can change the code. The signed path is live: the set is set, the threshold is 9 and the mailbox 0x9646 that asks this consortium is not paused. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xed43b662a6a69d3b2cdd651763435507e920ebe5
- EIP-1967 admin slot at block 26,700,000: 0x1629ae77cc70daac95ec479caaea23ece77c67c5
- Sourcify for 0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4: verified, name TransparentUpgradeableProxy
- Sourcify for 0xed43b662a6a69d3b2cdd651763435507e920ebe5: verified, name Consortium
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the mailbox 0x964677f337d6528d659b1892d0045b8b27183fc0 asks this consortium and delivers messages such as an LBTC mint; LBTC has 3,519.536875 tokens (8 decimals) at the block, about $169,753,324 (value.basis market-cap, whose users)
- Ruled out: a sender check: checkProof is open to any account.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; epoch 23 set read as 9 of 12 validators; value set to LBTC supply as market-cap.
