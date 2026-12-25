---
id: dvn-7cc59b50-mantle01-dvn-ecdsa-signers
format: 2
title: Mantle's first DVN confirms messages on three forgeable ECDSA keys
status: candidate
severity: MEDIUM
justification: Forging its three signer keys verifies fake packets; the fix is a new DVN deployment, not a setting.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9#code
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
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: each signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: committee
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/MultiSig.sol
  line: 95
  has: if (!signers[currentSigner]) return (false, Errors.SignerNotInCommittee);
  says: a recovered address must be in the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/MultiSig.sol
  line: 82
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly a quorum of 65-byte ECDSA signatures is taken
  for:
  - evidence-1
  - what
- id: quorum
  call: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  fn: quorum()(uint64)
  is: 3
  says: three signatures are needed
  for:
  - evidence-1
  - what
- id: size
  call: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  fn: signerSize()(uint64)
  is: 3
  says: the signer list has three addresses
  for:
  - what
- id: setsigner
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/DVN.sol
  line: 99
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: the signer list changes only by the contract calling itself, through execute with quorum signatures
  for:
  - action
  - justification
- id: exec-gate
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute needs the admin role
  for:
  - what
- id: exec-sig
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/DVN.sol
  line: 188
  has: (bool sigsValid, ) = verifySignatures(hash, param.signatures);
  says: each instruction must carry valid quorum signatures
  for:
  - what
- id: exec-call
  source: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  file: contracts/uln/dvn/DVN.sol
  line: 205
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: a signed instruction calls any target with any data
  for:
  - what
- id: no-upgrade
  selector: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: no-upgrade-call
  selector: '0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9'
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
the packet. Forging the three keys from their public signatures confirms any fake packet, and the receive library
then stores it as verified for the application to deliver.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9#code) recovers each
  signature of the quorum with ECDSA and requires every signer to be in the stored set.
- `quorumChangeAdmin` in the [verified source](https://etherscan.io/address/0x7cc59b5062a8291804a21a2a793c6ce9ea2f0eb9#code)
  grants admin rights on signer signatures alone.

## Reviewer notes

### Mechanism

execute (DVN.sol 171-215, ADMIN_ROLE only) hashes each instruction (vid, target, expiration, callData) and calls
verifySignatures (MultiSig.sol 81-99): exactly quorum x 65 bytes, each slice recovered with ECDSA.tryRecover over
the eth-signed hash, signers ascending, each in the signers mapping. It then calls the target with callData, in
practice ReceiveUln302.verify, which records this DVN as having verified the packet (ReceiveUlnBase.sol 44);
commitVerification passes the payload hash to the endpoint once the receiver's config is satisfied
(ReceiveUlnBase.sol 59-61, 90-120). quorumChangeAdmin (DVN.sol 132-155) checks only the
quorum signatures, then grants ADMIN_ROLE to the address in callData. setSigner/setQuorum are onlySelf, reached only via execute.
At the block: quorum 3, signerSize 3.

### Checks

- Header facts: this address alone, at block 26,700,000; not a proxy, no upgrade selectors.
- Ruled out: another signature scheme: verifySignatures only recovers with ECDSA.tryRecover; a signer with code
  never counts.
- Open question: which routes require this DVN. Its fee balance is 0 and its nonce is 1 at the block, so recent
  calls are not shown by state alone; Mantle's own routes are the expected users (its sibling Mantle02 and the
  already-carded third Mantle DVN run the same roles), but no route config was read.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.

