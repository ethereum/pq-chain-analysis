---
id: contract-a6a02d65-rotate-signer-before-migrating
format: 2
title: Butter bridge oracle signers must rotate keys before accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing fails until a signer account takes real code; each key can be replaced first, so this is
  a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  project: butter
  code: bytecode
  code_url: https://etherscan.io/address/0xa6a02d654c9a941eb95e8a925655903ad77bbe6b#code
  proxy_of: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  copies: 2
  family: 2dae6051aa2db0b165599c4b0825668a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Rotate each oracle signer key through updateSigners, by an authorized call, before that signer's account
  takes real code.
evidence_level: executed
checks:
- id: bridgeverifier
  call: '0x0000317bec33af037b5fab2028f52d14658f6a56'
  fn: verifier()(address)
  is: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  says: the bridge names this contract as its verifier at the block
  for:
  - evidence-1
  - what
- id: mos
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: mos()(address)
  is: '0x0000317bec33af037b5fab2028f52d14658f6a56'
  says: this verifier is built for the bridge at that address
  for:
  - notes
- id: messagein
  source: '0x5d287a93366c0ada471440699966b34b6cd6bfa6'
  file: contracts/Bridge.sol
  lines:
  - 194
  - 195
  has: _getBridgeStorage().verifier.verify(_proof)
  says: the bridge hands each inbound proof to this verifier and reverts unless it succeeds
  for:
  - evidence-1
  - what
- id: team
  source: '0x5d287a93366c0ada471440699966b34b6cd6bfa6'
  file: contracts/Bridge.sol
  line: 26
  has: erc7201:butter.storage.Bridge
  says: the bridge's verified source carries the butter storage namespace
  for:
  - project
- id: oracle
  source: '0x5d287a93366c0ada471440699966b34b6cd6bfa6'
  file: IVerifierBase.sol
  lines:
  - 10
  - 12
  has: an Oracle signer actually signed over
  says: the bridge's verified interface names the signing party the Oracle
  for:
  - what
- id: quorum
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: quorum()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
- id: signerset
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: signers()(address[])
  is:
  - '0x852635f18c394a39aea93813d36ad1077b8dc9d9'
  - '0xd010dd77c70de861731eb7ea5adeb322e229df90'
  - '0x868576f89abecc902f808f1ee0de872e1eb59435'
  says: three signer addresses are stored
  for:
  - what
- id: recsigner1
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: isSigner(address)(bool)
  args:
  - '0x868576f89abecc902f808f1ee0de872e1eb59435'
  is: true
  says: the address the replayed transaction's signature recovered is a stored signer
  for:
  - notes
- id: recsigner2
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: isSigner(address)(bool)
  args:
  - '0xd010dd77c70de861731eb7ea5adeb322e229df90'
  is: true
  says: the other address recovered in the window's real calls is also a stored signer
  for:
  - notes
- id: signerkey1
  code: '0x868576f89abecc902f808f1ee0de872e1eb59435'
  is: empty
  says: that signer account holds no code at the block
  for:
  - what
- id: signerkey2
  code: '0xd010dd77c70de861731eb7ea5adeb322e229df90'
  is: empty
  says: that signer account holds no code at the block
  for:
  - what
- id: signerkey3
  code: '0x852635f18c394a39aea93813d36ad1077b8dc9d9'
  is: empty
  says: the third signer account holds no code at the block either
  for:
  - what
- id: ecrecover
  bytecode: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  has: 60015afa
  says: each signature is recovered with a precompile call that forwards all remaining gas
  for:
  - notes
- id: eip191
  bytecode: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed digest is the EIP-191 personal-sign hash of the relayed log's hash
  for:
  - notes
- id: noerc1271
  bytecode: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 contract-signature path exists for a signer with code
  for:
  - notes
- id: updaters
  selector: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  fn: updateSigners(uint256,uint256,address[])
  says: the code has a function that replaces the signer set
  for:
  - action
  - justification
  - what
- id: signersevent
  bytecode: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  has: 87866b68ac3feed6fce420fff87fe5f96121a3a84fd2ccd8ddf42ee2106d15f2
  says: a set change emits the event carrying epoch, quorum and the signer list
  for:
  - notes
- id: cancall
  bytecode: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  has: b7009613
  says: the code consults its authority contract's canCall before restricted actions
  for:
  - notes
- id: authority
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: authority()(address)
  is: '0xacc31a6756b60304c03d6626fc98c062e4539cca'
  says: the authority is the access-manager contract at this address
  for:
  - action
- id: unauth
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: updateSigners(uint256,uint256,address[])
  args:
  - 1
  - 2
  - - '0x852635f18c394a39aea93813d36ad1077b8dc9d9'
    - '0xd010dd77c70de861731eb7ea5adeb322e229df90'
    - '0x868576f89abecc902f808f1ee0de872e1eb59435'
  from: '0x00000000000000000000000000000000000ad1ce'
  reverts_with: '0x068ca9d8'
  says: a caller the access manager has not authorized cannot change the set
  for:
  - action
  - what
- id: replayfail
  replay: '0x07e466df7635afaf2c770bbfd86768ad82229182cbb129ba7ae5645fa666fef6'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer's account, the real bridge call reverts
  for:
  - evidence-2
  - justification
  - what
- id: replayok
  replay: '0x07e466df7635afaf2c770bbfd86768ad82229182cbb129ba7ae5645fa666fef6'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer's account, the call still succeeds
  for:
  - what
- id: replayok8151
  replay: '0x07e466df7635afaf2c770bbfd86768ad82229182cbb129ba7ae5645fa666fef6'
  run: eip8151
  ok: true
  says: under the change alone, with unmigrated accounts, the real call succeeds
  for:
  - justification
