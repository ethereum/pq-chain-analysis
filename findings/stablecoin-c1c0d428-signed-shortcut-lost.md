---
id: stablecoin-c1c0d428-signed-shortcut-lost
format: 2
title: "Stablecoin holders whose accounts take real code lose permit"
status: confirmed
severity: INFORMATIONAL
justification: "A holder loses only the signed way, and only by moving its account to real code; the direct call still works."
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  name: "Stablecoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a#code
  proxy_of: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd1e4f20a31d4cb343c38c00a5ab17004d34f8123"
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
  source: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol"
  lines: [56, 75]
  has: "function permit("
  says: "permit is defined here"
  for: [what, evidence-1, notes]
- id: recover
  source: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol"
  line: 71
  has: "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"
  says: "it recovers the signer with ECDSA"
  for: [what, evidence-1, justification, action, notes]
- id: match
  source: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol"
  line: 72
  has: "require(signer == owner, \"ERC20Permit: invalid signature\");"
  says: "the recovered address must be the holder"
  for: [what, evidence-1, justification, notes]
- id: approve-body
  source: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol"
  lines: [141, 145]
  has: "address owner = _msgSender();"
  says: "approve acts for the caller, without a signature"
  for: [what, evidence-2, justification, action, notes]
- id: gate
  source: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  file: "src/Stablecoin.sol"
  lines: [108, 110]
  has: "function _approve(address owner, address spender, uint256 amount) internal override whenNotPaused notFrozen(owner) notFrozen(spender) {"
  says: "the write is refused while the token is paused or a party is frozen"
  for: [notes]
- id: no-1271
  bytecode: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef"
  has: "20c13b0b"
  absent: true
  says: "nor the older isValidSignature selector"
  for: [notes]
- id: signed
  call: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c793b0f8c5355868a19a74a3f227122faf67f07db93462cd5de30b48f82afef7c16759a6199b6d430a375e9d095df08f20141d12e59dcbf37f6b018e60248e96e"
  from: "0x00000000000000000000000000000000000000dd"
  is: "0x"
  says: "at this address, a permit signed by a test holder's key is accepted"
  for: [what, evidence-1, notes]
- id: signed-other
  call: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  data: "0xd505accf0000000000000000000000006cb1ffcd6569144fa28cc0786c4df7dd5935abbe00000000000000000000000000000000000000000000000000000000000000dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b822279e2b2c0c742c99764c9102b5717531205177201104caec57a43e74a85b77a699e46e3311244ebf02d292453e6d9fc52c91bc869c591e8c4e2c62823d849"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "the same permit is refused when another key signed it"
  for: [what, evidence-1, justification, notes]
- id: direct
  call: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  data: "0x095ea7b300000000000000000000000000000000000000000000000000000000000000dd0000000000000000000000000000000000000000000000000000000000000005"
  from: "0x00000000000000000000000000000000000000cc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a holder's direct approve call passes"
  for: [what, evidence-2, justification, action, notes]
- id: supply
  call: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  fn: "totalSupply()(uint256)"
  is: "0"
  says: "the token's total supply here, in its smallest unit"
  for: [what, notes]
- id: symbol
  call: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  fn: "symbol()(string)"
  is: "USD"
  says: "the token's symbol"
  for: [what, notes]
- id: logic
  storage: "0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000a66bb084791fb06f7fe56e15045e06c9c37a3ef"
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
  claims: "1831bc336ba93e48cf27b1b98df699345c83da07af1e4baf3dba11c18e2edebf"
related: []
---

## What happens

The USD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No token exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef#code) recovers the signer with ECDSA and requires it to equal the holder; a permit signed by another key is refused.
- [approve](https://etherscan.io/address/0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a) sets the caller's own allowance without a signature; the call passes at this block.

## Reviewer notes

### Mechanism

The proxy runs 0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef. permit (draft-ERC20PermitUpgradeable.sol, lines 56 to 75) recovers the signer (line 71), and the recovered address must equal the holder (line 72) before the allowance is set. approve (ERC20Upgradeable.sol, lines 141 to 145) sets the caller's own allowance. Nothing calls the holder's account: neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers. The allowance write is also refused while the token is paused or a party is frozen (Stablecoin.sol, lines 108 to 110); neither holds for the test holder.

### Checks

- eth_getCode at block 26,732,540: 2,104 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef
- EIP-1967 admin slot at block 26,732,540: 0xd1e4f20a31d4cb343c38c00a5ab17004d34f8123
- Sourcify for 0xc1c0d4282f13cfceacb69b8dac423424d28d4f7a: verified, name TransparentUpgradeableProxy
- Sourcify for 0x0a66bb084791fb06f7fe56e15045e06c9c37a3ef: verified, name Stablecoin
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The signed calls were made at this address with keys made for the test, so the token's own signing domain is the one checked.
- This is the token's own address. Its implementation has an entry of its own, `stablecoin-0a66bb08-signed-shortcut-lost`, though it is only the proxy's code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
