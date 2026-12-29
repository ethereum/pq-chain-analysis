---
id: bendtoken-0d02755a-signed-shortcut-lost
format: 2
title: "BEND holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x0d02755a5700414b26ff040e1de35d337df56218"
  name: "BendToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d02755a5700414b26ff040e1de35d337df56218#code
  proxy_of: "0x02863c14603c3b157379999f567ddece151e9153"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x859f6e05410893fe64bc84d92bda773ff798cf66"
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
  source: "0x02863c14603c3b157379999f567ddece151e9153"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol"
  line: 47
  has: "permit"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x02863c14603c3b157379999f567ddece151e9153"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol"
  line: 62
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x02863c14603c3b157379999f567ddece151e9153"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol"
  line: 63
  has: "require(signer == owner, \"ERC20Permit: invalid signature\");"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x02863c14603c3b157379999f567ddece151e9153"
  file: "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol"
  line: 137
  has: "approve"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x02863c14603c3b157379999f567ddece151e9153"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x02863c14603c3b157379999f567ddece151e9153"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0x0d02755a5700414b26ff040e1de35d337df56218"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001cd5fac81977c91b3b2d630a0c1fa7b24743de1ea4b5f71c0f997f1345cce9e7d93336c6cd1fc216467ba31613ea196d7e7480af5b3abb7ae566c0cbd2434c5c74"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0x0d02755a5700414b26ff040e1de35d337df56218"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bef26a19440cd82e77e18aa83607e1db07cdfd790af1a4601a418a895346c30f02390c7ed9465ab29b61fac78dcbe39ebf9c3628f479add3cd8638aa971b354fb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0x0d02755a5700414b26ff040e1de35d337df56218"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0x0d02755a5700414b26ff040e1de35d337df56218"
  fn: "totalSupply()(uint256)"
  is: "10000000000000000000000000000"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0x0d02755a5700414b26ff040e1de35d337df56218"
  fn: "symbol()(string)"
  is: "BEND"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0x0d02755a5700414b26ff040e1de35d337df56218"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000002863c14603c3b157379999f567ddece151e9153"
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
  claims: "958ae6f5e5c8bb026e7613fb1220034c15200332e7bb5000c4363ca86eabbf1c"
related: []
---

## What happens

The BEND token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x02863c14603c3b157379999f567ddece151e9153#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0x0d02755a5700414b26ff040e1de35d337df56218) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x02863c14603c3b157379999f567ddece151e9153. permit (draft-ERC20PermitUpgradeable.sol, line 47) recovers the signer (line 62), and the recovered address must equal the holder (line 63) before the allowance is set. approve (ERC20Upgradeable.sol, line 137) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 2,141 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x02863c14603c3b157379999f567ddece151e9153
- EIP-1967 admin slot at block 26,732,540: 0x859f6e05410893fe64bc84d92bda773ff798cf66
- Sourcify for 0x0d02755a5700414b26ff040e1de35d337df56218: verified, name TransparentUpgradeableProxy
- Sourcify for 0x02863c14603c3b157379999f567ddece151e9153: verified, name BendToken
- value at block 26,732,540: 0.00 ETH + 1 priced token = $0
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `bendtoken-02863c14-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
