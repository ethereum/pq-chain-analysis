---
id: dvn-6eb659ad-blockaidsentinel-dvn-ecdsa-signers
format: 2
title: "LayerZero verifier confirms messages on two ECDSA keys that can be forged"
status: confirmed
severity: MEDIUM
justification: "Two forged keys approve any message; its users can drop it, but no post-quantum verifier exists to switch to."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6eb659ad218d42917e9184e9e562e5970651fcc9"
  name: "DVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6eb659ad218d42917e9184e9e562e5970651fcc9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a verifier that checks post-quantum signatures, and have the applications that use this one switch to it."
evidence_level: onchain
checks:
- id: ecdsa
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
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
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  file: contracts/uln/dvn/MultiSig.sol
  line: 108
  has: if (!isSigner(currentSigner)) return (false, Errors.SignerNotInCommittee);
  says: a recovered address must be in the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  file: contracts/uln/dvn/MultiSig.sol
  line: 94
  has: if (_signatures.length != uint256(quorum) * 65) {
  says: exactly a quorum of 65-byte ECDSA signatures is taken
  for:
  - evidence-1
  - what
- id: quorum
  call: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  fn: quorum()(uint64)
  is: 2
  says: two signatures are needed
  for:
  - evidence-1
  - what
- id: size
  call: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  fn: signerSize()(uint64)
  is: 2
  says: the signer list has two addresses
  for:
  - what
- id: setsigner
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  file: contracts/uln/dvn/DVN.sol
  line: 104
  has: function setSigner(address _signer, bool _active) external onlySelf {
  says: the signer list changes only by the contract calling itself, through execute with quorum signatures
  for:
  - action
  - justification
- id: exec-gate
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {
  says: execute needs the admin role
  for:
  - what
- id: exec-sig
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  file: contracts/uln/dvn/DVN.sol
  line: 193
  has: (bool sigsValid, ) = verifySignatures(hash, param.signatures);
  says: each instruction must carry valid quorum signatures
  for:
  - what
- id: exec-call
  source: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  file: contracts/uln/dvn/DVN.sol
  line: 210
  has: (bool success, bytes memory rtnData) = param.target.call(param.callData);
  says: a signed instruction calls any target with any data
  for:
  - what
- id: no-upgrade
  selector: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: no-upgrade-call
  selector: '0x6eb659ad218d42917e9184e9e562e5970651fcc9'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - justification
- id: "config-0258"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000258782692f1985e7daaf8ab5602034cfca26c90000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000006eb659ad218d42917e9184e9e562e5970651fcc90000000000000000000000000000000000000000000000000000000000000000"
  says: "the receive configuration of the message counter for endpoint 30110: 2 verifiers required, this one among them, none optional"
  for: [what, evidence-2, justification, notes]
- id: "lib-0258"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0258782692f1985e7daaf8ab5602034cfca26c90", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "its messages come through the library that holds this configuration"
  for: [evidence-2, notes]
- id: "delegate-0258"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x0258782692f1985e7daaf8ab5602034cfca26c90"]
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  says: "the account that can change this configuration"
  for: [evidence-3, justification]
- id: "drop-0258"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000258782692f1985e7daaf8ab5602034cfca26c90000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  is: "0x"
  says: "that account can set a configuration without this verifier"
  for: [evidence-3, justification, action]
- id: "drop-other-0258"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000258782692f1985e7daaf8ab5602034cfca26c90000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc4c52593"
  says: "the same call from another account is refused"
  for: [evidence-3, justification]
- id: "counter"
  call: "0x0258782692f1985e7daaf8ab5602034cfca26c90"
  fn: "owner()(address)"
  is: "0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346"
  says: "the counter is owned by the account that controls its configuration"
  for: [evidence-3]
- id: "counts"
  source: "0x0258782692f1985e7daaf8ab5602034cfca26c90"
  file: "contracts/oapp/examples/OmniCounterAbstract.sol"
  line: 160
  has: "count++;"
  says: "a received message raises the count"
  for: [what, notes]
- id: signer-1
  call: "0x6eb659ad218d42917e9184e9e562e5970651fcc9"
  fn: "isSigner(address)(bool)"
  args: ["0x10ac43df4d118c283dd1fdd06224b39952aadf71"]
  is: true
  says: "one of the two signers"
  for: [what, notes]
- id: signer-2
  call: "0x6eb659ad218d42917e9184e9e562e5970651fcc9"
  fn: "isSigner(address)(bool)"
  args: ["0xbce7e3c5a26aae32570ec8fdff5293d03df1546d"]
  is: true
  says: "the other signer"
  for: [what, notes]
- id: signer-1-nonce
  nonce: "0x10ac43df4d118c283dd1fdd06224b39952aadf71"
  is: 0
  says: "that account has sent no transaction by the block"
  for: [notes]
- id: signer-2-nonce
  nonce: "0xbce7e3c5a26aae32570ec8fdff5293d03df1546d"
  is: 0
  says: "nor has that one"
  for: [notes]
- id: config-30101
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000258782692f1985e7daaf8ab5602034cfca26c900000000000000000000000000000000000000000000000000000000000007595"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000006eb659ad218d42917e9184e9e562e5970651fcc90000000000000000000000000000000000000000000000000000000000000000"
  says: "the message counter's configuration for endpoint 30101 (Ethereum itself) requires the same two verifiers"
  for: [notes]
sources:
- who: "skylenet"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read here: OmniCounter is the only application whose settings name it, with LayerZero Labs; it holds no token and only counts messages; its owner's setConfig drops this verifier, others are refused."
  claims: "86734c6c73bb1b7c7aa1bb154be1f16f18a247217f5f8945df5d835411a81933"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows by design (immutable verifier; its readers' owners must switch, nothing to switch to); the justification leans on no balance or use, and all 18 checks pass at 26,700,000."
  claims: "83f5cb1b71ff424251dcae4df752dca5ba010b00d93ef5da0ee66fbef7e26f1f"
related: []
---

## What happens

This LayerZero verifier approves messages when its two ECDSA signers sign. A message counter requires it together with LayerZero Labs' verifier. A quantum attacker who recovers both keys can approve a false message in this verifier's name, for any application that relies on it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x6eb659ad218d42917e9184e9e562e5970651fcc9#code) recovers two signatures with ECDSA and requires each signer to be in the stored set.
- [The message counter](https://etherscan.io/address/0x0258782692f1985e7daaf8ab5602034cfca26c90) requires it for messages from endpoint 30110, together with one other verifier.
- [The counter's owner](https://etherscan.io/address/0x39f86ecef62c5bce23428d6b7c7050d9ecb0e346) can drop this verifier with one setConfig call.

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

OmniCounter (0x02587826) requires it and LayerZero Labs (0x589dedbd) for endpoints 30110 (config-0258) and 30101 (config-30101). The signers are 0x10ac43df and 0xbce7e3c5; neither has sent a transaction by the block. Rated MEDIUM (exposure rubric, step 3; the census ruling on #5863, 2026-12-27): a verifier is rated by design, since any application can require it with one setting. The counter's owner can drop it by a setter call, but there is no post-quantum verifier to switch to yet.

### Checks

- Header facts: this address alone, at block 26,700,000; not a proxy, no upgrade selectors.
- Ruled out: another signature scheme: verifySignatures only recovers with ECDSA.tryRecover; a signer with code
  never counts.
- Applications found from the UlnConfigSet and DefaultUlnConfigsSet events of LayerZero's receive libraries, then re-read at the block.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: corrected and confirmed for issue #5270: the one application that requires it is a test counter; MEDIUM to LOW, and impact to liveness.
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on its one application being a test counter, and use never changes a rating.
