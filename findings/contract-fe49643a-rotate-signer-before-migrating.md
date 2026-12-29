---
id: contract-fe49643a-rotate-signer-before-migrating
format: 2
title: "A game contract refuses signed messages if its signer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb#code
  proxy_of: "0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb67b1f3dde12e54bbd65a2358a806afb0410d627"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another signer with changeSigner before the current signer's account takes real code."
evidence_level: bytecode
checks:
- id: verify
  selector: "0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f"
  fn: "verifyMessage(string,bytes)"
  says: "the code has verifyMessage"
  for: [evidence-1, notes]
- id: signer
  storage: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  slot: "0x0"
  is: "0x0000000000000000000000018a85d77eb5360c3e97f54b1e8fbe1002455a60c5"
  says: "slot 0 holds the signer"
  for: [what, evidence-2, notes]
- id: signer-key
  code: "0x8a85d77eb5360c3e97f54b1e8fbe1002455a60c5"
  is: "empty"
  says: "the signer is an account without code"
  for: [what, evidence-2, notes]
- id: no-1271
  bytecode: "0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signed
  call: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  data: "0xf962a22a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f70712074657374206d6573736167650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004150029803ee25f734881be28eb4c56345243310b7e8678c74e3c3ff37e4c3c3f21b6f130a374e5392c034e6954e0a5e4143ab8c69f3cb0708daee7b138974aa3c1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x000000000000000000000001eb0a163a440a079c34275ba22e7760887fff6500"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a message signed by a test key is accepted once that key is the signer"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  data: "0xf962a22a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f70712074657374206d6573736167650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004150029803ee25f734881be28eb4c56345243310b7e8678c74e3c3ff37e4c3c3f21b6f130a374e5392c034e6954e0a5e4143ab8c69f3cb0708daee7b138974aa3c1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "invalid signature"
  says: "the same message is refused while it is not"
  for: [what, evidence-1, justification, notes]
- id: replace
  call: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  data: "0xaad2b72300000000000000000000000000000000000000000000000000000000000000bb"
  from: "0xb67b1f3dde12e54bbd65a2358a806afb0410d627"
  is: "0x"
  says: "the owner names another signer by a direct call to changeSigner"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  data: "0xaad2b72300000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: owner
  call: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  fn: "owner()(address)"
  is: "0xb67b1f3dde12e54bbd65a2358a806afb0410d627"
  says: "the owner"
  for: [evidence-2, notes]
- id: logic
  storage: "0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000057d7cb7887e4dd3cafd254fa1ffe593f64353f0f"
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
  note: "tools/verify_card.py, another model, from --prepare: verifyMessage compares a recovered signer with slot 0; the owner names another by changeSigner, nobody else can; slot names the cited code. Only the signer's own migration breaks it: INFORMATIONAL."
  claims: "b262c5d0a1827b494fa0ff8aba0d9b2f360e46f5832b1f23833e706dd918d30a"
related: []
---

## What happens

This contract accepts a message only when its stored signer signed it by ECDSA. If that signer's account takes real code, its messages are refused until the owner names another signer; an EIP-7702 delegation keeps working.

## Evidence

- verifyMessage in [the code](https://etherscan.io/address/0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f#code) accepts a test message when its signer is the stored one and refuses it otherwise.
- [The contract](https://etherscan.io/address/0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb) stores one signer, an account without code, and its owner can name another with changeSigner.

## Reviewer notes

### Mechanism

The proxy runs 0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f. verifyMessage recovers the message's signer and compares it with the one in slot 0. changeSigner is a direct call of the owner, 0xb67b1f3d, who can also upgrade the code. Under EIP-8151 a signer with real code recovers to nothing, so its messages are refused until the owner names another; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 225 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0xb67b1f3dde12e54bbd65a2358a806afb0410d627
- Sourcify and Etherscan for 0xfe49643a85f6de9ecc3d97132b7f6f63cac107fb: not verified
- Sourcify and Etherscan for 0x57d7cb7887e4dd3cafd254fa1ffe593f64353f0f: not verified
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `testdeployv-1-0-0-57d7cb78-rotate-signer-before-migrating`; the signer and the owner below are this address's own.
- The message was signed with a key made for the test, once with the signer's slot set to that key and once as the contract stands.
- The source of the implementation is published on Blockscout only, which didn't answer; this entry rests on the bytecode and the calls. The contract uses the same signer as four withdrawal contracts of the same game.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
