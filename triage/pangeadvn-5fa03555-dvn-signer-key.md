---
id: pangeadvn-5fa03555-dvn-signer-key
format: 2
title: "PangeaDVN rests on one key that hundreds of token creators would have to drop"
status: candidate
severity: HIGH
justification: "Forged with one other verifier, it mints any of about 740 tokens; each creator would have to switch."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5fa03555f186e53a644405817e1beac894bd6562"
  name: "PangeaDVN"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5fa03555f186e53a644405817e1beac894bd6562#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 14324
  last:
impact: funds-loss
action: "Offer a verifier that checks post-quantum signatures, and tell every token creator how to switch to it."
evidence_level: executed
checks:
- id: "recover"
  source: "0x5fa03555f186e53a644405817e1beac894bd6562"
  file: "src/dvn/PangeaDVN.sol"
  line: 287
  has: "ECDSA.tryRecover(signed, signatures[i * 65:(i + 1) * 65]);"
  says: "each signature is recovered with ECDSA.tryRecover, which calls ecrecover"
  for: [what, evidence-1, justification, action, notes]
- id: "quorum"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  fn: "quorum()(uint8)"
  is: 1
  says: "one signature is enough"
  for: [what, evidence-1, notes]
- id: "signers"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  fn: "signers()(address[])"
  is: ["0xe6a37e6537506a9ab0ab5e58d4e457227a68f035"]
  says: "the one current signer"
  for: [what, notes]
- id: "forge"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  data: "0x83ff3a2f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000e0222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005101000000e8d4a51000000076d0000000000000000000000000bba5738b6da08d9997fc2dffa0d0c44f9acd36ea0000759500000000000000000000000035eb5b01165a2bc3cc9e4cf97033bded7d0b36ea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004196e2cd2e93fe83aab14c2aeeba88b7ed4deb2d40fbcfc666056c5e36aced30501a8f1fec7da1232c8848f3d1ea73f1ccbb6633009cd75f2bac4979663465bc741c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x5fa03555f186e53a644405817e1beac894bd6562": {"stateDiff": {"0xd98c9650ffaa98e104a51852e94ba89230483bdf0508cb9089ab6cb7ab3a4e7c": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "with a test key as signer, any account can have a made-up message approved"
  for: [what, evidence-1, justification, notes]
- id: "forge-refused"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  data: "0x83ff3a2f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000e0222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005101000000e8d4a51000000076d0000000000000000000000000bba5738b6da08d9997fc2dffa0d0c44f9acd36ea0000759500000000000000000000000035eb5b01165a2bc3cc9e4cf97033bded7d0b36ea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004196e2cd2e93fe83aab14c2aeeba88b7ed4deb2d40fbcfc666056c5e36aced30501a8f1fec7da1232c8848f3d1ea73f1ccbb6633009cd75f2bac4979663465bc741c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x42c8b573"
  says: "without that change of the signer the same call is refused"
  for: [what, evidence-1, justification, notes]
- id: "config-35eb"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000035eb5b01165a2bc3cc9e4cf97033bded7d0b36ea00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "the MIGRATE token, endpoint 30416: 0 verifiers required, 2 of 3 optional ones; this one is optional"
  for: [what, justification, notes, whose, evidence-2]
- id: "lib-35eb"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "messages from that endpoint come through the library that holds this configuration"
  for: [notes, evidence-2]
- id: "deliver-35eb"
  call: "0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076d0000000000000000000000000bba5738b6da08d9997fc2dffa0d0c44f9acd36ea000000000000000000000000000000000000000000000000000000e8d4a51000070707070707070707070707070707070707070707070707070707070707070700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000111111111111111111111111111111111111111100000000000f42400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered message mints for an account it names"
  for: [what, justification, notes, whose, evidence-2]
- id: "owner-token"
  call: "0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea"
  fn: "owner()(address)"
  is: "0xccb40788d52d6cd48705842bdec9cf87e9718bec"
  says: "the owner of MIGRATE, its creator"
  for: [justification, action, notes, evidence-3]
- id: "delegate-token"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea"]
  is: "0xf7052a4e38e241bc66bfae6eb27d10b2a42cacb4"
  says: "the launch factory controls the settings, and has no function that changes them later"
  for: [justification, action, notes, evidence-3]
- id: "takeover"
  call: "0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea"
  data: "0xca5eb5e1000000000000000000000000ccb40788d52d6cd48705842bdec9cf87e9718bec"
  from: "0xccb40788d52d6cd48705842bdec9cf87e9718bec"
  is: "0x"
  says: "the owner can take over the settings, and so choose other verifiers"
  for: [justification, action, notes, evidence-3]
- id: "takeover-other"
  call: "0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea"
  data: "0xca5eb5e1000000000000000000000000ccb40788d52d6cd48705842bdec9cf87e9718bec"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "the same call from another account is refused"
  for: [justification, action, notes, evidence-3]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: [pangeadvn-5fa03555-rotate-signer-before-migrating]
---

## What happens

PangeaDVN approves cross-chain messages on one ECDSA signature. About 740 launch tokens count it as one of the two approvals they need. A quantum attacker who forges it and one other verifier can mint any of these tokens.

## Evidence

- [_quorumSigned](https://etherscan.io/address/0x5fa03555f186e53a644405817e1beac894bd6562#code) recovers the signer with ECDSA, and verify is open to any account that holds one valid signature.
- [MIGRATE](https://etherscan.io/address/0x35eb5b01165a2bc3cc9e4cf97033bded7d0b36ea), one of these tokens, mints on a message that any two of its listed verifiers approve, this one among them.
- [MIGRATE's creator](https://etherscan.io/address/0xccb40788d52d6cd48705842bdec9cf87e9718bec) can take over the settings and choose other verifiers. Every other token needs its own creator to do the same.

## Reviewer notes

### Mechanism

_quorumSigned (line 281-294) recovers each signature with ECDSA and checks the signer list; quorum is 1 of 1 and the signer is 0xe6a37e65, which signs for both Pangea verifiers. verify is open to anyone. setSigners is admin-only and takes addresses, so a new signer is an ECDSA key too.

From BNB Chain, Solana and Base the tokens accept two of five verifiers (Horizen, LayerZero Labs, Canary, Twinstake, this one), and from Robinhood Chain two of three. The attacker can forge this one with Canary or Twinstake, which need one key each. The launch factories 0x1d583e6e (332 tokens), 0x42cbf0f8 (225) and 0xf7052a4e (173) control the settings but can't change them after launch.

Rated HIGH (exposure rubric; lead's answer on #5279, 2026-12-25): the fix needs hundreds of independent creators to act, each for its own token.

### Checks

- eth_getCode at block 26,700,000: 6,477 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x93620a4a7d45a770ff2e801eb84b03a7630ae8b6
- Sourcify for 0x5fa03555f186e53a644405817e1beac894bd6562: verified, name PangeaDVN
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Applications: the latest UlnConfigSet event per application and chain in LayerZero's two receive libraries that names this verifier, then the settings re-read at the block.
- setConfig was simulated without this verifier, from the controller and from another account.
- The tokens and their controllers were counted from UlnConfigSet and DelegateSet events in XATU; five to ten tokens' settings and owners were re-read on the node.
- value.usd is 0: tools/tokens.json has no price for these tokens.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for issue #5279.
