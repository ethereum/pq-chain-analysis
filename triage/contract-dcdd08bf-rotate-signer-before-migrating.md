---
id: contract-dcdd08bf-rotate-signer-before-migrating
format: 2
title: "Moonbeam bridge payouts are stuck if seven Wormhole guardians take real code"
status: candidate
severity: HIGH
justification: "If seven guardians' accounts take real code, users' payouts are stuck unless the live owner upgrades the bridge."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f#code
  proxy_of: "0xd1dc3517732c98502b5c1ba2389aca9e9016d89a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Upgrade the verifier, or authorize a new bridge on the landing contract, before Wormhole guardians take real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
unfixed: third-party
checks:
- id: impl
  storage: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d1dc3517732c98502b5c1ba2389aca9e9016d89a'
  says: 'the proxy runs this implementation'
  for:
  - what
- id: core
  call: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
  has: 'c0fd8bde'
  says: 'the implementation calls the core bridge parseAndVerifyVM selector'
  for:
  - what
  - evidence-1
- id: upgrade
  bytecode: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
  has: '4f1ef286'
  says: 'the implementation exposes the upgrade-and-call selector'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: admin-owner
  call: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  fn: owner()(address)
  is: '0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  says: 'the proxy owner can authorize an upgrade'
  for:
  - justification
  - evidence-2
  - upgradeable
  - admin
- id: no-setter
  selector: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
  fn: setWormhole(address)
  absent: true
  says: 'the implementation has no external Wormhole setter'
  for:
  - justification
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: landing
  call: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  fn: landing()(address)
  is: '0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  says: 'the bridge pays out through the landing contract 0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  for:
  - what
  - evidence-3
  - notes
- id: landing-auth
  call: '0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  fn: authorizedBridges(address)(bool)
  args: ['0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f']
  is: true
  says: 'the landing contract accepts payouts from this bridge'
  for:
  - what
  - notes
- id: landing-owner
  call: '0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  fn: owner()(address)
  is: '0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  says: 'the landing contract has the same owner as this bridge'
  for:
  - what
  - evidence-3
  - action
  - notes
- id: landing-withdraw
  call: '0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  data: '0x69328dec000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000006d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  from: '0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  is: '0x'
  says: 'the landing owner can withdraw its ETH with no Wormhole message'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: landing-withdraw-other
  call: '0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  data: '0x69328dec000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000006d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can withdraw it'
  for:
  - evidence-3
  - notes
- id: landing-new-bridge
  call: '0xa84b362290b0cfdb55e877dfc633284091e0b3f7'
  data: '0x5fe63b2b000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2'
  is: '0x'
  says: 'the landing owner can authorize another bridge'
  for:
  - justification
  - action
  - notes
- id: no-transfer
  bytecode: '0xd1dc3517732c98502b5c1ba2389aca9e9016d89a'
  has: 'a9059cbb'
  absent: true
  says: 'the implementation has no ERC-20 transfer selector'
  for:
  - notes
- id: payout-tx
  tx: '0x95ff1bc1b3a1aeb185dd7d96b80b66d4f1d00b44910349ba78c74e00da39905d'
  to: '0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f'
  ok: true
  says: 'a verified message was delivered through this bridge in block 25,293,754'
  for:
  - notes
- id: actor
  code: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
  is: delegation
  target: "0x69007702764179f14f51cdce752f4f775d74e139"
  says: "the owner of the bridge and the landing contract is a key with an EIP-7702 delegation, so it still sends transactions itself"
  for: [justification, action, notes]
- id: upgrade-runs
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  data: "0x4f1ef286000000000000000000000000d1dc3517732c98502b5c1ba2389aca9e9016d89a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6d116c3e43bc1bfd4eebe5c7bf043a342ea6bbb2"
  is: "0x"
  says: "an upgrade call from the owner goes through"
  for: [justification, action, notes]
- id: upgrade-refused
  call: "0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f"
  data: "0x4f1ef286000000000000000000000000d1dc3517732c98502b5c1ba2389aca9e9016d89a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [justification, action, notes]
---

## What happens

This bridge pays users who sent tokens from Moonbeam only with a verified Wormhole message. Once seven of the 19 guardians' accounts have real code, no message passes and users can't make a guardian vouch. The owner can upgrade this bridge or authorize another; users can't make it.

## Evidence

- [Proxy](https://etherscan.io/address/0xdcdd08bfb7b3b9381149a852ba5f69bd5d87676f#code) runs the [implementation](code/aadf469f4a9c51347888f217c2d042a71a90c4d01d8f2983e638a7572c41e2ba.sol).
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- Payouts leave through the [landing contract](https://etherscan.io/address/0xa84b362290b0cfdb55e877dfc633284091e0b3f7#code), whose owner, the same as this bridge's, can withdraw its funds with no message.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. Only an implementation upgrade could replace the Wormhole verifier inside this contract. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

No admin path in this contract moves funds. The implementation has five CALLs: the token bridge (0x9b2), the Wormhole core (0x146c), a token's transferFrom (0x19f5) and approve (0x1bc3), and the landing contract (0x1e60). Its one DELEGATECALL (0x20a3) is the owner's upgrade. The first four belong to the outgoing transfer, the fifth to a verified incoming message.

The money for payouts sits in the landing contract 0xa84b3622, in slot 6. Its owner, 0x6d116c3e, also owns this bridge; it can withdraw the landing's ETH and authorize another bridge there without a Wormhole message. Only the owner can end the stop, and users can't make it: impact funds-locked. The path has been used: a verified message was paid out in block 25,293,754.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): the landing owner's withdrawal is its own choice, no way out for users; its upgrade or a new authorized bridge is the update path. Rated like wormholebridge-4800c8d6.

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The landing owner's withdraw and setAuthorizedBridge return at the block; withdraw from another account reverts.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): quorum wording corrected; kept a candidate with the question below.
- 2026-12-21: #4222 (third reader): upgradeable answered (the implementation exposes upgradeToAndCall and its owner is live); a bytecode walk found no admin exit; kept a candidate with a narrower question.
- 2026-12-21: #4321 (fourth reader): the question is answered (no admin path here moves funds; the landing contract that pays has an owner withdrawal), so impact liveness; confirmed.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: the notes' impact follows the header; the owner and its upgrade are now read (#6034).
