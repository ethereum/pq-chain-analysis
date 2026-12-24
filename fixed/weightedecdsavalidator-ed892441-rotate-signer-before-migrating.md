---
id: weightedecdsavalidator-ed892441-rotate-signer-before-migrating
format: 2
title: Kernel account guardians must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a guardian's account takes real code; it can send the operation itself, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed89244160cfe273800b58b1b534031699dfeeee'
  name: WeightedECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7389
impact: liveness
action: Replace a guardian with renew, called by the account, before that guardian's account moves to real code.
evidence_level: source
checks:
- id: sig1271
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 293
  has: address signer = ECDSA.recover(hash, data[i * 65:(i + 1) * 65]);
  says: isValidSignatureWithSender recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: weight1271
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 294
  - 296
  has: totalWeight += guardian[signer][msg.sender].weight;
  says: the recovered guardian's weight is added and compared with the threshold
  for:
  - evidence-1
  - what
- id: opsig
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 232
  has: signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig[sig.length - 65:]);
  says: the last signature of a user operation is recovered with ECDSA
  for:
  - what
- id: opguard
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 242
  has: if (passed && guardian[signer][msg.sender].weight != 0) {
  says: the operation passes only if that signer is an enabled guardian
  for:
  - what
- id: approve
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 141
  - 142
  has: require(guardian[msg.sender][_kernel].weight != 0, "Guardian not enabled");
  says: a guardian can vote by its own call
  for:
  - what
- id: renew
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  lines:
  - 121
  - 139
  has: _addGuardians(_guardians, _weights, msg.sender);
  says: renew, called by the account, removes its guardians and installs a new set
  for:
  - action
  - evidence-2
  - justification
- id: perkernel
  source: '0xed89244160cfe273800b58b1b534031699dfeeee'
  file: src/validator/WeightedECDSAValidator.sol
  line: 52
  has: mapping(address kernel => WeightedECDSAValidatorStorage) public weightedStorage;
  says: each user's account keeps its own guardian settings
  for:
  - whose
- id: acct
  call: '0xed89244160cfe273800b58b1b534031699dfeeee'
  fn: weightedStorage(address)(uint24,uint24,uint48,address)
  args:
  - '0x868a664d6fb0b2ffef025a5b85287ce469eef090'
  is:
  - '200'
  - '100'
  - '0'
  - '0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba'
  says: account 0x868a…f090 has total weight 200, threshold 100, no delay
  for:
  - evidence-3
- id: acctguard
  call: '0xed89244160cfe273800b58b1b534031699dfeeee'
  fn: guardian(address,address)(uint24,address)
  args:
  - '0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba'
  - '0x868a664d6fb0b2ffef025a5b85287ce469eef090'
  is:
  - '100'
  - '0xe687338f475f111c00bac4277697dfd1652f32d5'
  says: guardian 0x880c…8cba has weight 100 for that account
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0x595c0911b9c1d1f01d2722753c3904d6d5dd02b752c5a163818ea4a74b97698c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0x33809371..., validated by this module, went through EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed892441, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xed892441 is ZeroDev Kernel''s WeightedECDSAValidator module (verified, not a proxy): each Kernel
    account keeps its own guardian set here, and signatures and user operations count a guardian''s weight only
    from Solady ECDSA.recover, with no ERC-1271 path (lines 232, 293), so a guardian whose account takes real code
    stops counting and its signature reverts the check. The account replaces its guardians with renew (lines 121-139);
    a guardian can still vote by approve. Account 0x868a…f090 uses it as root validator at the block. PQ-17, INFORMATIONAL
    (re-rated from LOW): a migration notice. Refuter agrees; no corrections. The signed approveWithSig is the address''s
    signed-shortcut-lost row.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Every claim settled: source checks sig1271/weight1271/opsig/opguard/approve/renew and node reads acct/acctguard confirm the ECDSA guardian set replaceable by renew."
  claims: "8e1d08dd6a97e41c54cae774d55a150130319e75e3691779305fb1db5ec39c1e"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "6647401477c06db008185ea045ad209c50373fa290aaf224bb65e74d3ef16dbb"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "f12238cfdde74c0de241f5538c46872cc37558dcabea0cc23ba978b47b84c2c0"
related: [weightedecdsavalidator-ed892441-signed-shortcut-lost]
---

## What happens

This module lets a Kernel account act when guardians with enough weight sign with ECDSA. If a guardian's account takes real code, it can send the operation to EntryPoint v0.7 itself, so its wallet runs first and vouches. It can also vote by a direct call, and the account can replace it with renew.

## Evidence

- [isValidSignatureWithSender](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) counts a guardian's weight only from an ECDSA-recovered signature.
- [renew](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) lets an account replace all its guardians, their weights and its threshold by its own call.
- [Account 0x868a…f090](https://etherscan.io/address/0x868a664d6fb0b2ffef025a5b85287ce469eef090) uses this module: one guardian's weight of 100 meets its threshold of 100.

## Reviewer notes

### Mechanism

Each Kernel account (msg.sender) keeps its own guardian list, weights, threshold and delay (lines 52-53). isValidSignatureWithSender (lines 280-304) recovers each 65-byte signature with Solady ECDSA.recover and adds the recovered guardian's weight; there is no ERC-1271 call to a guardian. validateUserOp (lines 189-259) records votes from ECDSA signatures; the last signature, over the userOpHash, must recover an enabled guardian (lines 232-245, 248-249) unless the operation was already approved and carries a paymaster (lines 253-255). approve (lines 141-154) lets a guardian vote by its own call. Solady's recover reverts when ecrecover returns nothing, so under EIP-8151 a signature from a guardian with real code reverts the check. renew (lines 121-139), callable only by the account itself, deletes every guardian and installs a new set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for guardians with code: isValidSignatureWithSender and validateUserOp only call ECDSA.recover (lines 215, 232, 248, 293).
- Ruled out: a fixed gas amount: Solady's recover forwards gas() to the precompile (ECDSA.sol lines 62-63).
- Ruled out: the direct approve() beside approveWithSig: voting stays open to a guardian with code; that signed shortcut is a separate row of this address, not folded in here.
- Ruled out: unused address: account 0x868a…f090 has threshold 100 and guardian 0x880c…8cba of weight 100 at the block, and the study saw 1,001 recoveries in its two-week window; the dossier lists no replay, so no sender-gas-limit transaction is claimed.
- Ruled out: guardian keys at the block: 0x880c…8cba and 0xe687…32d5 hold no code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
