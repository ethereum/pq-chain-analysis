---
id: multichainvalidator-5c97aa67-signed-shortcut-lost
format: 2
title: ZeroDev owner with real code loses signing but still acts by direct call
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  name: MultiChainValidator
  code: verified
  code_url: https://etherscan.io/address/0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Kernel owners moving to real code: act by direct calls, or install a new owner or validator first.'
evidence_level: source
checks:
- id: c1
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 63
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp accepts a 65-byte signature if ECDSA recovers the owner from the raw hash.
  for:
  - what
- id: c2
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 67
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: validateUserOp also accepts the owner recovered from the eth-signed hash.
  for:
  - what
- id: c5
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 105
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts the owner recovered from the raw hash.
  for:
  - what
- id: c6
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 109
  has: address recovered = ECDSA.recover(ethHash, sig);
  says: isValidSignatureWithSender accepts the owner recovered from the eth-signed hash.
  for:
  - what
- id: oninstall
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  line: 32
  says: onInstall stores one owner address per installing account.
  for:
  - action
  - what
  - whose
- id: pre-match
  call: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  fn: preCheck(address,uint256,bytes)(bytes)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: preCheck passes when the sender equals the stored owner (here both unset), comparing addresses only
  for:
  - justification
  - what
- id: pre-other
  call: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  fn: preCheck(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSAValidator: sender is not owner'
  says: preCheck refuses a sender that is not the calling account's stored owner
  for:
  - evidence-1
  - justification
  - what
- id: precheck
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  lines:
  - 131
  - 137
  has: 'require(msgSender == ecdsaValidatorStorage[msg.sender].owner, "ECDSAValidator: sender is not owner");'
  says: preCheck approves a direct call when its sender is the account's stored owner, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uninstall
  source: '0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f'
  file: src/validator/MultiChainValidator.sol
  line: 38
  has: delete ecdsaValidatorStorage[msg.sender];
  says: the account can uninstall the module, deleting its owner
  for:
  - action
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0x7ae08e86f1901cf2c4e53f83f32414adf5a19323621a5f74429a5bd7e045a1fc'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0x7e2b6811..., validated by this module, went through EntryPoint v0.7"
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
- who: r-5c97aa67-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZeroDev owner with real code loses signing but still acts by direct call. This module approves a
    Kernel account''s user operations and signatures only when ECDSA recovers the owner stored at install. An owner
    whose account takes real code loses those (a delegation keeps them), but its direct calls still pass preCheck.
    ''Kernel owners moving to real code: act by direct calls, or install a new owner or validator first.'' INFORMATIONAL
    PQ-19 (confirmed), moved from the old unrated entry. Refuter agreed.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "cb4a3c0ac5bf9ebdd4dcbfabc7df5207db6069d53d8a7427911858fe8d1a70d9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "59d9702f4bc7c72e6e3c1596fd97e32a34159fdf579cbe6b91b2917703fb08ea"
related: []
---

## What happens

This module approves a Kernel account's user operations and signatures only when ECDSA recovers the owner stored at install. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet vouches first; its direct calls also pass preCheck.

## Evidence

- [preCheck](https://etherscan.io/address/0x5c97aa67ba578e3c54ec5942a7563ea9130e4f5f#code) approves a call whose sender is the account's stored owner, with no signature.

## Reviewer notes

### Mechanism

onInstall stores the owner for the calling Kernel account. validateUserOp and isValidSignatureWithSender accept only when ECDSA.recover of the hash (or its eth-signed or Merkle-root form) equals it. preCheck (lines 131-139), the module's hook entry, approves a call when msgSender equals that stored owner, so an owner whose account has real code still acts by sending the call itself. onUninstall deletes the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock: the direct-call path through preCheck needs no signature.
- Ruled out: an ERC-1271 path for an owner with code on the signed path: none.
- Ruled out: funds held by the module: none; the accounts hold them.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
