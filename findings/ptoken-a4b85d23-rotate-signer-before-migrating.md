---
id: ptoken-a4b85d23-rotate-signer-before-migrating
format: 2
title: "OCP's gas relay stops if its trusted signer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  name: "PToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4b85d23238396051d554b1f8918e484ee9f08e2#code
  proxy_of: "0x70b2c1b8f364da3e721554be34b8988a0584d0c1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdc2c547f6b6a89f1d96d66d50fdcbd69979aee2a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another signer with setTrustedSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x70b2c1b8f364da3e721554be34b8988a0584d0c1"
  file: "PToken.sol"
  line: 2837
  has: "recover(signature) == gsnTrustedSigner"
  says: "a relayed call needs the trusted signer's ECDSA signature"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0x70b2c1b8f364da3e721554be34b8988a0584d0c1"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x70b2c1b8f364da3e721554be34b8988a0584d0c1"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signer
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  fn: "gsnTrustedSigner()(address)"
  is: "0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc"
  says: "the trusted signer"
  for: [what, evidence-2, notes]
- id: signer-key
  code: "0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc"
  is: "empty"
  says: "it is an account without code"
  for: [what, evidence-2, notes]
- id: signer-key-live
  nonce: "0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc"
  min: 27
  says: "it has sent transactions"
  for: [notes]
- id: signed
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  data: "0x83947ea000000000000000000000000000000000000000000000000000000000000000dd00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004123456780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cbe84bc81dfe1403800b58d97e35b9de490eb0952a09c7133a4ae6f5295171942f588ea5e37049eb5f6cca10d92aefa10ef7bc977a9426661a69840d034ab8f61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xd216153c06e857cd7f72665e0af1d7d82172f494"
  override:
    "0xa4b85d23238396051d554b1f8918e484ee9f08e2":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000000000000000000fb": "0x000000000000000000000000eb0a163a440a079c34275ba22e7760887fff6500"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b9aca00"
  says: "a relayed call signed by a test key is accepted (0) once that key is the trusted signer"
  for: [evidence-1, notes]
- id: signed-other
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  data: "0x83947ea000000000000000000000000000000000000000000000000000000000000000dd00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004123456780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cbe84bc81dfe1403800b58d97e35b9de490eb0952a09c7133a4ae6f5295171942f588ea5e37049eb5f6cca10d92aefa10ef7bc977a9426661a69840d034ab8f61c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xd216153c06e857cd7f72665e0af1d7d82172f494"
  is: "0x000000000000000000000000000000000000000000000000000000000000000b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call is refused (11) while it is not"
  for: [evidence-1, justification, notes]
- id: setter
  source: "0x70b2c1b8f364da3e721554be34b8988a0584d0c1"
  file: "PToken.sol"
  line: 2790
  has: "function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner"
  says: "setTrustedSigner is for the owner"
  for: [evidence-2, action, notes]
- id: replace
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  data: "0x56a1c70100000000000000000000000000000000000000000000000000000000000000bb"
  from: "0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc"
  is: "0x"
  says: "the owner names another signer by a direct call to setTrustedSigner"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  data: "0x56a1c70100000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: owner
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  fn: "owner()(address)"
  is: "0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc"
  says: "the owner"
  for: [evidence-2, notes]
- id: direct
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's own approve call needs no relay and no signature"
  for: [what, notes]
- id: hub
  call: "0xd216153c06e857cd7f72665e0af1d7d82172f494"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa4b85d23238396051d554b1f8918e484ee9f08e2"]
  is: 0
  says: "the relay hub holds no deposit for this token, so it relays nothing today"
  for: [what, notes]
- id: supply
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  fn: "totalSupply()(uint256)"
  is: "9723421921735886536"
  says: "the token's supply, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  fn: "symbol()(string)"
  is: "OCP"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xa4b85d23238396051d554b1f8918e484ee9f08e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000070b2c1b8f364da3e721554be34b8988a0584d0c1"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: acceptRelayedCall compares the recovered signer with gsnTrustedSigner (PToken.sol 2837); the owner (the signer's own account) can name another; direct calls need no signer; the hub holds no deposit."
  claims: "54d6d984bec612253153168f5f9cd0af574f0eb0fe054ce7e9257fd1a5c02f94"
related: []
---

## What happens

OCP lets a relay pay a holder's gas only when a trusted signer approved the call by ECDSA. If that signer's account takes real code, relayed calls are refused until the owner names another. An EIP-7702 delegation keeps working, and direct calls need no signer. The relay has no deposit now.

## Evidence

- acceptRelayedCall in [the code](https://etherscan.io/address/0x70b2c1b8f364da3e721554be34b8988a0584d0c1#code) accepts a call only when ECDSA recovers the trusted signer.
- [The token](https://etherscan.io/address/0xa4b85d23238396051d554b1f8918e484ee9f08e2) stores one signer, an account without code, and its owner can name another with setTrustedSigner.

## Reviewer notes

### Mechanism

The proxy runs 0x70b2c1b8f364da3e721554be34b8988a0584d0c1. acceptRelayedCall rebuilds the approved call, recovers its signer and compares it with gsnTrustedSigner (line 2837); any other result returns the refusal code 11. Under EIP-8151 a signer with real code recovers to nothing. setTrustedSigner (line 2790) is a direct call of the owner, here the same account. The relay only pays gas: transfers, approvals and redemptions are open to every holder directly.

### Checks

- eth_getCode at block 26,732,540: 1,581 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x70b2c1b8f364da3e721554be34b8988a0584d0c1
- EIP-1967 admin slot at block 26,732,540: 0xdc2c547f6b6a89f1d96d66d50fdcbd69979aee2a
- Sourcify for 0xa4b85d23238396051d554b1f8918e484ee9f08e2: verified, name AdminUpgradeabilityProxy
- Sourcify for 0x70b2c1b8f364da3e721554be34b8988a0584d0c1: verified, name PToken
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `ptoken-70b2c1b8-rotate-signer-before-migrating`; the signer and the owner below are this address's own.
- The call was signed with a key made for the test, once with the signer's slot set to that key and once as the contract stands.
- The relay hub is the Gas Station Network's 0xd216153c06e857cd7f72665e0af1d7d82172f494. Anyone can deposit for this token there, so the path is dormant and not closed.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
