---
id: contract-0e35f76b-signed-shortcut-lost
format: 2
title: Account key loses signed batches if its own account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the key's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0e35f76b8a05d0405915003f95f5baff76249948#code
  proxy_of: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  copies: 6
  family: "0xff72c0da8bd4ee03b1d5b940b94dde6c6a405db9d53eb1ffb4230614be0366c3"
  upgradeable:
  admin:
value:
  usd: 213
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call executeBySender directly once the key's account takes real code.
evidence_level: onchain
checks:
- id: recover
  bytecode: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  has: "60015afa"
  says: the code calls the ecrecover precompile
  for: [what, evidence-1, notes]
- id: signed-tx
  tx: "0xf7b222732ee6f60429914c424adfffcb470b061b8f19068c2426a92dab809589"
  to: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  ok: true
  says: a real user operation that deployed the account, ran a signed execute (0x6171d1c9) and then validateUserOp succeeded
  for: [what, evidence-1, notes]
- id: direct-key
  call: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  data: "0xabc5345e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7a21ddbf6a56e5a7bd0c6040dc12b68d064a2614"
  is: "0x"
  says: the key can call executeBySender directly
  for: [what, evidence-2, justification, action, notes, whose]
- id: direct-other
  call: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  data: "0xabc5345e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000016494e53554646494349454e545f50524956494c45474500000000000000000000"
  says: anyone else is refused (INSUFFICIENT_PRIVILEGE)
  for: [evidence-2]
- id: key-code
  code: "0x7a21ddbf6a56e5a7bd0c6040dc12b68d064a2614"
  is: "empty"
  says: the key is a plain account
  for: [justification, notes]
- id: execute-sel
  selector: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: the account has Ambire's signed execute
  for: [what, notes]
- id: ebs-sel
  selector: "0x0fe32a0323223abeb91cab533eed1f317458f6b4"
  fn: "executeBySender((address,uint256,bytes)[])"
  says: and executeBySender
  for: [evidence-2, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: signed-other-key
  call: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  data: "0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c01000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "INSUFFICIENT_PRIVILEGE"
  says: a batch signed (EthSign mode) by a key with no privilege is refused, so execute checks the recovered signer's privilege
  for: [what, evidence-1, notes]
- id: privilege
  call: "0x0e35f76b8a05d0405915003f95f5baff76249948"
  fn: privileges(address)(bytes32)
  args: ["0x7a21ddbf6a56e5a7bd0c6040dc12b68d064a2614"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the key 0x7a21...2614 holds a privilege on the account
  for: [what, evidence-1, evidence-2, notes]
- id: validate-sel
  bytecode: '0x0fe32a0323223abeb91cab533eed1f317458f6b4'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ambire-style clone: an EthSign batch from an unprivileged key reverts INSUFFICIENT_PRIVILEGE; the key holds privilege 2 and executeBySender from it succeeds at the block."
  claims: "b36d9bddc45be961e203546e9cabb9e6ac22155367168966173da1ceb6d9bc25"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the privileged key in the bundler's transaction, before the key's code can run, so no vouch can be set; the direct executeBySender path is the card's own PQ-19 point."
  claims: "662e04281847f63fb57e0ece679e60dbfd01447f1c3c5e10c1f0e8449e0a1217"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "9bfe25d2ab26dd5f15e6405bfd7408cd89d3dff8ae3a0787cbff265c46ed72e4"
related: []
---

## What happens

This account runs batches signed by its privileged key, recovered with ecrecover, through execute or ERC-4337. If the key's account takes real code, it can send the signed batch itself, so its wallet runs first and vouches; it can also call executeBySender with no signature.

## Evidence

- [execute](https://etherscan.io/address/0x0e35f76b8a05d0405915003f95f5baff76249948#code) recovers a signed batch's signer with
  ecrecover and refuses a key with no privilege; this account's key holds one.
- [The account](https://etherscan.io/address/0x0e35f76b8a05d0405915003f95f5baff76249948#code) accepts executeBySender from that key, a plain account, and
  refuses anyone else.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code `0x0fe32a03` whose selectors are Ambire's (execute, executeBySender,
executeBySelf, setAddrPrivilege, validateUserOp, isValidSignature). The key `0x7a21ddbf` holds a privilege here, and an
EthSign batch signed by an unprivileged key reverts INSUFFICIENT_PRIVILEGE, so a signed batch recovers its signer with
the precompile and requires a privileged key; the real user operation cited ran one; executeBySender from that key succeeds at the
block. Under EIP-8151 a key whose account has real code is not recovered, so only its signed batches stop. Same
reasoning as the filed `ambireaccount-b4a59669-signed-shortcut-lost`, for another implementation.

### Checks

- Header facts at block 26,590,000; row 249 of the post-snapshot rows (#465, task #534), family `0xff72c0da`, 6 rows of the post-snapshot rows run this code.
- Six accounts created in blocks 26,438,000 to 26,588,999 run this code; this one holds the most ($213). Each one's
  key, read the same way from its one transaction, is a plain account that executeBySender accepts.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #534).
- 2026-12-09: checked by parithosh:01a257b2-46d3: the key recovered in the cited trace could not be re-read (no trace through the gateway), so the signed path now rests on a privilege read and a refused batch signed by another key.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
