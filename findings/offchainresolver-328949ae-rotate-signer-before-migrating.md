---
id: offchainresolver-328949ae-rotate-signer-before-migrating
format: 2
title: Offchain ENS resolver stops resolving if its gateway signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the gateway key moves to real code; the owner can add a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x328949aef38c8643b73d10038142058844f60f0b'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x328949aef38c8643b73d10038142058844f60f0b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42ac444795f01e747d581b5370f8f394cbe8da3c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new gateway signing key with setSigners, and sign with it, before the current signer's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x328949aef38c8643b73d10038142058844f60f0b'
  file: squad.sol
  line: 63
  has: address signer = ECDSA.recover(
  says: the gateway response's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x328949aef38c8643b73d10038142058844f60f0b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: allow
  source: '0x328949aef38c8643b73d10038142058844f60f0b'
  file: squad.sol
  line: 183
  has: 'require(signers[signer], "SignatureVerifier: Invalid sigature");'
  says: resolveWithProof accepts the answer only if the recovered signer is on the stored list
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x328949aef38c8643b73d10038142058844f60f0b'
  file: squad.sol
  lines:
  - 205
  - 208
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: the owner can add keys to the signer list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x328949aef38c8643b73d10038142058844f60f0b'
  fn: owner()(address)
  args: []
  is: '0x42ac444795f01e747d581b5370f8f394cbe8da3c'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x42ac444795f01e747d581b5370f8f394cbe8da3c'
  min: 163
  says: 'the owner account has sent 163 transactions: a live key'
  for:
  - action
  - justification
- id: signer
  call: '0x328949aef38c8643b73d10038142058844f60f0b'
  fn: signers(address)(bool)
  args:
  - '0xdd8b52a7c3653994b6ae00d38f14ec2b6f8bebfb'
  is: true
  says: the gateway key is on the signer list at the block
  for:
  - action
- id: signer-code
  code: '0xdd8b52a7c3653994b6ae00d38f14ec2b6f8bebfb'
  is: empty
  says: the gateway key has no code at the block
  for:
  - notes
- id: url
  call: '0x328949aef38c8643b73d10038142058844f60f0b'
  fn: url()(string)
  args: []
  is: https://ens.squads.id/api/ccip/{sender}/{data}.json
  says: the resolver points clients to an off-chain gateway
  for:
  - what
- id: settx
  tx: '0x1c1556a1caad1057b463aa89e66fd65cc54e254acbfcf7598549a9cfb9e34e09'
  to: '0x328949aef38c8643b73d10038142058844f60f0b'
  ok: true
  says: the owner's setSigners transaction succeeded
  for:
  - evidence-2
- id: newsigners
  logs: '0x328949aef38c8643b73d10038142058844f60f0b'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 24202542
  to: 24204541
  count: 1
  has: dd8b52a7c3653994b6ae00d38f14ec2b6f8bebfb
  says: NewSigners after deployment lists the gateway key
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-328949ae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice): the ENS offchain resolver accepts gateway answers only
    from listed ECDSA keys; the live owner can add a new key with setSigners (no removal exists). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: resolveWithProof requires signers[ECDSA.recover] (squad.sol:183); owner-only setSigners (205) adds keys, and the owner's tx 0x1c1556a1 added the gateway key. No ERC-1271 path, pause flag or other bypass."
  claims: "b6084f3f991fe20e2db64ca1a52cb449ec6ada4bb931f4146db0b61f19ec2091"
related: []
---

## What happens

This ENS resolver accepts an off-chain gateway's answer only when a key on its stored signer list signed it with ECDSA. If that key's account moves to real code, the answers stop counting; an EIP-7702 delegation keeps working. The owner can add keys.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x328949aef38c8643b73d10038142058844f60f0b#code) recovers the gateway's signature with ECDSA and requires the signer to be on the stored list.
- [setSigners](https://etherscan.io/address/0x328949aef38c8643b73d10038142058844f60f0b#code) lets the owner add keys to the list; [the owner added the gateway key](https://etherscan.io/tx/0x1c1556a1caad1057b463aa89e66fd65cc54e254acbfcf7598549a9cfb9e34e09).

## Reviewer notes

### Mechanism

resolve reverts with OffchainLookup pointing clients to the gateway URL stored in url (ens.squads.id). Clients call resolveWithProof (a view function) with the gateway's response; SignatureVerifier.verify (lines 51-72) recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile forwarding all gas, and checks expiry; line 183 requires signers[signer]. No ERC-1271 path exists. setSigners (lines 205-210, onlyOwner) only adds keys; nothing removes one. initialize is closed: the constructor disables initializers (Initializable slot reads max uint64), so url and the signer list were set through setURL and setSigners by the owner. The owner 0x42ac...da3c is an EOA with an EIP-7702 delegation and 163 transactions; onlyOwner checks msg.sender, which EIP-8151 does not touch. The listed key 0xdd8b...befb has no code and has sent no transaction (a gateway signing key).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unused implementation: the constructor disables initializers, but this address is used on its own: url is set and the owner added a signer in tx 0x1c1556a1 at block 24,202,700 (NewSigners log).
- Ruled out: ERC-1271 for a signer with code: SignatureVerifier.verify and resolveWithProof have none (lines 51-72, 175-185).
- Ruled out: fixed gas: ECDSA.recover uses Solidity's ecrecover (ECDSA.sol line 148), which forwards all gas.
- Ruled out: funds: the contract holds no ETH and moves no value; resolveWithProof is a view function, so the impact is liveness of name resolution.
- Ruled out: other listed keys: only the NewSigners log in blocks 24,202,542 to 24,204,541 was read; later setSigners calls could have added more keys. Which ENS names use this resolver was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
