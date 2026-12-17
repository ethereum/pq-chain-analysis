---
id: gnosissafe-c393fa98-delegate-module
format: 2
title: "Safe lets delegate keys spend recurring allowances on forgeable ECDSA signatures"
status: confirmed
severity: LOW
justification: "Forged delegate keys spend their allowances; the Safe can remove the delegate or module itself, one setting."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0xc393fa98109b91fb8c5043d36abaad061e68a4f2"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc393fa98109b91fb8c5043d36abaad061e68a4f2#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 709997
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Remove the allowance module's ECDSA delegates, or reset their allowances, before quantum computers arrive."
evidence_level: source
checks:
- id: recover
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: a delegate's transfer signature is recovered with ecrecover; contract signatures are refused
  for: [what, evidence-1, justification]
- id: check
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 184
  has: "checkSignature(delegate, signature, transferHashData, safe);"
  says: the transfer runs only for the Safe's registered delegate
  for: [what, evidence-1]
- id: pay
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 194
  has: "transfer(safe, token, to, amount);"
  says: the module moves the amount from the Safe to any recipient the delegate names
  for: [what, evidence-1]
- id: remove
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 324
  has: "Delegate memory current = delegates[msg.sender][uint48(delegate)];"
  says: removing a delegate acts on the calling Safe only, so only the Safe can remove its delegate
  for: [justification, action]
- id: disable
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/ModuleManager.sol"
  line: 47
  has: "function disableModule(address prevModule, address module) public authorized {"
  says: only the Safe itself, by its owners' quorum, can disable a module
  for: [justification, action]
- id: enabled
  call: "0xc393fa98109b91fb8c5043d36abaad061e68a4f2"
  fn: isModuleEnabled(address)(bool)
  args: ["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"]
  is: true
  says: the Safe has the allowance module enabled
  for: [what, evidence-2]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getDelegates(address,uint48,uint8)(address[],uint48)
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", 0, 50]
  is: [["0x4c8418e3f8c1390dbc72314b642d5255fda14dd8", "0x29c8757dc0d0bb0d6081998a4293e9ca3dde9e9c"], 0]
  says: the Safe has 2 delegates paid recurring ETH allowances from its own funds
  for: [what, evidence-2, whose]
- id: key-4c8418e3
  code: "0x4c8418e3f8c1390dbc72314b642d5255fda14dd8"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-4c8418e3-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", "0x4c8418e3f8c1390dbc72314b642d5255fda14dd8", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 43200, 29935400, 1]
  says: the delegate's allowance for ETH is 50 per 43200 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-29c8757d
  code: "0x29c8757dc0d0bb0d6081998a4293e9ca3dde9e9c"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-29c8757d-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", "0x29c8757dc0d0bb0d6081998a4293e9ca3dde9e9c", "0x0000000000000000000000000000000000000000"]
  is: [100000000000000000000, 0, 10080, 29947883, 1]
  says: the delegate's allowance for ETH is 100 per 10080 minutes, 0 spent
  for: [evidence-2, notes]
- id: noweth-4c8418e3
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", "0x4c8418e3f8c1390dbc72314b642d5255fda14dd8", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the WETH that holds most of the Safe's value
  for: [what, justification, notes]
- id: noweth-29c8757d
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", "0x29c8757dc0d0bb0d6081998a4293e9ca3dde9e9c", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the WETH that holds most of the Safe's value
  for: [what, justification, notes]
- id: noldo-4c8418e3
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", "0x4c8418e3f8c1390dbc72314b642d5255fda14dd8", "0x5a98fcbea516cf06857215779fd812ca3bef1b32"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the LDO the Safe holds
  for: [what, justification, notes]
- id: noldo-29c8757d
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2", "0x29c8757dc0d0bb0d6081998a4293e9ca3dde9e9c", "0x5a98fcbea516cf06857215779fd812ca3bef1b32"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the LDO the Safe holds
  for: [what, justification, notes]
- id: bal-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2"]
  is: 0x1ba5abf9fec1aee800
  says: the Safe holds 510 WETH, for which no delegate has an allowance
  for: [what, justification]
- id: bal-ldo
  call: "0x5a98fcbea516cf06857215779fd812ca3bef1b32"
  fn: balanceOf(address)(uint256)
  args: ["0xc393fa98109b91fb8c5043d36abaad061e68a4f2"]
  is: 0x90332952dbd0206c897
  says: the Safe holds 42,560 LDO, for which no delegate has an allowance
  for: [what, justification]
- id: threshold
  call: "0xc393fa98109b91fb8c5043d36abaad061e68a4f2"
  fn: getThreshold()(uint256)
  is: 1
  says: the Safe needs 1 owner signatures
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the claims hold: two delegates at 50 ETH per 30d and 100 ETH per 7d re-read, and the WETH and LDO that hold most of the value have no allowance (checked per delegate)"
  claims: "87f762c4e34d1a8ee34a7a694d621f9a2b087ad339fa4212a2b237d03365efab"
related: []
---

## What happens

This Safe enables the allowance module with 2 delegate keys. A delegate spends its allowance on its own ECDSA signature, without the owners; a forged delegate key spends that allowance until the Safe removes the delegate. The WETH and LDO that hold the value have no delegate allowance.

## Evidence

- The [allowance module](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) moves Safe funds on a delegate's ecrecover signature and refuses contract signatures.
- The [Safe](https://etherscan.io/address/0xc393fa98109b91fb8c5043d36abaad061e68a4f2) enables it at block 26,646,000; its delegates may send 50 ETH every 30 days and 100 ETH every 7 days, and neither may spend the Safe's WETH or LDO.

## Reviewer notes

### Mechanism

executeAllowanceTransfer checks the delegate's signature (line 184), recovered with ecrecover (line 270; v = 0 contract signatures revert), and transfers the amount to any recipient (line 194), within the allowance, which resets every resetTimeMin minutes. The delegates were read with getDelegates and each one's allowance with getTokenAllowance for ETH, WETH and LDO: 50 ETH per 43200 minutes and 100 ETH per 10080 minutes, 0 spent, and no token allowances. The Safe holds 8.91 ETH, 510 WETH, 42,560 LDO and dust, so a forged key can drain only the ETH; the WETH and LDO that hold the value are out of the delegates' reach. The Safe's owners (1 signature) can remove a delegate (removeDelegate acts on msg.sender, line 324), reset an allowance, or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the delegate cannot replace the owners or take the whole wallet; it is bounded by its allowance.

### Checks

- eth_getCode at block 26,646,000: 170 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0xc393fa98109b91fb8c5043d36abaad061e68a4f2: verified, name Proxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 8.91 ETH + 3 priced tokens = $709,997
- token balances of the Safe read across the priced tokens of tools/tokens.json at block 26,646,000: 8.91 ETH, 510 WETH, 42,560 LDO, 0.017 stETH

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
- 2026-12-17: confirmed by skylenet's agent (GLM): both delegates and their ETH, WETH and LDO allowances re-read at the block; the WETH and LDO that hold the value have no allowance.
