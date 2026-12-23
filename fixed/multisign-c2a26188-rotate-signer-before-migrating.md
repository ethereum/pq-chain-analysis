---
id: multisign-c2a26188-rotate-signer-before-migrating
format: 2
title: Ripple multisig signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a signer that moves to real code; two other signers can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  name: MultiSign
  project: ripple
  label: 'deployed by Ripple: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac#code
  copies: 5
  family: af3852b157f56e7887d2b5ececc8809c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key through execute and setSigners before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: src/main/contracts/eth/MultiSign.sol
  lines:
  - 173
  - 175
  has: address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ECDSA and must be a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: weights
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: src/main/contracts/eth/MultiSign.sol
  line: 179
  has: require(signatureWeights >= quorum
  says: the signers' weights must reach the quorum
  for:
  - evidence-1
  - what
- id: quorum
  call: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  fn: quorum()(uint256)
  is: '2'
  says: the quorum is 2 at the block
  for:
  - what
- id: zero
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns zero is an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: rotate
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: src/main/contracts/eth/MultiSign.sol
  lines:
  - 137
  - 141
  has: setSigners_(_signers, _weights, _quorum);
  says: setSigners installs a new signer set, weights and quorum
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfonly
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: src/main/contracts/eth/MultiSign.sol
  line: 138
  has: require(msg.sender == address(this)
  says: only the multisig itself, through execute, can call setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotation-tx
  tx: '0xe38b0b0016faa33a3973fea661f9a4faf70c0c1c6fbc8f1e239bdc90f6d7519b'
  to: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  ok: true
  says: an execute call to the multisig succeeded
  for:
  - action
  - evidence-3
- id: rotation-log
  logs: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  topic: '0xe2c7cc05d6a250c8fb4d739ae5f31172a68a7d6c959f49711fee51c7099c8015'
  from: 24392279
  to: 24392279
  count: 1
  says: the multisig emitted SignersChanged in that block
  for:
  - evidence-3
- id: team
  source: '0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac'
  file: src/main/contracts/eth/MultiSign.sol
  line: 11
  has: bugs@ripple.com
  says: the verified source names Ripple as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c2a26188, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ripple MultiSign: ECDSA signatures from 32 weight-1 signers with a quorum of 2, no ERC-1271;
    only a quorum-signed execute calling setSigners replaces signers (done once, tx 0xe38b0b00). PQ-17 notice, INFORMATIONAL
    from LOW. Holds nothing; what it controls through execute is not established. Team ripple from the verified
    source''s security contact, with a source check. Refuter agrees. The family''s failing replay belongs to the
    copy 0xf8a1c5c0, which already has its cards.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute needs a quorum of 2 ECDSA signers, setSigners only through execute (tx 0xe38b0b00); security contact names ripple"
  claims: "f9011055c55aa114dbe02f5e87fbe5215ea4c7756036a6e68e6e05e26e1ed99d"
related: []
---

## What happens

This multisig calls out only when signers sign with ECDSA and their weights reach the quorum, 2 at the block. A signer whose account takes real code no longer recovers and its signature reverts the call; an EIP-7702 delegation keeps working. Signers reaching the quorum can replace the signer set.

## Evidence

- [execute](https://etherscan.io/address/0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac#code) recovers each signature with ECDSA, requires a listed signer and adds weights up to the quorum.
- [setSigners](https://etherscan.io/address/0xc2a26188e4d7521960c2ddd31947afa9b2fdd8ac#code) can be called only by the multisig itself, so through execute with the quorum's signatures.
- In [this transaction](https://etherscan.io/tx/0xe38b0b0016faa33a3973fea661f9a4faf70c0c1c6fbc8f1e239bdc90f6d7519b) the signers replaced the signer set through execute.

## Reviewer notes

### Mechanism

execute (MultiSign.sol, lines 148-190) builds an EIP-712 digest over destination, data, nonce, executor and gasLimit, recovers every (v, r, s) with OpenZeppelin ECDSA.recover (line 173), requires each recovered address to be a listed signer in ascending order, sums their weights and requires the sum to reach quorum (line 179), then calls the destination with the signed gas limit. ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol lines 148-150, 173), so under EIP-8151 a signature of a signer whose account holds real code reverts the whole execute; the other signers can still execute without it. setSigners (lines 137-141) requires msg.sender to be the contract itself, so a new signer set is installed by an execute call that targets the multisig with setSigners calldata; transaction 0xe38b0b00 at block 24,392,279 did that with two signatures and emitted SignersChanged. At the block the quorum is 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for signers with code: execute has none (lines 169-179); it only recovers with ECDSA.
- Ruled out: a direct path without signatures: execute requires the quorum's signatures from any sender, and setSigners accepts only calls from the contract itself (line 138).
- Ruled out: breaks by itself: this address's own transaction 0xe38b0b00 used 488,303 of its 614,021 gas limit, and the code forwards all gas to the recovery. The family's replay 0x073b80f6 that fails under EIP-8151 alone (out of gas) is a transaction to the copy 0xf8a1c5c010c4028123fcbe75391f588b74e69b83, not to this address; it belongs to that copy's own card.
- Ruled out: what the multisig controls: it holds no ETH and has no role on RLUSD (hasRole false for minter, burner, pauser, clawbacker, upgrader and admin at the block); which contract it calls today is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
