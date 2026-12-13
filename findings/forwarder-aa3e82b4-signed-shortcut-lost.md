---
id: forwarder-aa3e82b4-signed-shortcut-lost
format: 2
title: A relay forwarder stops relaying for signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; that signer can still call the target directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  name: Forwarder
  code: verified
  code_url: https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell accounts that sign forward requests to call the target contract directly once they move to real code.
evidence_level: executed
checks:
- id: recover
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 139
  has: 'require(digest.recover(sig) == req.from, "FWD: signature mismatch");'
  says: the EIP-712 digest is recovered with ECDSA and must equal the request's from address
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 58
  has: _verifySig(req, domainSeparator, requestTypeHash, suffixData, sig);
  says: execute checks the signature before relaying
  for:
  - evidence-1
  - justification
  - what
- id: append
  source: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  file: /Users/dror/IdeaProjects/depl/gsn/packages/contracts/src/forwarder/Forwarder.sol
  line: 67
  has: abi.encodePacked(req.data, req.from)
  says: the relayed call carries the signer's address for the target to treat as sender
  for:
  - action
  - what
- id: tx-vest
  tx: '0x49606b49149accb3730a3e0979585a84d4685d360353c663491b6606be9d0afb'
  to: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  ok: true
  says: a relayed vesting claim went through this forwarder
  for:
  - what
- id: tx-fee
  tx: '0x97812a8a12879e5a290d78060e7dd83095dd8400197a568fd07a2cb7ba97691c'
  to: '0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca'
  ok: true
  says: a relayed request went through this forwarder
  for:
  - evidence-2
- id: replay-code
  replay: '0x97812a8a12879e5a290d78060e7dd83095dd8400197a568fd07a2cb7ba97691c'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the relayed request reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-7702
  replay: '0x97812a8a12879e5a290d78060e7dd83095dd8400197a568fd07a2cb7ba97691c'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, it still passes
  for:
  - evidence-2
  - what
- id: direct-vest
  call: '0xfc0465c1452564d225725f9e362481e788671399'
  data: '0xbb7c46f300000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0xe5dbda6e02621722456e7c6497e9b4670adf5d42'
  at: 26339966
  is: 0x
  says: the signer of the relayed vesting claim could make the same call directly, with no signature
  for:
  - action
  - justification
  - what
- id: direct-vest-other
  call: '0xfc0465c1452564d225725f9e362481e788671399'
  data: '0xbb7c46f300000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x1111111111111111111111111111111111111111'
  at: 26339966
  reverts_with: DssVest/only-user-can-claim
  says: the target checks the direct caller, so the direct call above counts as the signer's own
  for:
  - what
- id: direct-fee
  call: '0xd27d5b7f68dab58ec2ce14ed8a41394336855d8e'
  data: '0x74c0782f0000000000000000000000004cd74cf45b276e50005d6c2a94d68716107796eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48648f0'
  from: '0x0965f9e629fea0198461b828ab11373a7fe4fba3'
  at: 26347295
  is: 0x
  says: the signer of the other relayed request could make the same call directly, with no signature
  for:
  - action
  - what
- id: direct-fee-other
  call: '0xd27d5b7f68dab58ec2ce14ed8a41394336855d8e'
  data: '0x74c0782f0000000000000000000000004cd74cf45b276e50005d6c2a94d68716107796eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48648f0'
  from: '0x1111111111111111111111111111111111111111'
  at: 26347295
  reverts_with: Only managers can call this function
  says: that target checks the direct caller too
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aa3e82b4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A GSN-style forwarder relays a call only when ECDSA recovers the request''s from address, with
    no ERC-1271 path; the signer can still call the targets directly, which accept the same call from it, and an
    EIP-7702 delegation keeps working. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19).
    Refuter agreed. Reader''s correction: the author marked it confirmed with whose empty; under the whose rule
    it stays a candidate, with whose as an open question.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8873aa14e3921196c3c95b6a02bc4d40b660e7adee502312d8a19c4d5a3fdf78"
related: []
---

## What happens

This forwarder relays a call for an account, such as a vesting claim, when that account signed the request with ECDSA. An account that moves to real code can no longer sign here; an EIP-7702 delegation keeps working. It can still call the target itself.

## Evidence

- [execute](https://etherscan.io/address/0xaa3e82b4c4093b4ba13cb5714382c99adbf750ca#code) recovers the signer with ECDSA and requires it to equal the request's from address.
- A [real request relayed here](https://etherscan.io/tx/0x97812a8a12879e5a290d78060e7dd83095dd8400197a568fd07a2cb7ba97691c) reverts when replayed with real code at its signer, and passes with a delegation.

## Reviewer notes

### Mechanism

execute (lines 48-77) calls _verifySig (lines 124-140): the domain separator and type hash must be registered, the EIP-712 digest of the request is recovered with OpenZeppelin ECDSA (all gas forwarded to the precompile; a zero result reverts) and must equal req.from. The nonce is then bumped and req.to is called with req.from appended (ERC-2771), so the target treats req.from as the sender. Under EIP-8151 a req.from with real code recovers nothing and execute reverts. Two relayed transactions in the study window: 0x49606b49 (from 0xe5db...5d42, vest(5, 1e18) on a DssVest clone at 0xfc04...1399) and 0x97812a8a (from 0x0965...fba3, setCustomFee on a clone at 0xd27d...5d8e). Each signer's same call made directly (no forwarder, no signature) succeeds one block before its relayed transaction, while the same call from an unrelated address reverts with the target's sender check, so the targets accept the signer as a direct caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _verifySig has none (lines 124-140).
- Ruled out: breaks by itself: the replay under EIP-8151 alone passes; the recovery gets all gas.
- Ruled out: a key the forwarder trusts: it stores no signer; the recovered address is the request's own from.
- Ruled out: the 2,300-gas refund to req.from (line 73) runs only after the signature check, which already fails for a signer with real code.
- Ruled out: another signed step in the replayed transaction: the transaction calls this forwarder directly and its target checks no signature.

### Questions

- Whose money does this forwarder put at stake? It holds 0 ETH and its token holdings were not read; the funds a relayed call moves belong to the signers at the targets, which no check here establishes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
