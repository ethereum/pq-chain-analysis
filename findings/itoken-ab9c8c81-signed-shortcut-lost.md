---
id: itoken-ab9c8c81-signed-shortcut-lost
format: 2
title: "iEUX holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  name: "iToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab9c8c81228abd4687078ebda5ae236789b08673#code
  proxy_of: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4ff0455bcfbb5886607c078e0f43efb5de34def4"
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
  source: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  file: "contracts/TokenBase/Base.sol"
  lines: [512, 549]
  has: "address _recoveredAddress = ecrecover(_digest, _v, _r, _s);"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  file: "contracts/TokenBase/Base.sol"
  line: 542
  has: "address _recoveredAddress = ecrecover(_digest, _v, _r, _s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  file: "contracts/TokenBase/Base.sol"
  lines: [543, 546]
  has: "_recoveredAddress == _owner"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  file: "contracts/library/ERC20.sol"
  lines: [102, 109]
  has: "_approve(msg.sender, spender, amount);"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bd4be21458afe3c18784ff43084ea60764c074d2c50a7be95b6141a4dbdb329ae276e8e62a0692952362b5439197734b22cb675c80a715892bc2e0ed13e1d7d76"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b2a1cfdd1784320e4c013ee4c778fb5757b2143f13f9833724a095b0d6951f3ad5496977d5bafa8e2d6a35d14c77df7b5e6196803a6ed88a9e1559f8b12c06156"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  fn: "totalSupply()(uint256)"
  is: "0"
  says: "the token's total supply here, in its smallest unit"
  for: [what, notes]
- id: symbol
  call: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  fn: "symbol()(string)"
  is: "iEUX"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xab9c8c81228abd4687078ebda5ae236789b08673"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001a5de76ef2261fc6cb281f8a447bef4e48ef5d25"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: listed
  call: "0x3ba6e5e5df88b9a88b2c19449778a4754170ea17"
  fn: "hasiToken(address)(bool)"
  args: ["0xab9c8c81228abd4687078ebda5ae236789b08673"]
  is: true
  says: "the controller lists this market"
  for: [notes]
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
  claims: "321616dc14fd0ff2e454dec25703c63c99ffc9581029e899b309226e632e4264"
related: []
---

## What happens

The iEUX token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No token exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0xab9c8c81228abd4687078ebda5ae236789b08673) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25. permit (Base.sol, lines 512 to 549) recovers the signer (line 542), and the recovered address must equal the holder (lines 543 to 546) before the allowance is set. approve (ERC20.sol, lines 102 to 109) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers. The controller lists this market and its supply is zero, so permits can be set and nothing is at stake today.

### Checks

- eth_getCode at block 26,732,540: 1,596 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25
- EIP-1967 admin slot at block 26,732,540: 0x4ff0455bcfbb5886607c078e0f43efb5de34def4
- Sourcify for 0xab9c8c81228abd4687078ebda5ae236789b08673: verified, name TransparentUpgradeableProxy
- Sourcify for 0x1a5de76ef2261fc6cb281f8a447bef4e48ef5d25: verified, name iToken
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `itoken-1a5de76e-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
