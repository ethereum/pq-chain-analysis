---
id: ufragments-d46ba6d9-signed-shortcut-lost
format: 2
title: "AMPL holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  name: "UFragments"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd46ba6d942050d489dbd938a2c909a5d5039a161#code
  proxy_of: "0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd530ff90a4943fa5ad4afe94cf9006fb081d2778"
value:
  usd: 471
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Tell holders that permit stops once their account takes real code; a direct approve call keeps working."
evidence_level: source
checks:
- id: permit-body
  source: "0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  file: "contracts/UFragments.sol"
  line: 363
  has: "permit"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  file: "contracts/UFragments.sol"
  line: 380
  has: "require(owner == ecrecover(digest, v, r, s));"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: approve-body
  source: "0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  file: "contracts/UFragments.sol"
  line: 314
  has: "approve"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b0c1ea7a705e6e07942139f3f872c46f40808b991ee1083ada3f934226062230110f27040568c0b80fafa3e103dd3478d03a48a2440112280ea2bd44fef571800"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c5d3e92a6308d8937eab3985f4d7238f19a7618647ed92bc0c79a8bfd2198aeee37a81658dc0829e0040c74b636b1fcb423847effc8c90b1e3584e70b58b9b33d"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  fn: "totalSupply()(uint256)"
  is: "1498447795808072"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  fn: "symbol()(string)"
  is: "AMPL"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: "0x000000000000000000000000d0e3f82ab04b983c05263cf3bf52481fbaa435b1"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd46ba6d942050d489dbd938a2c909a5d5039a161"]
  is: "426078429"
  says: "the token contract holds 426.08 USDT, nearly all of the value"
  for: [whose, notes]
- id: sent-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000564286362092d8e7936f0549571a803b203aaced", "0x000000000000000000000000d46ba6d942050d489dbd938a2c909a5d5039a161"]
  from: 10524477
  to: 10524477
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000196570dd"
  says: "one outside account sent all of the USDT"
  for: [whose, notes]
- id: sent-usdc-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000637c03f09e6f97efa7b0af65db16fc9185864823", "0x000000000000000000000000d46ba6d942050d489dbd938a2c909a5d5039a161"]
  from: 10446278
  to: 10446278
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000e4e1c0"
  says: "another sent 15 of the 40 USDC"
  for: [whose, notes]
- id: sent-usdc-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000add11019d12a7055fb4cb5453226c250d7851bad", "0x000000000000000000000000d46ba6d942050d489dbd938a2c909a5d5039a161"]
  from: 10482536
  to: 10482536
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000017d7840"
  says: "a third sent the other 25 USDC"
  for: [whose, notes]
- id: sent-dai
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000ffec0067f5a79cff07527f63d83dd5462ccf8ba4", "0x000000000000000000000000d46ba6d942050d489dbd938a2c909a5d5039a161"]
  from: 10479497
  to: 10479497
  count: 1
  has: "0000000000000000000000000000000000000000000000004563918244f40000"
  says: "a fourth sent the 5 DAI"
  for: [whose, notes]
- id: owner-now
  call: "0xd46ba6d942050d489dbd938a2c909a5d5039a161"
  fn: "owner()(address)"
  is: "0x223592a191ecfc7fdc38a9256c3bd96e771539a9"
  says: "the owner is none of them"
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
  note: "tools/verify_card.py, another model, from --prepare: Permit needs the holder's ECDSA signature, approve stays direct (runs ok); ZeppelinOS proxy slots read. INFORMATIONAL PQ-19. whose users: four outside senders (sent-*), owner-now is none of them."
  claims: "e56038366d1e787e93bb3127dbd63c29ad57df64197cfa2841aafb3922a03b9d"
related: []
---

## What happens

The AMPL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0xd46ba6d942050d489dbd938a2c909a5d5039a161) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1. permit (UFragments.sol, line 363) recovers the signer (line 380), and the recovered address must equal the holder before the allowance is set. approve (UFragments.sol, line 314) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 2,269 bytes
- ZeppelinOS implementation slot at block 26,732,540: 0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1
- ZeppelinOS admin slot at block 26,732,540: 0xd530ff90a4943fa5ad4afe94cf9006fb081d2778
- Sourcify for 0xd46ba6d942050d489dbd938a2c909a5d5039a161: verified, name AdminUpgradeabilityProxy
- Sourcify for 0xd0e3f82ab04b983c05263cf3bf52481fbaa435b1: verified, name UFragments
- value at block 26,732,540: 0.00 ETH + 4 priced tokens = $471
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- Whose it is: four outside accounts sent the USDT, USDC and DAI to the token's own address. The signed calls do not reach it.
- This is the token's own address. Its implementation has an entry of its own, `ufragments-d0e3f82a-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` backed with checks (#6427).
