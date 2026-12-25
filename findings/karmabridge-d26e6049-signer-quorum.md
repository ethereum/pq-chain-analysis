---
id: karmabridge-d26e6049-signer-quorum
format: 2
title: "Karma bridge mints its token on three of five forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys mint wrapped Karma; the proxy admin's owner can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  name: "KarmaBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd26e6049521b536f5e91364e6c9250622191a8e6#code
  proxy_of: "0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8ccdce2acccaabdbabdcb3061950616a3ac971f1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum signer signatures."
evidence_level: source
checks:
- id: "count"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "signerCount()(uint256)"
  is: 5
  says: "the proxy reports five signers at the block"
  for: [what, evidence-2, notes]
- id: "thr"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "threshold()(uint256)"
  is: 3
  says: "a mint needs three signatures"
  for: [what, evidence-2, justification, notes]
- id: "mint-fn"
  source: "0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120"
  file: "src/KarmaBridge.sol"
  line: 278
  has: "function mintFromAttestation(BridgeMessage calldata m, bytes[] calldata sigs) external whenNotPaused"
  says: "a mint takes a message and signatures from any account"
  for: [what, evidence-1, notes]
- id: "recover-now"
  source: "0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120"
  file: "src/KarmaBridge.sol"
  line: 439
  has: "address rec = ECDSA.recover(digest, sigs[i]);"
  says: "each signature is recovered with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: "count-now"
  source: "0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120"
  file: "src/KarmaBridge.sol"
  lines: [442, 444]
  has: "if (valid < threshold) revert ThresholdNotMet();"
  says: "fewer listed signers than the threshold are refused"
  for: [what, evidence-1, justification, notes]
- id: "mint-now"
  source: "0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120"
  file: "src/KarmaBridge.sol"
  lines: [304, 306]
  has: "wrapped.mint("
  says: "a passed message mints the token"
  for: [what, notes]
- id: "proxy-admin"
  storage: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000008ccdce2acccaabdbabdcb3061950616a3ac971f1"
  says: "the proxy's admin contract is 0x8ccd…71f1"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0x8ccdce2acccaabdbabdcb3061950616a3ac971f1"
  fn: "owner()(address)"
  is: "0x3496f7eda034d8ba7349dc709d3b285e0722d43a"
  says: "the admin contract's owner is 0x3496…d43a"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0x8ccdce2acccaabdbabdcb3061950616a3ac971f1"
  data: "0x9623609d000000000000000000000000d26e6049521b536f5e91364e6c9250622191a8e6000000000000000000000000646ebd44e1f611a01cb23ad02d50c5a0b9d8312000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3496f7eda034d8ba7349dc709d3b285e0722d43a"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x3496…d43a calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0x8ccdce2acccaabdbabdcb3061950616a3ac971f1"
  data: "0x9623609d000000000000000000000000d26e6049521b536f5e91364e6c9250622191a8e6000000000000000000000000646ebd44e1f611a01cb23ad02d50c5a0b9d8312000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "paused"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [what, notes]
- id: "signers-now"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "signerCount()(uint256)"
  is: 5
  says: "five signers are stored"
  for: [what, notes]
- id: "threshold-now"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "threshold()(uint256)"
  is: 3
  says: "three signatures are needed"
  for: [what, notes]
- id: "max-tx"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "maxPerTx()(uint256)"
  is: "5000000000000000000000"
  says: "the per-transaction cap is 5,000 tokens"
  for: [what, notes]
- id: "daily-cap"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "globalDailyCap()(uint256)"
  is: "25000000000000000000000"
  says: "the daily cap is 25,000 tokens"
  for: [what, notes]
- id: "epoch-volume"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "mintEpochVolume()(uint256)"
  is: "131604000000000000000"
  says: "131.604 tokens were minted in the current epoch"
  for: [what, notes]
- id: "epoch"
  call: "0xd26e6049521b536f5e91364e6c9250622191a8e6"
  fn: "mintEpoch()(uint64)"
  is: 20732
  says: "the mint epoch is 20,732"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: not paused, 5 signers, threshold 3, caps read."
  claims: "04b88c4b74bfc840e42a53b71afda40719848673450a1aa23100d1bfb5edad70"
related:
- contract-d26e6049-rotate-signer-before-migrating
---

## What happens

This bridge mints wrapped Karma when three of its five signers sign with ECDSA. A quantum attacker who derives three of those keys can mint up to the bridge's caps, day after day, and dilute every holder.

## Evidence

- [mintFromAttestation](https://etherscan.io/address/0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120#code) recovers each signature with ECDSA and needs threshold() listed signers.
- The bridge has five signers and asks for [three](https://etherscan.io/address/0xd26e6049521b536f5e91364e6c9250622191a8e6#code).

## Reviewer notes

### Mechanism

mintFromAttestation (KarmaBridge.sol 278) takes a message and signatures: each is recovered with OpenZeppelin ECDSA (439), rising addresses, isSigner counted (442), fewer than threshold refused (444). It then mints within a cap per transaction and per day. setSigner, updateSignerSet, and the caps need the admin role; the proxy admin's owner upgrades. The team upgraded the code in block 26,443,196; these lines are of the code that runs now. The signed path is live: the bridge is not paused, five signers are stored, three signatures are needed, and the mint is capped at 5,000 per transaction and 25,000 per day (131.6 minted this epoch). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 787 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120
- EIP-1967 admin slot at block 26,700,000: 0x8ccdce2acccaabdbabdcb3061950616a3ac971f1
- Sourcify and Etherscan for 0xd26e6049521b536f5e91364e6c9250622191a8e6: not verified
- Sourcify for 0x646ebd44e1f611a01cb23ad02d50c5a0b9d83120: verified, name KarmaBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the bridge holds no ETH or priced token at the block; it mints wrapped Karma, capped at 5,000 per transaction and 25,000 per day
- Ruled out: one key signing three times: a repeated signature is refused.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause, signers, threshold and caps read.
