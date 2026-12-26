---
id: contract-d96a211b-rotate-signer-before-migrating
format: 2
title: Message verifier stops attesting if its signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  name: "ArmoreumCustomDVN"
  code: verified
  code_url: https://etherscan.io/address/0xd96a211b07e9d38d26ad4c3dbb8437182fa37946#code
  copies: 1
  upgradeable: 'no'
  admin: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Set a new attestation signer with setAttestationSigner before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 60015afa15611261575f516001600160a01b
  says: the code calls the ecrecover precompile (address 1) with all remaining gas and takes the recovered address
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 5b6005546001600160a01b039485169416840361127957
  says: the recovered address is compared with the address in storage slot 5; a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  slot: '0x5'
  is: '0x000000000000000000000000690090681bb5bdecd3fc06157dc4d9e1651efe31'
  says: slot 5, the attestation signer, holds the owner's address
  for:
  - action
  - evidence-2
  - what
- id: signer-get
  call: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  fn: attestationSigner()(address)
  is: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
  says: attestationSigner() returns the owner's address
  for:
  - evidence-1
- id: owner
  call: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  fn: owner()(address)
  is: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
  says: the owner is 0x6900...fe31
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - evidence-2
- id: owner-eoa
  code: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - what
- id: owner-live
  nonce: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
  is: 62
  says: the owner account has sent 62 transactions, so its key is in use
  for:
  - what
- id: setter
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 600580546001600160a01b0319811683179091556001600160a01b03167f9b92f19c74b1a682d33d2e052f81d6d713d6ce0f5f7d06b52151224913f8cf6c5f80a300
  says: setAttestationSigner writes a new address into slot 5 and emits the signer-changed event
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  fn: setAttestationSigner(address)
  says: the setter's selector is in the code
  for:
  - action
- id: onlyowner
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 5b5f546001600160a01b0316330361086057
  says: the access check used by the setters requires the caller to be the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opgate
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 600454905f9160018060a01b031633036112f057
  says: the attestation function requires the caller to be the operator in slot 4
  for:
  - what
- id: operator
  call: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  fn: operator()(address)
  is: '0x4beff2f7f49bb1cc34e8472c6d3ed66ec496af44'
  says: the operator is a contract 0x4bef...af44
  for:
  - notes
- id: routegate
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 5f52600a60205260405f20926113a0565b5f5260205260ff60405f20541615
  says: the attestation path reads an enabled flag for the packet's route from mapping slot 10
  for:
  - what
- id: forward
  bytecode: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  has: 604051630111a9b760e11b81
  says: after the signature check the code calls verify(bytes,bytes32,uint64) (selector 0x0223536e) on the receive
    library
  for:
  - what
- id: vtx
  tx: '0x38cad833f835566409cd10e8778c0a0639f0de75dba3d80d03e80f30818a4819'
  to: '0x4beff2f7f49bb1cc34e8472c6d3ed66ec496af44'
  ok: true
  says: a successful attestation submitted through the operator contract
  for:
  - evidence-3
- id: vlog
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0xb9bb43be1ebcd4055bb66734c9d16e718b2404216999bcd39f709ca6c0c96627'
  from: 26206000
  to: 26207000
  min: 1
  says: the verifier emitted its attestation-forwarded event, naming the signer, in that range
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  is: 0
  says: the verifier holds no ETH
  for:
  - notes
- id: deploy
  code: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  at: 26191070
  is: empty
  says: the verifier did not exist before block 26,191,071
  for:
  - notes
- id: n61
  nonce: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
  at: 26213506
  is: 61
  says: the owner had sent 61 transactions by block 26,213,506
  for:
  - notes
- id: n62
  nonce: '0x690090681bb5bdecd3fc06157dc4d9e1651efe31'
  at: 26213507
  is: 62
  says: the owner's 62nd and last transaction before the block is in block 26,213,507
  for:
  - notes
- id: r1
  storage: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  slot: '0x90b0b58eee1c9a6acd0f69fc098a76e4c665a3e0628e2bfa7baa7eb568020ba8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: route 1 of source chain 30416 is switched off (its flag in mapping slot 10 is 0)
  for:
  - what
- id: r2
  storage: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  slot: '0x25f4212590ce30c0aa1523f86d8a7cce82cbcb6995d560d7a4460102b4896c9f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: route 2 of source chain 30416 is switched off (its flag in mapping slot 10 is 0)
  for:
  - what
- id: r3
  storage: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  slot: '0x289c614b6ef34342998a9df7b2c1d926bcf96a64a10c8e302a38bd20759fb424'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: route 3 of source chain 30416 is switched off (its flag in mapping slot 10 is 0)
  for:
  - what
- id: r4
  storage: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  slot: '0x02c5fa966f4c54c8c0e26ef736c30a5f488d0698546cccee41a8cec741a9087d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: route 4 of source chain 30416 is switched off (its flag in mapping slot 10 is 0)
  for:
  - what
- id: l1
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26191071
  to: 26193070
  count: 0
  says: 'route-configuration events in blocks 26,191,071 to 26,193,070: 0'
  for:
  - what
- id: l2
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26193071
  to: 26195070
  count: 0
  says: 'route-configuration events in blocks 26,193,071 to 26,195,070: 0'
  for:
  - what
