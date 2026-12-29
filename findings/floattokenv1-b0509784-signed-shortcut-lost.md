---
id: floattokenv1-b0509784-signed-shortcut-lost
format: 2
title: "FLOAT holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  name: "FloatTokenV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb05097849bca421a3f51b249ba6cca4af4b97cb9#code
  proxy_of: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x499559941e05bd69f64100c725a25a9ed17ebe5e"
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
  source: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  file: "contracts/tokens/ERC20PermitUpgradeable.sol"
  line: 57
  has: "permit"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  file: "contracts/tokens/ERC20PermitUpgradeable.sol"
  line: 83
  has: "address signer = ECDSA.recover(hash, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  file: "contracts/tokens/ERC20PermitUpgradeable.sol"
  line: 84
  has: "require(signer == owner, \"ERC20Permit/InvalidSignature\");"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol"
  line: 140
  has: "approve"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cb968753d3f8084106bbfa8227ecfa77923bad35edeb8c603ea9ddf9baef4e4534f630ad72681de1b52f0bb21e6d0e2e75823325c59cc900c050d9c7bcceabb94"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b6d86a9751a88597d54d49ed9b1abb71dcf9c9c698f82f76499bc813788899e544d8cecc37c58cf24b0b3dc5835715ed7e5c64180ff90a5499970d33694bce0d5"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  fn: "totalSupply()(uint256)"
  is: "654107995581248780151815"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  fn: "symbol()(string)"
  is: "FLOAT"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xb05097849bca421a3f51b249ba6cca4af4b97cb9"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000004bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e"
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
  claims: "faa8ba3adf6cce4fcd9b171de203dd6cd27e5afe2e53cf2ca72ac56d861bb0a9"
related: []
---

## What happens

The FLOAT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0xb05097849bca421a3f51b249ba6cca4af4b97cb9) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e. permit (ERC20PermitUpgradeable.sol, line 57) recovers the signer (line 83), and the recovered address must equal the holder (line 84) before the allowance is set. approve (ERC20Upgradeable.sol, line 140) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 1,581 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e
- EIP-1967 admin slot at block 26,732,540: 0x499559941e05bd69f64100c725a25a9ed17ebe5e
- Sourcify for 0xb05097849bca421a3f51b249ba6cca4af4b97cb9: verified, name AdminUpgradeabilityProxy
- Sourcify for 0x4bc57f8e4a53ed244a9677d0170f8a7fe4c2f08e: verified, name FloatTokenV1
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `floattokenv1-4bc57f8e-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
