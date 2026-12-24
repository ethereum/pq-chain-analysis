---
id: ultrabridge-95ccddc9-signer-quorum
format: 2
title: "Ultra bridge pays claims on its two validators' forgeable ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pay out the bridge's tokens; the owner, a 2-signature Safe, can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x95ccddc90266f5a31732efef6ab69baf53a54e50"
  name: "UltraBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95ccddc90266f5a31732efef6ab69baf53a54e50#code
  proxy_of: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x766f4ed9213583d68f9a528f8dd13a4a34e66272"
value:
  usd: 3026
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum validator signatures on claims."
evidence_level: source
checks:
- id: "recover"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "contracts/UltraBridge.sol"
  line: 765
  has: "address signer = ECDSA.recover(dataHash, signatures[i]);"
  says: "each payout signature is recovered by the ECDSA precompile, not asked through ERC-1271"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "validator-match"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "contracts/UltraBridge.sol"
  line: 766
  has: "if (!_isValidator(signer, schedule.validators)) revert InvalidSigner();"
  says: "a recovered signature counts only if its address is in the schedule's stored validator list"
  for:
  - what
  - evidence-1
- id: "threshold"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "contracts/UltraBridge.sol"
  line: 776
  has: "if (validSignatures < schedule.threshold) revert InsufficientSignatures();"
  says: "a claim needs at least the schedule's threshold of valid signatures"
  for:
  - what
  - evidence-1
- id: "siglen"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "contracts/UltraBridge.sol"
  line: 763
  has: "if (signatures[i].length != ECDSA_SIGNATURE_LENGTH) revert InvalidSignatureLength();"
  says: "only 65-byte ECDSA signatures are accepted"
  for:
  - evidence-1
- id: "active-schedule"
  call: "0x95ccddc90266f5a31732efef6ab69baf53a54e50"
  fn: "getValidatorSchedule(uint64)((address[],uint64,uint256))"
  args: [5]
  is: [["0x95e6bda545fc7f41ea563b376472a5c61701c9a7", "0xbabeface6072cac7add7c90d5fee76020ee7e796"], 2, 1784610000]
  says: "the schedule in force at the block is version 5: two validators, threshold 2, so both must sign"
  for:
  - what
  - evidence-1
  - justification
- id: "not-paused"
  call: "0x95ccddc90266f5a31732efef6ab69baf53a54e50"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "claim-tx"
  tx: "0x5f2aad363b276b6039054c17053ca757987b0ba72d37697ac0ce05e8b5c62e58"
  to: "0x95ccddc90266f5a31732efef6ab69baf53a54e50"
  ok: true
  says: "a payout claimed by its recipient in block 26,376,642, in November 2026"
  for:
  - evidence-2
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x95ccddc90266f5a31732efef6ab69baf53a54e50"]
  is: 3029364000
  says: "the USDT the bridge holds"
  for:
  - what
  - evidence-3
  - whose
- id: "uos-held"
  call: "0xd13c7342e1ef687c5ad21b27c2b65d772cab5c8c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x95ccddc90266f5a31732efef6ab69baf53a54e50"]
  is: 4024347
  says: "the UOS the bridge holds, an unpriced token beside the USDT"
  for:
  - what
- id: "custody"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "contracts/UltraBridge.sol"
  line: 675
  has: "IERC20(token).safeTransferFrom(msg.sender, address(this), bridgingAmount);"
  says: "deposits are pulled from users into the bridge and held there"
  for:
  - what
  - whose
- id: "payout"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "contracts/UltraBridge.sol"
  lines: [779, 783]
  has: "IERC20(data.evm_token_address).safeTransfer(data.evm_receiving_address, data.evm_amount);"
  says: "a claim pays the held token to the receiving address, or mints it"
  for:
  - what
- id: "precompile"
  source: "0xd21d15751ca9df6813ac5fb1ff366f05a28fda27"
  file: "ECDSA.sol"
  line: 148
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the recovery is the plain precompile call, with all gas forwarded"
  for:
  - evidence-1
- id: "up-ok"
  call: "0x95ccddc90266f5a31732efef6ab69baf53a54e50"
  data: "0x4f1ef286000000000000000000000000d21d15751ca9df6813ac5fb1ff366f05a28fda2700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x766f4ed9213583d68f9a528f8dd13a4a34e66272"
  is: "0x"
  says: "the owner Safe can upgrade the contract at the block"
  for:
  - justification
  - action
- id: "up-other"
  call: "0x95ccddc90266f5a31732efef6ab69baf53a54e50"
  data: "0x4f1ef286000000000000000000000000d21d15751ca9df6813ac5fb1ff366f05a28fda2700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: claim2EVM (lines 763-776) recovers 65-byte signatures and needs schedule 5's threshold, two of two validators, the bridge is not paused, and only the owner Safe upgrades"
  claims: "b3afdf0de460517f4a455850a5ac167eecfbe0532f009e6c1745385dd3a64757"
related:
- ultrabridge-95ccddc9-rotate-signer-before-migrating
---

## What happens

The Ultra bridge holds USDT and UOS users sent to another chain. It pays a claim signed with ECDSA by both of its two validators. A quantum attacker who derives the two keys can sign claims that pay the tokens to any address, or mint them.

## Evidence

- [claim2EVM](https://etherscan.io/address/0xd21d15751ca9df6813ac5fb1ff366f05a28fda27#code) recovers each signature with ECDSA and requires listed validators up to the threshold, two of two.
- [A claim](https://etherscan.io/tx/0x5f2aad363b276b6039054c17053ca757987b0ba72d37697ac0ce05e8b5c62e58) paid its recipient in November 2026.
- The bridge holds [3,029 USDT](https://etherscan.io/address/0x95ccddc90266f5a31732efef6ab69baf53a54e50).

## Reviewer notes

### Mechanism

claim2EVM (lines 716-806) decodes the message, refuses a used counter, takes the schedule in force (version 5) and needs validSignatures >= threshold (2). It then transfers the token, or mints it. New schedules are the owner's (a Safe with threshold two of four) and still name ECDSA keys. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 122 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xd21d15751ca9df6813ac5fb1ff366f05a28fda27
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x766f4ed9213583d68f9a528f8dd13a4a34e66272
- the verified source of 0xd21d15751ca9df6813ac5fb1ff366f05a28fda27 can upgrade: _authorizeUpgrade in UltraBridge does not always revert
- Sourcify for 0x95ccddc90266f5a31732efef6ab69baf53a54e50: verified, name UUPSProxy
- Etherscan for 0xd21d15751ca9df6813ac5fb1ff366f05a28fda27: verified, name UltraBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $3,026
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000: the cited claim is from November 2026, not nine days before this block; MEDIUM kept (exposure rubric, step 3: the owner Safe upgrades).
