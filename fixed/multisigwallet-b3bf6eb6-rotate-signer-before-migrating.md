---
id: multisigwallet-b3bf6eb6-rotate-signer-before-migrating
format: 2
title: Multisig signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; two signers and a guardian can replace the set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  name: MultisigWallet
  code: verified
  code_url: https://etherscan.io/address/0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6#code
  copies: 3
  family: 68b0530de3146bab7ce0ba40e0c727e5
  upgradeable: 'no'
value:
  usd: 3440
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace any signer or guardian key with setSignerSet before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  file: lib/multisig/src/MultisigWallet.sol
  lines:
  - 945
  - 946
  has: address signer = ecrecover(hash, uint8(signature.v), signature.r, signature.s);
  says: each signature is recovered with ecrecover and must be a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  file: lib/multisig/src/MultisigWallet.sol
  lines:
  - 137
  - 139
  has: _checkSignatures(txHash, signatures);
  says: executeTransaction checks the signatures before making the call
  for:
  - what
- id: rotate
  source: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  file: lib/multisig/src/MultisigWallet.sol
  lines:
  - 305
  - 317
  has: _setSignerSet(signers, threshold);
  says: setSignerSet installs new signers and guardians approved by the current signers and a guardian
  for:
  - action
  - justification
- id: guardian
  source: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  file: lib/multisig/src/MultisigWallet.sol
  lines:
  - 968
  - 969
  has: if (!signerSet.guardians.contains(signer)) {
  says: the guardian signature is recovered with ecrecover and must be a stored guardian
  for:
  - action
  - what
- id: signers
  call: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  fn: getSigners()(address[])
  is:
  - '0x6505aaadc80e1ebbaa26f1abf9e0eed83c3a2298'
  - '0xc58be29e4dd270967d5edca91c451e8aff7a8656'
  - '0xe5b265fd6a08c98580c07f2537051775c943061f'
  says: three signers are stored
  for:
  - justification
  - what
- id: threshold
  call: '0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6'
  fn: getThreshold()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b3bf6eb6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultisigWallet (verified): a call runs on 2 of its 3 stored signers'' ECDSA signatures (no ERC-1271),
    and setSignerSet replaces signers with 2 signer and 1 guardian signatures; none of the 3 signers or 2 guardians
    has code. Re-rated from LOW to INFORMATIONAL PQ-17; holds about 1.22 ETH and one token (whose open). The refuter
    agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer and guardian signatures go through ecrecover and must match the stored set, with no ERC-1271 path, and setSignerSet lets two signers plus a guardian rotate the set; this fits PQ-17 migration-notice at INFORMATIONAL, and the source and call checks all pass at the block."
  claims: "e015a98b9dbc67345700cb0976d3ee5e778ae58579ed43d2417f3f58ea500feb"
related: []
---

## What happens

This multisig wallet runs a call when two of its three stored signers sign it with ECDSA. A signer or guardian whose account moves to real code no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSignatures](https://etherscan.io/address/0xb3bf6eb65f0fbfe4c75665db5b60d0e1b81957f6#code) recovers each signature with ecrecover and requires it to be in the stored signer set.

## Reviewer notes

### Mechanism

executeTransaction and the batch and cross-chain variants call _checkSignatures (lines 929-951), which recovers threshold signatures with ecrecover, in ascending order, each in the stored signer set. setSignerSet (lines 305-322) replaces signers, threshold and guardians when the current signers meet the threshold and one stored guardian signs (_checkGuardianSignature, lines 963-972, also ecrecover). At the block: 3 signers, threshold 2, 2 guardians.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers or guardians with code: neither check has one (lines 929-972).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: an upgrade path: the wallet is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
