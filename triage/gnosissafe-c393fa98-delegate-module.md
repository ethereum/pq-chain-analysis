---
id: gnosissafe-c393fa98-delegate-module
format: 2
title: "Safe lets delegate keys spend recurring allowances on forgeable ECDSA signatures"
status: candidate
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
  whose:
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
  says: the Safe has 2 delegates
  for: [what, evidence-2]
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
reviews: []
related: []
---

## What happens

This Safe enables the allowance module and has 2 delegate keys. A delegate sends up to its recurring allowance out of the Safe on its own ECDSA signature, without the owners. A quantum attacker who recovers a delegate's key spends that allowance every period until the Safe removes the delegate.

## Evidence

- The [allowance module](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) moves Safe funds on a delegate's ecrecover signature and refuses contract signatures.
- The [Safe](https://etherscan.io/address/0xc393fa98109b91fb8c5043d36abaad061e68a4f2) enables it at block 26,646,000; its delegates may send 50 ETH every 30 days and 100 ETH every 7 days.

## Reviewer notes

### Mechanism

executeAllowanceTransfer checks the delegate's signature (line 184), recovered with ecrecover (line 270; v = 0 contract signatures revert), and transfers the amount to any recipient (line 194), within the allowance, which resets every resetTimeMin minutes. The delegates were read with getDelegates; 2 were read for allowances. The Safe's owners (1 signatures) can remove a delegate (removeDelegate acts on msg.sender, line 324), reset an allowance, or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the delegate cannot replace the owners or take the whole wallet; it is bounded by its allowance.

### Checks

- eth_getCode at block 26,646,000: 170 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0xc393fa98109b91fb8c5043d36abaad061e68a4f2: verified, name Proxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 8.91 ETH + 3 priced tokens = $709,997

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
