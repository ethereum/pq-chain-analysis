---
id: agftokenv1-b3ed706b-signed-shortcut-lost
format: 2
title: "AGF holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  name: "AGFTokenV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3ed706b564bba9cab64042f4e1b391be7bebce5#code
  proxy_of: "0x315a31b911396603cb80d71d43ee844a02f7ed9c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc6f769a0c46cffa57d91e87ed3bc0cd338ce6361"
value:
  usd: 88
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
  source: "0x315a31b911396603cb80d71d43ee844a02f7ed9c"
  file: "contracts/tools/tokens/ERC20PermitBase.sol"
  line: 52
  has: "permit"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x315a31b911396603cb80d71d43ee844a02f7ed9c"
  file: "contracts/tools/tokens/ERC20PermitBase.sol"
  line: 72
  has: "require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: approve-body
  source: "0x315a31b911396603cb80d71d43ee844a02f7ed9c"
  file: "contracts/tools/tokens/ERC20AllowanceBase.sol"
  line: 13
  has: "approve"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x315a31b911396603cb80d71d43ee844a02f7ed9c"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x315a31b911396603cb80d71d43ee844a02f7ed9c"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b5c4f764af28a1d124162a8ea117b882d149a54459a3a3eab9637d4f8e5df13a07992357d3e29173fa91232fe447b4c96153424dd56552f26d10bcd9b15fa07b1"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bcc54bac70d4774088850cbc9e45783a9808edca3b591a6e55c7f0332650f992c7fe08d521e4954b94075bfb6ee68f2473e8b372c75c42a0c2f06f4737b083b5b"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  fn: "totalSupply()(uint256)"
  is: "100000000000000000000000000"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  fn: "symbol()(string)"
  is: "AGF"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xb3ed706b564bba9cab64042f4e1b391be7bebce5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000315a31b911396603cb80d71d43ee844a02f7ed9c"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb3ed706b564bba9cab64042f4e1b391be7bebce5"]
  is: "87995600"
  says: "the token contract holds 87.9956 USDT, all of the value"
  for: [whose, notes]
- id: sent-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b5d85cbf7cb3ee0d56b3bb207d5fc4b82f43f511", "0x000000000000000000000000b3ed706b564bba9cab64042f4e1b391be7bebce5"]
  from: 13509744
  to: 13509744
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000053eb4d0"
  says: "one outside account, not the proxy's admin, sent all of it"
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
  note: "tools/verify_card.py, another model, from --prepare: Permit needs the holder's ECDSA signature and approve stays direct (runs ok); proxy slot and admin read. INFORMATIONAL PQ-19. whose users: held-usdt and sent-usdt show an outside sender, not the admin"
  claims: "815982177da9b19b94b92e8b85aec7694c611f4d15e620414c27933253957205"
related: []
---

## What happens

The AGF token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x315a31b911396603cb80d71d43ee844a02f7ed9c#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0xb3ed706b564bba9cab64042f4e1b391be7bebce5) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x315a31b911396603cb80d71d43ee844a02f7ed9c. permit (ERC20PermitBase.sol, line 52) recovers the signer (line 72), and the recovered address must equal the holder before the allowance is set. approve (ERC20AllowanceBase.sol, line 13) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 1,550 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x315a31b911396603cb80d71d43ee844a02f7ed9c
- EIP-1967 admin slot at block 26,732,540: 0xc6f769a0c46cffa57d91e87ed3bc0cd338ce6361
- Sourcify for 0xb3ed706b564bba9cab64042f4e1b391be7bebce5: verified, name TransparentProxy
- Sourcify for 0x315a31b911396603cb80d71d43ee844a02f7ed9c: verified, name AGFTokenV1
- value at block 26,732,540: 0.00 ETH + 1 priced token = $88
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `agftokenv1-315a31b9-signed-shortcut-lost`, though it is only the proxy's code.
- Whose it is: one outside account sent the 87.9956 USDT to the token's own address.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
