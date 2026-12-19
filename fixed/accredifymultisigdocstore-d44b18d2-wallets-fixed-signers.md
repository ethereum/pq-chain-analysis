---
id: accredifymultisigdocstore-d44b18d2-wallets-fixed-signers
format: 2
title: Accredify certificate multisig stops if a fixed co-signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a co-signer moves its own account to real code; no function replaces a signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  name: AccredifyMultiSigDocStore
  code: verified
  code_url: https://etherscan.io/address/0xd44b18d21ac6ffdcb835d496ee5184a5274d47db#code
  copies: 93
  family: 9034690620f82bb24d45bf05d66f76a9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Move the document store to a new multisig with transfer() before signer 0 or signer 1 moves its account
  to real code.
evidence_level: source
checks:
- id: setonce
  source: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  file: browser/AccredifyMultiSigDocStore.sol
  lines:
  - 250
  - 251
  has: signers = _signers;
  says: three signers are stored in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: custodian
  source: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  file: browser/AccredifyMultiSigDocStore.sol
  line: 259
  has: require(msg.sender == signers[2], "Wrong initiator");
  says: every act is sent by signer 2
  for:
  - what
- id: verify
  source: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  file: browser/AccredifyMultiSigDocStore.sol
  line: 377
  has: require(otherSigner == signers[signer], "Wrong signer");
  says: the recovered address must equal the chosen fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: use0
  source: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  file: browser/AccredifyMultiSigDocStore.sol
  line: 282
  has: verify(operationHash, signature, 0);
  says: issue needs signer 0
  for:
  - what
- id: xfer
  source: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  file: browser/AccredifyMultiSigDocStore.sol
  line: 343
  has: verify(operationHash, signature, 1);
  says: transfer of the store needs signer 1
  for:
  - action
  - what
- id: s0
  call: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xc53c130d81898b9b26d81dbd393a7b33dcace53d'
  says: signer 0
  for:
  - what
- id: s1
  call: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x6755a9ce28225e01242d8fa4cf18f53a74631b56'
  says: signer 1
  for:
  - what
- id: s2
  call: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x01b2156c5bee35503923c9b712d7c08b88e828f9'
  says: signer 2, the custodian
  for:
  - what
- id: n3
  call: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there are exactly three signers
  for:
  - what
- id: c0
  code: '0xc53c130d81898b9b26d81dbd393a7b33dcace53d'
  is: empty
  says: signer 0 has no code
  for:
  - what
- id: c1
  code: '0x6755a9ce28225e01242d8fa4cf18f53a74631b56'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: c2
  code: '0x01b2156c5bee35503923c9b712d7c08b88e828f9'
  is: empty
  says: the custodian has no code
  for:
  - what
- id: storeowner
  call: '0xa46a9196df4024ef7ce1f027918c88e641ed946b'
  fn: owner()(address)
  is: '0xd44b18d21ac6ffdcb835d496ee5184a5274d47db'
  says: the multisig owns the document store
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d44b18d2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AccredifyMultisigDocStore: three constructor-fixed signers; every act needs verify() to pass;
    signer 0 signs issues and revokes, signer 1 moving the store; if signer 1 takes code the store can never leave:
    a migration notice, liveness (it holds no assets). Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

This multisig owns a certificate store; the custodian sends each act and a second fixed signer must sign it with ECDSA. If signer 0 takes real code, issuing and revoking stop; if signer 1 does, moving the store stops for good. An EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xd44b18d21ac6ffdcb835d496ee5184a5274d47db#code) requires the ECDSA-recovered address to equal a signer set once in the constructor.

## Reviewer notes

### Mechanism

The constructor stores three signers (lines 250-251) and no function writes them again. Every act requires msg.sender == signers[2], the custodian (line 259), and verify() requires the address recovered by ecrecover to equal signers[0] for issue, bulkIssue, revoke and bulkRevoke, or signers[1] for transfer and changeStore (lines 282-377). The custodian acts by a direct call, so its own account may take real code. At the block the three signers are accounts without code; signer 0 is the one recovered in recent issues. If signer 0 takes real code, signer 1 and the custodian can still move the store's ownership with transfer(); if signer 1 takes real code first, the store can never leave this multisig, and with both, nothing can change it.

### Checks

- Header facts: this address alone, at block 26,438,999; 93 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify() uses ecrecover only.
- Ruled out: a signer setter or an upgrade: signers are written only in the constructor; the contract is not a proxy.
- Ruled out: money: the multisig holds no ETH or tokens, and its fallback reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
