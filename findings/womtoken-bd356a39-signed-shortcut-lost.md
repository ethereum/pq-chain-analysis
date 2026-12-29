---
id: womtoken-bd356a39-signed-shortcut-lost
format: 2
title: "WOM holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  name: "WOMToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbd356a39bff2cada8e9248532dd879147221cf76#code
  proxy_of: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x37836c3d61e6ee20c98cc53240994e0609df0dc7"
value:
  usd: 150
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
  source: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  file: "WOMToken.sol"
  line: 905
  has: "permit"
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  file: "WOMToken.sol"
  line: 914
  has: "address recoveredAddress = ecrecover(digest, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  file: "WOMToken.sol"
  line: 915
  has: "require(recoveredAddress != address(0) && recoveredAddress == owner, 'WOMToken: INVALID_SIGNATURE');"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  file: "WOMToken.sol"
  line: 625
  has: "approve"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: no-1271
  bytecode: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001bfc0af7f7b8c94d195fe97d6e359320246a331608dee2a5fe909fb5fe45b046403153b0700fe481b21b043131eca948087ab0fb09c58aee5c72895a88956d8b9f"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b27ea37b6e9949d6a5b2b9a1162338d5f11472adec342d9e91671fb74e44d80571a916e7067e47258b84a701d0fffd5748cf7f86830aadb8974e0094409c976c8"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  fn: "totalSupply()(uint256)"
  is: "1000000000000000000000000000"
  says: "the token's total supply here, in its smallest unit"
  for: [notes]
- id: symbol
  call: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  fn: "symbol()(string)"
  is: "WOM"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003643ed1e3ad2aec3f3557524a9b2d54a60508a35"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbd356a39bff2cada8e9248532dd879147221cf76"]
  is: "150000000"
  says: "the token contract holds 150 USDT, all of the value"
  for: [whose, notes]
- id: sent-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000fd1a29c8190a5ae296542f9b1fa12f1d63c74d2c", "0x000000000000000000000000bd356a39bff2cada8e9248532dd879147221cf76"]
  from: 11397186
  to: 11397186
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000008f0d180"
  says: "one outside account sent all of it"
  for: [whose, notes]
- id: owner-now
  call: "0xbd356a39bff2cada8e9248532dd879147221cf76"
  fn: "owner()(address)"
  is: "0x2a8a376f9e3319075c0c6c57580c3bc64217039e"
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
  note: "tools/verify_card.py, another model, from --prepare: Permit needs the holder's ECDSA signature, approve stays direct (runs ok); proxy slot and admin read. INFORMATIONAL PQ-19. whose users: one outside sender (sent-usdt), owner-now is another account."
  claims: "ca75d6ad4d0fc0fff8ce79830e2634710131599dcb984e157849222915561ea1"
related: []
---

## What happens

The WOM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0xbd356a39bff2cada8e9248532dd879147221cf76) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35. permit (WOMToken.sol, line 905) recovers the signer (line 914), and the recovered address must equal the holder (line 915) before the allowance is set. approve (WOMToken.sol, line 625) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- eth_getCode at block 26,732,540: 1,596 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35
- EIP-1967 admin slot at block 26,732,540: 0x37836c3d61e6ee20c98cc53240994e0609df0dc7
- Sourcify for 0xbd356a39bff2cada8e9248532dd879147221cf76: verified, name WOMTokenProxy
- Sourcify for 0x3643ed1e3ad2aec3f3557524a9b2d54a60508a35: verified, name WOMToken
- value at block 26,732,540: 0.00 ETH + 1 priced token = $150
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `womtoken-3643ed1e-signed-shortcut-lost`, though it is only the proxy's code.
- Whose it is: one outside account sent the 150 USDT to the token's own address.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: `whose` filled in, with checks (#6427).