- id: l3
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26195071
  to: 26197070
  count: 0
  says: 'route-configuration events in blocks 26,195,071 to 26,197,070: 0'
  for:
  - what
- id: l4
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26197071
  to: 26199070
  count: 3
  says: 'route-configuration events in blocks 26,197,071 to 26,199,070: 3'
  for:
  - what
- id: l5
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26199071
  to: 26201070
  count: 0
  says: 'route-configuration events in blocks 26,199,071 to 26,201,070: 0'
  for:
  - what
- id: l6
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26201071
  to: 26203070
  count: 0
  says: 'route-configuration events in blocks 26,201,071 to 26,203,070: 0'
  for:
  - what
- id: l7
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26203071
  to: 26205070
  count: 1
  says: 'route-configuration events in blocks 26,203,071 to 26,205,070: 1'
  for:
  - what
- id: l8
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26205071
  to: 26207070
  count: 3
  says: 'route-configuration events in blocks 26,205,071 to 26,207,070: 3'
  for:
  - what
- id: l9
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26207071
  to: 26209070
  count: 0
  says: 'route-configuration events in blocks 26,207,071 to 26,209,070: 0'
  for:
  - what
- id: l10
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26209071
  to: 26211070
  count: 0
  says: 'route-configuration events in blocks 26,209,071 to 26,211,070: 0'
  for:
  - what
- id: l11
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26211071
  to: 26213070
  count: 3
  says: 'route-configuration events in blocks 26,211,071 to 26,213,070: 3'
  for:
  - what
- id: l12
  logs: '0xd96a211b07e9d38d26ad4c3dbb8437182fa37946'
  topic: '0x35816fbb221a93714067da2d19c88a89a015e707459d4a80a4779081849a49ac'
  from: 26213071
  to: 26215070
  count: 1
  says: 'route-configuration events in blocks 26,213,071 to 26,215,070: 1'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d96a211b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArmoreumCustomDVN (unverified): forwards messages only on attestations recovering to the owner-set
    signer; dormant (its four routes are off), only the owner can reopen. PQ-17 INFORMATIONAL candidate. Refuter
    agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ArmoreumCustomDVN (unverified): forwards messages only on attestations from the stored signer; dormant (all four routes off), only the owner can reopen or replace. Bytecode and storage checks; stays candidate. PQ-17 INFORMATIONAL."
  claims: "86598f2be22c5c7be27ce6fde24bf7ba83dc818acf77f30f1251a84ff4255a3c"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the attestation signer is the owner's code-less key, the owner-only setter and operator gate are checked, and the route flags and live attestation are read"
  claims: "403df037789a632f96765b5d5d2fc7bdcd83e4df248ab3259ce8bbcaa3cb5c65"
related: [armoreumcustomdvn-d96a211b-dvn-signer-key]
---

## What happens

This verifier forwards a message only with an attestation its stored signer, the owner's account, signs with ECDSA. If that account takes real code, attestations fail until the owner sets a new signer. The path is dormant: all four receive routes are switched off, and the owner can reopen them.

## Evidence

- The [contract code](https://etherscan.io/address/0xd96a211b07e9d38d26ad4c3dbb8437182fa37946#code) recovers the attester with ecrecover and reverts unless it is the stored signer.
- Only the [owner](https://etherscan.io/address/0x690090681bb5bdecd3fc06157dc4d9e1651efe31), which is also the signer, can replace the signer or reopen a route.
- Attestations were forwarded in real transactions, such as [this one](https://etherscan.io/tx/0x38cad833f835566409cd10e8778c0a0639f0de75dba3d80d03e80f30818a4819).

## Reviewer notes

### Mechanism

The operator-only function 0x35edc1a1 (caller must equal slot 4, the operator contract 0x4bef...af44) parses an 81-byte packet header, requires the destination chain id 30101, a receive library in slot 8 for the source chain, an enabled route flag in mapping slot 10 keyed by source chain and hash(sender, receiver), and confirmations at least slot 9. It builds an EIP-712 digest (domain ArmoreumCustomDVN), recovers the signer with OpenZeppelin-style ECDSA (ecrecover with all gas), and reverts unless it equals slot 5 (attestationSigner). It then calls verify(bytes,bytes32,uint64) on the receive library and marks the digest used. setAttestationSigner (0xf7e28652) writes slot 5 behind the owner check (slot 0 == caller); route flags are written by owner-only 0x59b49a63. Ownership is two-step; no transfer is pending.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the ecrecover call passes all remaining gas (GAS before STATICCALL), so the price change alone breaks nothing.
- Ruled out: ERC-1271: the code has no path that asks a signer with code; a signer that takes real code is refused.
- Ruled out: closed for good: the owner is a live account (62 transactions, no code) and can re-enable routes with 0x59b49a63, so the path is dormant, not closed.
- Ruled out: other routes: every route-configuration event from deployment (block 26,191,071) to the owner's last transaction (block 26,213,507) was read in 2,000-block windows: eleven events over four routes on source chain 30416, each last set to off; owner-only setters need a direct transaction from the owner, which sent none after block 26,213,507.
- Ruled out: dependent apps: the receiving app 0xb6644f...e732 lists another verifier (0x68bb...9eac) as its required one in the receive library at the block, so this verifier's attestations are not shown to be relied on today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
