---
id: dvn-dd907f5a-mantle02-dvn-ecdsa-signers
format: 2
title: Mantle's second DVN confirms messages on two forgeable ECDSA keys
status: candidate
severity: MEDIUM
justification: Forging its two signer keys verifies fake packets; the fix is a new DVN deployment.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdd907f5af01a829cd65c99a132e8720d3e990d02"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdd907f5af01a829cd65c99a132e8720d3e990d02#code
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
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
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
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: a recovered address must be in the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly a quorum of 65-byte ECDSA signatures is taken
  for:
  - evidence-1
  - what
- id: quorum
  call: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  fn: quorum()(uint64)
  is: 2
  says: two signatures are needed
  for:
  - evidence-1
  - what
- id: size
  call: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  fn: signerSize()(uint64)
  is: 2
  says: the signer list has two addresses
  for:
  - what
- id: setsigner
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: the signer list changes only by the contract calling itself, through execute with quorum signatures
  for:
  - action
  - justification
- id: exec-gate
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute needs the admin role
  for:
  - what
- id: exec-sig
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  file: contracts/uln/dvn/DVN.sol
  line: 193
  has: (bool sigsValid, ) = verifySignatures(hash, param.signatures);
  says: each instruction must carry valid quorum signatures
  for:
  - what
- id: exec-call
  source: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: a signed instruction calls any target with any data
  for:
  - what
- id: no-upgrade
  selector: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: no-upgrade-call
  selector: '0xdd907f5af01a829cd65c99a132e8720d3e990d02'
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

This verifier confirms LayerZero messages for the routes that require it when both of its 2 ECDSA signers sign the
packet. Forging the two keys from their public signatures confirms any fake packet, and the receive library then
stores it as verified for the application to deliver.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xdd907f5af01a829cd65c99a132e8720d3e990d02#code) recovers each signature of the quorum with ECDSA
  and requires every signer to be in the stored set.
- `quorumChangeAdmin` in the [verified source](https://etherscan.io/address/0xdd907f5af01a829cd65c99a132e8720d3e990d02#code) grants admin rights on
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
At the block: quorum 2, signerSize 2.

### Checks

- Header facts: this address alone, at block 26,700,000; not a proxy, no upgrade selectors.
- Ruled out: another signature scheme: verifySignatures only recovers with ECDSA.tryRecover; a signer with code
  never counts.
- Open question: which routes require this DVN. Its fee balance is 0 and its nonce is 1 at the block, so recent
  calls are not shown by state alone; Mantle's own routes are the expected users (its siblings Mantle01 and the
  already-carded third Mantle DVN run the same roles), but no route config was read.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
