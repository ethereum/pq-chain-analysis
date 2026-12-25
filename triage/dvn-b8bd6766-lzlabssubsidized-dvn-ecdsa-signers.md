---
id: dvn-b8bd6766-lzlabssubsidized-dvn-ecdsa-signers
format: 2
title: LayerZero's subsidized DVN confirms messages on three forgeable ECDSA keys
status: candidate
severity: MEDIUM
justification: Forging its three signer keys verifies fake packets; the fix is a new DVN deployment.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb8bd676678983d5c6d834a99bf12a902bcfe5eee"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb8bd676678983d5c6d834a99bf12a902bcfe5eee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a DVN that verifies post-quantum signatures and point the routes that require this one at it.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: committee
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: a recovered address must be in the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly a quorum of 65-byte ECDSA signatures is taken
  for:
  - evidence-1
  - what
- id: quorum
  call: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  fn: quorum()(uint64)
  is: 3
  says: three signatures are needed
  for:
  - evidence-1
  - what
- id: size
  call: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  fn: signerSize()(uint64)
  is: 3
  says: the signer list has three addresses
  for:
  - what
- id: setsigner
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: the signer list changes only by the contract calling itself, through execute with quorum signatures
  for:
  - action
  - justification
- id: exec-gate
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute needs the admin role
  for:
  - what
- id: exec-sig
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/DVN.sol
  line: 193
  has: (bool sigsValid, ) = verifySignatures(hash, param.signatures);
  says: each instruction must carry valid quorum signatures
  for:
  - what
- id: exec-call
  source: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: a signed instruction calls any target with any data
  for:
  - what
- id: no-upgrade
  selector: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: no-upgrade-call
  selector: '0xb8bd676678983d5c6d834a99bf12a902bcfe5eee'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - justification
sources:
- who: "skylenet"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This verifier confirms LayerZero messages for the routes that require it when all 3 of its 3 ECDSA signers sign
the packet. It is the subsidized verifier LayerZero lists for default-route coverage, so forged keys would
confirm packets for the routes still on it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xb8bd676678983d5c6d834a99bf12a902bcfe5eee#code) recovers each signature of the quorum with ECDSA
  and requires every signer to be in the stored set.
- `quorumChangeAdmin` in the [verified source](https://etherscan.io/address/0xb8bd676678983d5c6d834a99bf12a902bcfe5eee#code) grants admin rights on
  signer signatures alone.

## Reviewer notes

### Mechanism

execute (DVN.sol 176-215, ADMIN_ROLE only) hashes each instruction and calls verifySignatures
(MultiSig.sol 93-114): exactly quorum x 65 bytes, each slice recovered with ECDSA.tryRecover over the eth-signed
hash, signers ascending, each in the signer set. It then calls the target with callData, in practice
ReceiveUln302.verify, which records this DVN as having verified the packet (ReceiveUlnBase.sol 44);
commitVerification passes the payload hash to the endpoint once the receiver's config is satisfied
(ReceiveUlnBase.sol 59-61, 90-120). quorumChangeAdmin (DVN.sol 137-160) checks only the
quorum signatures, then grants ADMIN_ROLE to the address in callData. setSigner/setQuorum are onlySelf, reached only via execute.
At the block: quorum 3, signerSize 3.

### Checks

- Header facts: this address alone, at block 26,700,000; not a proxy, no upgrade selectors.
- Ruled out: another signature scheme: verifySignatures only recovers with ECDSA.tryRecover; a signer with code
  never counts.
- Open question: which routes require this DVN. Its fee balance is 0 and its nonce is 1 at the block, so recent
  calls are not shown by state alone; LayerZero's subsidized default coverage for newer pathways is the expected
  use, but no route config was read.


### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
