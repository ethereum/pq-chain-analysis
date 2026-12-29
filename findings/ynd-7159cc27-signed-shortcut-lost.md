---
id: ynd-7159cc27-signed-shortcut-lost
format: 2
title: "YND holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  name: "YND"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7159cc276d7d17ab4b3beb19959e1f39368a45ba#code
  proxy_of: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xacb583326c0018eb176c9229d2726b10c6edbddb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell holders that permit stops once their account takes real code; a direct approve call keeps working."
evidence_level: source
checks:
- id: permit-body
  source: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 49
  has: "permit"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 66
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol"
  line: 67
  has: "if (signer != owner) {"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol"
  line: 150
  has: "approve"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x6770f0c1757ec7bb940b0e417ce16536fafe7c74"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c75a39fba35d172ded2fb42b093a1a7f040316bd6729d0749d0db48a70d60051b416bf416781b0552f8f54f65a509b1835179b56bb7555382abcd3add15c0d9b9"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cbb4092b9b8a1bebb9e3f22dabaa794be90c002b8035994fb03c7259273d9abce3b2bb111af89dcf06e4f95f366e753124b07d681f7844d4652ceccc057a938ab"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  fn: "totalSupply()(uint256)"
  is: "1000000000000000000000000000"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  fn: "symbol()(string)"
  is: "YND"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0x7159cc276d7d17ab4b3beb19959e1f39368a45ba"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006770f0c1757ec7bb940b0e417ce16536fafe7c74"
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder's ECDSA signature and approve is a direct call (source lines + node calls at the proxy); the proxy's slot names the cited code; no ERC-1271 selector; INFORMATIONAL fits."
  claims: "744b8f9fec7e62a0cf6e605655792667fb96c38b8fccce4597f4ab30478f9e6b"
related: []
---

## What happens

The YND token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6770f0c1757ec7bb940b0e417ce16536fafe7c74#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0x7159cc276d7d17ab4b3beb19959e1f39368a45ba) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x6770f0c1757ec7bb940b0e417ce16536fafe7c74. permit (ERC20PermitUpgradeable.sol, line 49) recovers the signer (line 66), and the recovered address must equal the holder (line 67) before the allowance is set. approve (ERC20Upgradeable.sol, line 150) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 1,115 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x6770f0c1757ec7bb940b0e417ce16536fafe7c74
- EIP-1967 admin slot at block 26,732,540: 0xacb583326c0018eb176c9229d2726b10c6edbddb
- Sourcify for 0x7159cc276d7d17ab4b3beb19959e1f39368a45ba: verified, name TransparentUpgradeableProxy
- Sourcify for 0x6770f0c1757ec7bb940b0e417ce16536fafe7c74: verified, name YND
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `ynd-6770f0c1-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