- id: txok
  tx: '0x07e466df7635afaf2c770bbfd86768ad82229182cbb129ba7ae5645fa666fef6'
  to: '0x0000317bec33af037b5fab2028f52d14658f6a56'
  ok: true
  says: the real bridge call succeeded at its own block
  for:
  - evidence-2
- id: implraw
  call: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  fn: signers()(address[])
  is: []
  says: the implementation holds this code uninitialized; the live copy is the proxy
  for:
  - notes
- id: implauth
  call: '0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3'
  fn: authority()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation was never set up behind its own state
  for:
  - notes
- id: sourcechain
  call: '0xa6a02d654c9a941eb95e8a925655903ad77bbe6b'
  fn: sourceChainId()(uint256)
  is: 22776
  says: signatures cover logs relayed from the chain with this id
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a6a02d65, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Butter bridge signature verifier (bytecode evidence; the card''s confirmed status rests on the
    study''s fork-engine replay as the second check): messageIn records an inbound cross-chain payment only after
    two of the three stored oracle signers verify the relayed log (EIP-191 digest, all-gas precompile call, quorum
    read at the block); the signer set is replaceable only through the AccessManager-gated updateSigners/removeSigner
    (unauthorized callers revert AccessManagedUnauthorized), and the manager''s role 0 for that call has two live
    multisig members with immediate canCall true — so a real rotation path exists. Re-rated LOW to INFORMATIONAL,
    correcting the old note: nothing fails under the change alone (the study''s eip8151 replay of the real 2026-11-13
    call succeeded; only eip8151_signer_code reverts), so this is a PQ-17 notice, not a rated fault — a signer whose
    account takes real code stops counting (a 7702 delegation still counts) until an authorized member rotates the
    set. The family''s second same-code address is the uninitialized implementation itself (empty signer set when
    called directly), so this proxy — named by the bridge''s verified verifier() — is the only live copy; the bridge''s
    payout-release path uses signatures checked by a separate reserve contract and is not covered here (stated).
    Author and refuter agree (38 re-run checks including the replays); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check returned ok at the block; I re-verified Bridge.sol lines 194-195/26, IVerifierBase.sol 10-12 and all bytecode patterns on the node: stored 3-signer set, quorum 2, no ERC-1271 path, live path, replaceable keys; no other card covers this address."
  claims: "dfd625230542235734f600b385b096aa93a52ab1457ee5d453fddd67a034c15f"
- who: "CPerezz:helper-01a2b9b9"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "re-read for issue #6132. Holds."
related: []
---

## What happens

The Butter bridge records an inbound payment only after two of the three oracle signers stored here verify the relayed log. The signer keys are plain accounts today. A signer whose account takes real code stops counting; a delegation still counts; keys change through authorized calls.

## Evidence

- Every inbound proof goes to this contract's [verify](https://etherscan.io/address/0x5d287a93366c0ada471440699966b34b6cd6bfa6#code); the bridge reverts unless it succeeds (Bridge.sol line 194).
- A real bridge call from November 2026 [reverts](https://etherscan.io/tx/0x07e466df7635afaf2c770bbfd86768ad82229182cbb129ba7ae5645fa666fef6) under the change when a signer's account holds real code.

## Reviewer notes

### Mechanism

This address is a UUPS proxy; the bridge at 0x0000317bec33af037b5fab2028f52d14658f6a56 (verified source, an AccessManaged bridge for transfers relayed from chain 22776) stores it as its verifier. verify((blockNum, validUntil, encodeLog, signatures)) rejects a proof past validUntil, takes keccak256(encodeLog), wraps it in the EIP-191 personal-sign prefix folded with domain(), and recovers each signature with a precompile staticcall that forwards all remaining gas. Each recovered address must be a stored signer (a keccak-keyed mapping read; isSigner exposes it) and the call needs quorum() = 2 accepted signatures; signers() holds 3 addresses at the block, all plain accounts. On success the bridge's messageIn (restricted to the relayer role on its access manager) records the payment request; on failure it reverts. The set changes through updateSigners(uint256,uint256,address[]) and removeSigner(address,uint256), gated by canCall on the authority 0xacc31a6756b60304c03d6626fc98c062e4539cca, reverting with AccessManagedUnauthorized otherwise; a change emits the event carrying epoch, quorum and signers. The fork-engine record for the real call 0x07e466df7635afaf2c770bbfd86768ad82229182cbb129ba7ae5645fa666fef6 (5 bridge calls in the 90 days to the block, last 2026-11-13) reproduces the receipt today and under EIP-8151, reverts with real code at a signer's account, and still succeeds with a 7702 delegation there. The implementation address itself runs this code uninitialized.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for signers whose accounts hold code: the isValidSignature selector is absent from the code, and the replay with real code at a signer's account reverts, so nothing else accepts it.
- Ruled out: A fixed precompile gas amount: the recovery call forwards all remaining gas, and the real call still succeeds under the change alone (257,759 gas against 251,559 today).
- Ruled out: A sender gas-limit failure: the replay under the change alone succeeded within the sender's own gas limit.
- Ruled out: A signature another party holds and the contract rechecks later: the proof is judged in the same transaction that records the payment, and nothing has been paid out on it before that call.
- Ruled out: The row's second family address: the implementation at 0x5e55955d31ec6632eac30aa10ef35185e9cd1ce3 runs this code uninitialized (empty signer set, zero authority, quorum 0 when called directly), so the live copy is this proxy.
- Ruled out: A stale verifier pointer: the bridge's verifier() reads back this address both at the pinned block and at the replayed transaction's block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
