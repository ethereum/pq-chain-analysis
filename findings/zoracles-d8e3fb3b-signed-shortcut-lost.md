---
id: zoracles-d8e3fb3b-signed-shortcut-lost
format: 2
title: "ZORA holders whose accounts take real code lose signed vote delegation"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  name: "Zoracles"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd8e3fb3b08eba982f2754988d70d57edc0055ae6#code
  proxy_of: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0742190ede5f556fa10202433c3ac07ff8d1e25b"
value:
  usd: 806
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working."
evidence_level: source
checks:
- id: permit-body
  source: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  file: "Zoracles.sol"
  line: 963
  has: "delegateBySig"
  says: "delegateBySig is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  file: "Zoracles.sol"
  line: 988
  has: "address signatory = ecrecover(digest, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: approve-body
  source: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  file: "Zoracles.sol"
  line: 950
  has: "delegate"
  says: "delegate acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: acts
  source: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  file: "Zoracles.sol"
  line: 998
  has: "return _delegate(signatory, delegatee);"
  says: "it delegates the recovered signer's votes"
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  data: "0xc3cda52000000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c3df3a50ec61d2959d629172abcfd0370ecf5fc6c8c39cb3e5d02cce388c37df92a2a1a4c28f4451f4e0000a60e0ccd97ac16da7862a06dd028a53ab7540add16"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a delegateBySig message signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-none
  call: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  data: "0xc3cda52000000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000003df3a50ec61d2959d629172abcfd0370ecf5fc6c8c39cb3e5d02cce388c37df92a2a1a4c28f4451f4e0000a60e0ccd97ac16da7862a06dd028a53ab7540add16"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "a message whose signature gives no signer is refused"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  data: "0x5c19a95c00000000000000000000000000000000000000000000000000000000000000dd"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x"
  says: "a holder's direct delegate call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  fn: "totalSupply()(uint256)"
  is: "10000000000000"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  fn: "symbol()(string)"
  is: "ZORA"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000002dcdc6b5a057130e1c68463eeb3dd8a586bcae77"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"]
  is: "806629792"
  says: "the token contract holds 806.63 USDT, all but a trace of the value"
  for: [whose, notes]
- id: sent-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000002faf487a4414fe77e2327f0bf4ae2a264a776ad2", "0x000000000000000000000000d8e3fb3b08eba982f2754988d70d57edc0055ae6"]
  from: 13107918
  to: 13107918
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000301431a0"
  says: "one outside account sent all of it"
  for: [whose, notes]
- id: owner-now
  call: "0xd8e3fb3b08eba982f2754988d70d57edc0055ae6"
  fn: "owner()(address)"
  is: "0x1e3c7b78d1c50eb08e1bf85622b3e1611aea9c51"
  says: "the owner is another account"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig needs the holder's ECDSA signature and delegate stays direct (runs ok); proxy slot and admin read. INFORMATIONAL PQ-19. whose users: one outside sender, owner-now another account."
  claims: "ad95174a6b064fee47ea7c69719fdc09fcdd6c8491b0b8c6215f06015df75f5a"
related: []
---

## What happens

The ZORA token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77#code) recovers the signer with ECDSA and delegates that signer's votes; without a recovered signer the call is refused.
- [delegate](https://etherscan.io/address/0xd8e3fb3b08eba982f2754988d70d57edc0055ae6) moves the caller's own votes without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77. delegateBySig (Zoracles.sol, line 963) recovers the signer (line 988) and delegates that signer's votes (line 998). delegate (line 950) delegates the caller's own votes. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 2,261 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77
- EIP-1967 admin slot at block 26,732,540: 0x0742190ede5f556fa10202433c3ac07ff8d1e25b
- Sourcify for 0xd8e3fb3b08eba982f2754988d70d57edc0055ae6: verified, name AdminUpgradeabilityProxy
- Sourcify for 0x2dcdc6b5a057130e1c68463eeb3dd8a586bcae77: verified, name Zoracles
- value at block 26,732,540: 0.00 ETH + 2 priced tokens = $806
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `zoracles-2dcdc6b5-signed-shortcut-lost`, though it is only the proxy's code.
- Whose it is: one outside account sent the 806.63 USDT to the token's own address.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
