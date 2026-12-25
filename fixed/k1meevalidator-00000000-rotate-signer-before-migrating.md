---
id: k1meevalidator-00000000-rotate-signer-before-migrating
format: 2
title: Smart account owners must rotate their key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves its key's account to real code; the account can set a new owner key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  name: K1MeeValidator
  code: verified
  code_url: https://etherscan.io/address/0x0000000031ef4155c978d48a8a7d4edba03b04fe#code
  copies: 2
  family: 249ca13b9caba6a2f790f608ce304abc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2155
impact: liveness
action: Set a new owner key with transferOwnership from the smart account before moving the old owner's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: contracts/lib/util/EcdsaLib.sol
  line: 19
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: the signature is recovered with ECDSA and compared with the expected owner
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: contracts/validators/K1MeeValidator.sol
  line: 244
  has: address owner = smartAccountOwners[smartAccount];
  says: the expected signer is the owner stored for the smart account
  for:
  - justification
  - what
- id: uop
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: contracts/validators/K1MeeValidator.sol
  line: 174
  has: address owner = getOwner(userOp.sender);
  says: a user operation is checked against the account's owner
  for:
  - what
- id: erc1271
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: contracts/validators/K1MeeValidator.sol
  line: 339
  has: return EcdsaLib.isValidSignature(getOwner(msg.sender), hash, signature);
  says: signed messages for the account are checked against the same owner by ECDSA
  for:
  - what
- id: transfer
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: contracts/validators/K1MeeValidator.sol
  lines:
  - 113
  - 119
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the smart account itself can set a new owner key
  for:
  - action
  - evidence-1
  - justification
- id: eoa
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: contracts/validators/K1MeeValidator.sol
  line: 325
  has: return (size > 0) && (size != 23);
  says: an owner with an EIP-7702 delegation (23 bytes) counts as a key account; real code does not
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xeac022a922e38b3a72d83731943320d7b25e837c'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "account 0xeac022a9..., whose operations this module validates, trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a03b04fe-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: validateUserOp (K1MeeValidator.sol line 174) reads getOwner(userOp.sender), which returns smartAccountOwners[account]
    (lines 243-246), and every signature mode (simple, on-chain tx, permit, plain) ends in EcdsaLib.isValidSignature
    (EcdsaLib.sol line 19), which recovers with ECDSA and compares with that owner. The ERC-1271 paths (isValidSignatureWithSender,
    _erc1271IsValidSignatureNowCalldata line 339) use the same comparison. INFORMATIONAL PQ-17 (was LOW), as the
    author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks that re-ran ok: the owner stored per account is compared with an ECDSA recovery, and the account can replace it with transferOwnership, so this is a PQ-17 migration notice rated INFORMATIONAL with a correct action."
  claims: "634f108952485290d8411248f327ee3d45225f21b92d0b61d4e0830f1659a7fc"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "cf13cb82c4e31d17236bb7b878e844eb0a93fa7f812de9ef8f46f6466c9ac862"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "e4c30116d02b0c5441749305629f0c7c52cf5fe5f4339a46c2297f8eae6fdd85"
related: []
---

## What happens

This validator approves each smart account's operations and signed messages when the account's stored owner key signs them with ECDSA. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches. The account can also set a new owner.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0000000031ef4155c978d48a8a7d4edba03b04fe#code) compares the recovered ECDSA signer with the account's stored owner; transferOwnership replaces that owner.

## Reviewer notes

### Mechanism

validateUserOp (K1MeeValidator.sol line 174) reads getOwner(userOp.sender), which returns smartAccountOwners[account] (lines 243-246), and every signature mode (simple, on-chain tx, permit, plain) ends in EcdsaLib.isValidSignature (EcdsaLib.sol line 19), which recovers with ECDSA and compares with that owner. The ERC-1271 paths (isValidSignatureWithSender, _erc1271IsValidSignatureNowCalldata line 339) use the same comparison. transferOwnership (lines 113-119) lets the smart account itself (msg.sender) set a new owner, which must be an account without code or with an EIP-7702 delegation (_isNotEOA, line 325).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: EcdsaLib.isValidSignature only recovers (EcdsaLib.sol lines 14-22), and transferOwnership refuses an owner with real code (line 115).
- Ruled out: a fixed gas amount: the recovery forwards all gas (solady ECDSA tryRecover, staticcall(gas(), 1, ...)).
- Ruled out: the dossier's replay 0xa6f9fbc4ba933669b474ceb9528ab2fd2cd26427c32f3233d3072a04bcb02a04 reverts under EIP-8151 alone with its signer still an EOA; its cause (a gas limit set by the operation's sender or bundler is the likely lead) is not settled here and belongs to another row, not to this notice.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
