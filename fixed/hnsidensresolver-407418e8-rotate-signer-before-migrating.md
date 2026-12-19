---
id: hnsidensresolver-407418e8-rotate-signer-before-migrating
format: 2
title: 'HnsIdEnsResolver: replace a gateway signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x407418e855a3430867a7a4177c76e964c8e89890'
  name: HnsIdEnsResolver
  code: verified
  code_url: https://etherscan.io/address/0x407418e855a3430867a7a4177c76e964c8e89890#code
  copies: 2
  family: 868c2cb5bf54bfac22edf92e1b8eb60c
  upgradeable: 'no'
  admin: '0x175f303781efe881ce40a511517186dbf364b3a7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new gateway signer and remove the old one with updateSigners before that signer's account moves to
  real code.
evidence_level: source
checks:
- id: verify
  source: '0x407418e855a3430867a7a4177c76e964c8e89890'
  file: src/contracts/ccip/SignatureVerifier.sol
  line: 32
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x407418e855a3430867a7a4177c76e964c8e89890'
  file: src/contracts/ccip/HnsIdEnsResolver.sol
  lines:
  - 175
  - 179
  has: if (!signers[signer]) {
  says: resolveWithProof reverts with InvalidSignature unless the recovered address is in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: zero-lib
  source: '0x407418e855a3430867a7a4177c76e964c8e89890'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is turned into the InvalidSignature error
  for:
  - what
- id: zero-msg
  source: '0x407418e855a3430867a7a4177c76e964c8e89890'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'that error reverts with ECDSA: invalid signature'
  for:
  - what
- id: sim-zero
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000ffffffffffffffff00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000212340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: 'an answer whose signature recovers zero reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: sim-lookup
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  data: '0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000b056465743078036574680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57de8e2aa1d2469226257082572cf4ade217ea4440142f9244c26ae1a621101a471d00000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x556f1830000000000000000000000000407418e855a3430867a7a4177c76e964c8e89890'
  says: resolve for det0x.eth reverts with OffchainLookup, sending the client to the gateway
  for:
  - what
- id: url
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  fn: url()(string)
  is: https://hns.id/api/domain/
  says: the gateway URL is hns.id's
  for:
  - what
- id: no-1271
  bytecode: '0x407418e855a3430867a7a4177c76e964c8e89890'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x407418e855a3430867a7a4177c76e964c8e89890'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x407418e855a3430867a7a4177c76e964c8e89890'
  file: src/contracts/ccip/HnsIdEnsResolver.sol
  lines:
  - 126
  - 131
  has: function updateSigners(address[] calldata _signers, bool[] calldata _isSigner) external onlyOwner {
  says: the owner adds or removes signers with updateSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  fn: owner()(address)
  is: '0x175f303781efe881ce40a511517186dbf364b3a7'
  says: the owner is 0x175f…b3a7
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x175f303781efe881ce40a511517186dbf364b3a7'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x175f303781efe881ce40a511517186dbf364b3a7'
  is: 15
  says: the owner has sent 15 transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer-set
  logs: '0x407418e855a3430867a7a4177c76e964c8e89890'
  topic: '0x93e85f6800ef1faa351bf8d8e91e00fe8d0823d23e9f363b1c01a63c2d138b95'
  from: 21917470
  to: 21917470
  has: 9b6435e0e73d40f8a64fe5094e4ea462a54a078b
  says: the deployment added 0x9b64…078b to the signer set
  for:
  - evidence-3
- id: signer
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  fn: signers(address)(bool)
  args:
  - '0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b'
  is: true
  says: 0x9b64…078b is a signer at the block
  for:
  - evidence-3
- id: signer-eoa
  code: '0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b'
  is: empty
  says: that signer's account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b'
  is: 0
  says: 'the signer key has sent no transaction: it signs answers off chain'
  for:
  - evidence-3
- id: ens-det0x
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x8e2aa1d2469226257082572cf4ade217ea4440142f9244c26ae1a621101a471d'
  is: '0x407418e855a3430867a7a4177c76e964c8e89890'
  says: det0x.eth uses this resolver in the ENS registry
  for:
  - what
- id: tld-det0x
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  fn: tldMappings(string)(string)
  args:
  - det0x.eth
  is: det0x
  says: det0x.eth is mapped to a gateway path here
  for:
  - what
- id: ens-voiceweb
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x01fb520b6f74c36305e41c42bf4ff266c4448c8eb428260e42239a3d38e577bf'
  is: '0x407418e855a3430867a7a4177c76e964c8e89890'
  says: voiceweb.eth uses this resolver in the ENS registry
  for:
  - what
- id: tld-voiceweb
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  fn: tldMappings(string)(string)
  args:
  - voiceweb.eth
  is: voiceweb
  says: voiceweb.eth is mapped to a gateway path here
  for:
  - what
- id: ens-landsid
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x8a82846683046df886c48866820ad6d7e3aca79d1d5a52f43c30c2cf9d53f06c'
  is: '0x407418e855a3430867a7a4177c76e964c8e89890'
  says: landsid.eth uses this resolver in the ENS registry
  for:
  - what
- id: tld-landsid
  call: '0x407418e855a3430867a7a4177c76e964c8e89890'
  fn: tldMappings(string)(string)
  args:
  - landsid.eth
  is: lands
  says: landsid.eth is mapped to a gateway path here
  for:
  - what
- id: ens-strat
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x12b2274278257bd3ab50e8024d3fc2b362f05b1ee63aad5ea31ab3a9b4a1bbc9'
  is: '0x231b0ee14048e9dccd1d247744d114a4eb5e8e63'
  says: strat.eth, also mapped here, uses another resolver
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HnsIdEnsResolver (in use by det0x.eth, voiceweb.eth, landsid.eth): resolveWithProof accepts the
    hns.id gateway''s answer only if ECDSA recovers a stored signer (0x9b64, no code); a zero recovery reverts ''ECDSA:
    invalid signature''. The owner (EOA, 15 txs) can updateSigners. LOW -> INFORMATIONAL PQ-17, liveness. The refuter
    was unsure only on an off-chain point: the hns.id gateway answers HTTP 402 today, and whether it was off at
    the as-of block cannot be read on chain. The card makes no claim about the gateway itself, only about the on-chain
    check, which held; kept without change.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm live ECDSA-only gateway resolution, zero-recovery rejection and owner-controlled signer rotation; no duplicate is filed."
  claims: "b9a4de97dac032c633f4be3883d514b00da49186250a6441444d61f888e70477"
related: []
---

## What happens

This ENS resolver, used by det0x.eth, voiceweb.eth and landsid.eth, accepts the hns.id gateway's answer only if a stored signer signed it with ECDSA. If that signer's account takes real code, answers are refused until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x407418e855a3430867a7a4177c76e964c8e89890#code) recovers the gateway's signature with ECDSA and reverts unless the address is in the signer set.
- [updateSigners](https://etherscan.io/address/0x407418e855a3430867a7a4177c76e964c8e89890#code) lets the [owner](https://etherscan.io/address/0x175f303781efe881ce40a511517186dbf364b3a7), an account with no code, change the signers.
- The signer set at deployment, [0x9b64…078b](https://etherscan.io/address/0x9b6435e0e73d40f8a64fe5094e4ea462a54a078b), is still a signer and has no code.

## Reviewer notes

### Mechanism

resolve (HnsIdEnsResolver.sol, lines 117-124) always reverts with OffchainLookup, sending the client to the owner's URL (https://hns.id/api/domain/) plus the name's stored path. The client then calls resolveWithProof (lines 174-182): SignatureVerifier.verify (line 32) recovers the signer of the gateway's answer with OpenZeppelin 4.9 ECDSA.recover, which calls ecrecover with all remaining gas, and resolveWithProof reverts with InvalidSignature unless the signers mapping marks that address. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.recover then reverts with 'ECDSA: invalid signature' (lines 139-141, 26-27), as an answer whose signature recovers zero does at the block. An EIP-7702 delegation still recovers. updateSigners (lines 126-131, onlyOwner) sets or clears any address in the signer set; the owner is an account with no code that has sent 15 transactions. det0x.eth, voiceweb.eth and landsid.eth point to this resolver in the ENS registry and have gateway paths here, so the signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path or a second way to accept an answer: neither isValidSignature selector is in the code; resolveWithProof only checks the ECDSA recovery against the signer set (lines 175-179).
- Ruled out: a failure with nobody migrating: ecrecover gets no fixed gas amount; resolveWithProof is a view call with no transaction to replay.
- Ruled out: unused implementation code: not a proxy; its constructor set the owner, URL and a signer, and three ENS names use it.
- Ruled out: a dead owner: the owner is an account with no code that has sent 15 transactions.
- Ruled out: strat.eth has a gateway path here but uses another resolver, 0x231b0ee14048e9dccd1d247744d114a4eb5e8e63, which runs other code.
- Ruled out: the full signer set: one NewSigners event at deployment added 0x9b64…078b; a later change would need logs, and the study counts one more address with this code, not named in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
