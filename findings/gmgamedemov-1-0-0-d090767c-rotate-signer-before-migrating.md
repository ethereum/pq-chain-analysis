---
id: gmgamedemov-1-0-0-d090767c-rotate-signer-before-migrating
format: 2
title: "GmGameDemo withdrawals: replace the signer before its account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xd090767c90531da52784f588d3367afde47371e9"
  name: "GmGameDemoV_1_0_0"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd090767c90531da52784f588d3367afde47371e9#code
  proxy_of: "0x74943c67f571c43a6b1b85080ed67c4a729e1e34"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb4cc5da143911f88b2c99e5b5fa6a28cddaaa38f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another signer with changeSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x74943c67f571c43a6b1b85080ed67c4a729e1e34"
  file: "contracts/GmGameDemoV_1_0_0.sol"
  line: 140
  has: "ECDSA.recover("
  says: "verifyMessage recovers a signer with ECDSA"
  for: [what, evidence-1, justification, notes]
- id: match
  source: "0x74943c67f571c43a6b1b85080ed67c4a729e1e34"
  file: "contracts/GmGameDemoV_1_0_0.sol"
  line: 145
  has: ") == signer,"
  says: "the recovered address must be the signer kept in storage"
  for: [what, evidence-1, justification, notes]
- id: no-1271
  bytecode: "0x74943c67f571c43a6b1b85080ed67c4a729e1e34"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x74943c67f571c43a6b1b85080ed67c4a729e1e34"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signer
  storage: "0xd090767c90531da52784f588d3367afde47371e9"
  slot: "0x0"
  is: "0x0000000000000000000000018a85d77eb5360c3e97f54b1e8fbe1002455a60c5"
  says: "slot 0 holds the signer"
  for: [what, evidence-2, notes]
- id: signer-key
  code: "0x8a85d77eb5360c3e97f54b1e8fbe1002455a60c5"
  is: "empty"
  says: "the signer is an account without code"
  for: [what, evidence-2, notes]
- id: signed
  call: "0xd090767c90531da52784f588d3367afde47371e9"
  data: "0xf962a22a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f70712074657374206d6573736167650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004150029803ee25f734881be28eb4c56345243310b7e8678c74e3c3ff37e4c3c3f21b6f130a374e5392c034e6954e0a5e4143ab8c69f3cb0708daee7b138974aa3c1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xd090767c90531da52784f588d3367afde47371e9":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000000": "0x000000000000000000000001eb0a163a440a079c34275ba22e7760887fff6500"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a message signed by a test key is accepted once that key is the signer"
  for: [evidence-1, notes]
- id: signed-other
  call: "0xd090767c90531da52784f588d3367afde47371e9"
  data: "0xf962a22a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000f70712074657374206d6573736167650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004150029803ee25f734881be28eb4c56345243310b7e8678c74e3c3ff37e4c3c3f21b6f130a374e5392c034e6954e0a5e4143ab8c69f3cb0708daee7b138974aa3c1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "invalid signature"
  says: "the same message is refused while it is not"
  for: [evidence-1, justification, notes]
- id: setter
  source: "0x74943c67f571c43a6b1b85080ed67c4a729e1e34"
  file: "contracts/GmGameDemoV_1_0_0.sol"
  line: 51
  has: "function changeSigner"
  says: "changeSigner is for the owner"
  for: [evidence-2, action, notes]
- id: replace
  call: "0xd090767c90531da52784f588d3367afde47371e9"
  data: "0xaad2b72300000000000000000000000000000000000000000000000000000000000000bb"
  from: "0xb4cc5da143911f88b2c99e5b5fa6a28cddaaa38f"
  is: "0x"
  says: "the owner names another signer by a direct call to changeSigner"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xd090767c90531da52784f588d3367afde47371e9"
  data: "0xaad2b72300000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: owner
  call: "0xd090767c90531da52784f588d3367afde47371e9"
  fn: "owner()(address)"
  is: "0xb4cc5da143911f88b2c99e5b5fa6a28cddaaa38f"
  says: "the owner"
  for: [evidence-2, notes]
- id: logic
  storage: "0xd090767c90531da52784f588d3367afde47371e9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000074943c67f571c43a6b1b85080ed67c4a729e1e34"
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
  note: "tools/verify_card.py, another model, from --prepare: verifyMessage recovers a signer and compares it with the one in slot 0 (source lines, test message accepted/refused); the owner names another with changeSigner and nobody else can; value $0."
  claims: "2df0e9cb52b123a297feebba4a684186632d943dad7ff10a8f3fb8bd16e97dd1"
related: []
---

## What happens

This contract pays a token withdrawal only with a message its operator's signer signed by ECDSA. If that signer's account takes real code, its messages are refused until the owner names another signer; an EIP-7702 delegation keeps working.

## Evidence

- verifyMessage in [the code](https://etherscan.io/address/0x74943c67f571c43a6b1b85080ed67c4a729e1e34#code) accepts a message only when ECDSA recovers the stored signer.
- [The contract](https://etherscan.io/address/0xd090767c90531da52784f588d3367afde47371e9) stores one signer, an account without code, and its owner can name another with changeSigner.

## Reviewer notes

### Mechanism

The proxy runs 0x74943c67f571c43a6b1b85080ed67c4a729e1e34. GmGameDemo_WD sends the caller a token once verifyMessage accepts the message (line 118). verifyMessage recovers the message's signer (line 140) and requires it to be the stored one (line 145). changeSigner (line 51) is for the owner, 0xb4cc5da1, who can also upgrade the code. Under EIP-8151 a signer with real code recovers to nothing, so its messages are refused until the owner names another; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 225 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x74943c67f571c43a6b1b85080ed67c4a729e1e34
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0xb4cc5da143911f88b2c99e5b5fa6a28cddaaa38f
- the verified source of 0x74943c67f571c43a6b1b85080ed67c4a729e1e34 can upgrade: _authorizeUpgrade in GmGameDemoV_1_0_0 does not always revert
- Sourcify and Etherscan for 0xd090767c90531da52784f588d3367afde47371e9: not verified
- Etherscan for 0x74943c67f571c43a6b1b85080ed67c4a729e1e34: verified, name GmGameDemoV_1_0_0
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `gmgamedemov-1-0-0-74943c67-rotate-signer-before-migrating`; the signer and the owner below are this address's own.
- The message was signed with a key made for the test, once with the signer's slot set to that key and once as the contract stands.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
