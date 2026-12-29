---
id: contract-42a479f4-rotate-signer-before-migrating
format: 2
title: Verifier signers must be replaced before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if two of its three signers move to real code; a signed setSigner can replace a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42a479f4973c173ef640e729453c630c6388949b'
  code: bytecode
  code_url: https://etherscan.io/address/0x42a479f4973c173ef640e729453c630c6388949b#code
  copies: 3
  family: 3d2d96577e8848253c36826ff690703a
value:
  usd: 0
  basis: held
activity:
  txs_90d: 69
impact: liveness
action: Replace a signer through a signed setSigner instruction in execute before that signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x42a479f4973c173ef640e729453c630c6388949b'
  has: 6020604051602081039080840390855afa
  says: the code makes a staticcall in the shape of the compiled ecrecover call, forwarding all gas
  for:
  - what
- id: no1271
  bytecode: '0x42a479f4973c173ef640e729453c630c6388949b'
  has: 1626ba7e
  absent: true
  says: the code never asks an ERC-1271 isValidSignature
  for:
  - what
- id: committee
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  data: '0xc7a823e0111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000082144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003'
  says: verifySignatures refuses two valid ECDSA signatures (keys 1 and 2) from accounts outside the signer set,
    error 3
  for:
  - evidence-1
  - justification
  - what
- id: len
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: verifySignatures(bytes32,bytes)(bool,uint8)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is:
  - false
  - 1
  says: 'a single signature is refused: the quorum of 2 signatures is required'
  for:
  - evidence-1
  - what
- id: quorum
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: quorum()(uint64)
  is: '2'
  says: the quorum is 2
  for:
  - evidence-1
  - justification
  - what
- id: set
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: getSigners()(address[])
  is:
  - '0x79fe51e97fbb1a73ad54c22c87bdce80bf9a1278'
  - '0xf07db4d114751910907846e6b9aca7d2a69d1d36'
  - '0xafb01bfbca73f9712063e48e736af8af616f3d82'
  says: the stored signer set has 3 accounts
  for:
  - evidence-1
  - justification
  - what
- id: s1
  code: '0x79fe51e97fbb1a73ad54c22c87bdce80bf9a1278'
  is: empty
  says: signer 0x79fe51e9 has no code
  for:
  - justification
- id: s2
  code: '0xf07db4d114751910907846e6b9aca7d2a69d1d36'
  is: empty
  says: signer 0xf07db4d1 has no code
  for:
  - justification
- id: s3
  code: '0xafb01bfbca73f9712063e48e736af8af616f3d82'
  is: empty
  says: signer 0xafb01bfb has no code
  for:
  - justification
- id: onlyself
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: setSigner(address,bool)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - true
  reverts_with: '0xfaba723a'
  says: setSigner reverts DVN_OnlySelf for any caller other than the contract itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: qca
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: quorumChangeAdmin((uint32,address,bytes,uint256,bytes))()
  args:
  - - 30101
    - '0x42a479f4973c173ef640e729453c630c6388949b'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - 99999999999
    - '0x144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  reverts_with: '0x15ecadee'
  says: appointing an admin by quorum reverts DVN_InvalidSignatures without the signers' signatures
  for:
  - evidence-2
  - what
- id: adminrole
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: execute((uint32,address,bytes,uint256,bytes)[])()
  args:
  - []
  reverts_with: is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: execute needs the ADMIN role
  for:
  - action
- id: admin
  call: '0x42a479f4973c173ef640e729453c630c6388949b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x109e7cde5620d521ede0487dcc1d787c0f6a3f12'
  is: true
  says: 0x109e7cde holds the ADMIN role
  for:
  - action
  - evidence-3
- id: exec
  tx: '0x308d3227db829db6f595fa8b813892dfd6bbaa985da6acfc64e39c7fbcb92b07'
  to: '0x42a479f4973c173ef640e729453c630c6388949b'
  ok: true
  says: a signed execute call to this contract succeeded
  for:
  - action
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42a479f4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified LayerZero-V2-DVN-like verifier: instructions need ECDSA signatures from 2 of its 3
    stored signers (none has code), no ERC-1271; setSigner runs only via the admin-gated execute with a signed instruction,
    and the admin 0x109e7cde is live. PQ-17, INFORMATIONAL (re-rated from LOW), candidate on bytecode evidence.
    Refuter agrees. The out-of-gas replay is this address''s sender-gas-limits row.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node at 26438999: quorum 2 of 3 codeless signers, outsiders' sigs refused (error 3), setSigner/setQuorum revert DVN_OnlySelf even from admin 0x109e7cde; trace shows signed execute"
  claims: "3752ebc971d7d608ab1bedbf68fe4f357dff871896e19a0e0e0c0a0c07b50202"
related: [contract-42a479f4-dvn-signer-quorum]
---

## What happens

This unverified cross-chain message verifier accepts an instruction only with ECDSA signatures from 2 of its 3 stored signers. Signers whose accounts move to real code stop counting; once two have, it can neither verify nor change its signers. An EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x42a479f4973c173ef640e729453c630c6388949b#code) refuses valid signatures from accounts outside its set of 3 signers, and requires 2 of them.
- [setSigner](https://etherscan.io/address/0x42a479f4973c173ef640e729453c630c6388949b#code) runs only when the contract calls itself; appointing an admin by quorum refuses invalid signatures.
- [A signed execute](https://etherscan.io/tx/0x308d3227db829db6f595fa8b813892dfd6bbaa985da6acfc64e39c7fbcb92b07) sent by a current admin succeeded at block 26,424,914.

## Reviewer notes

### Mechanism

Unverified code; the selectors and custom errors match a LayerZero V2 DVN (execute 0xb143044b, verifySignatures 0xc7a823e0, setSigner 0x31cb6105, quorumChangeAdmin 0xf3b4ebd0, DVN_OnlySelf 0xfaba723a, DVN_InvalidSignatures 0x15ecadee), read with a decompiler as a lead. verifySignatures needs exactly quorum*65 bytes (one signature returns false, error 1), recovers each with a staticcall to the ecrecover precompile forwarding all gas, and requires each recovered address in the stored set (two valid signatures of outsiders return false, error 3). quorum() is 2 and getSigners() lists 3 accounts, none with code at the block. execute is ADMIN_ROLE only (keccak 'ADMIN'); 0x109e7cde... holds it and sent a signed execute at block 26,424,914. setSigner and setQuorum revert DVN_OnlySelf unless the contract calls itself, which it does only through execute with quorum signatures; quorumChangeAdmin lets the quorum appoint an admin. Once two signers have real code no quorum can sign, so verification and every signer change stop. The code is not a proxy (EIP-1967 slot empty) and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: a signer change without signatures: setSigner and setQuorum revert DVN_OnlySelf for any other caller.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and the tool reads no proxy.
- Ruled out: a break with nobody migrating: replay 0x44e27d6f... runs out of gas under EIP-8151 as sent; that is the sender-gas-limits row on this address, not this notice.
- Ruled out: a single migrating signer: 2 of 3 signers still meet the quorum of 2.

### Questions

- Which team operates this verifier? The code is unverified and no check names it; its public tag was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: setSigner is DVN_OnlySelf (check onlyself, already run on-chain against the admin itself and still refused); the real path is a quorum-signed instruction through the admin-gated execute. Properly gated, not open to a stranger or the plain admin call. Holds.
