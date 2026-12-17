---
id: gnosissafe-789268fa-delegate-module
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
  address: "0x789268fa8b0704aff44ace685703ad81759030b3"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x789268fa8b0704aff44ace685703ad81759030b3#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 68606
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
  call: "0x789268fa8b0704aff44ace685703ad81759030b3"
  fn: isModuleEnabled(address)(bool)
  args: ["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"]
  is: true
  says: the Safe has the allowance module enabled
  for: [what, evidence-2]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getDelegates(address,uint48,uint8)(address[],uint48)
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", 0, 50]
  is: [["0x5dba06edd43d8ad43fd4390170dca2b3cb889dbb", "0xa9fd4b9f94667dc6b1c77785c61651ad1c67de4c", "0x4b21794a802c61cf9cd333bc95868133ebb64d32"], 0]
  says: the Safe has 3 delegates paid recurring ETH and stETH allowances from its own funds
  for: [what, evidence-2, whose]
- id: key-5dba06ed
  code: "0x5dba06edd43d8ad43fd4390170dca2b3cb889dbb"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-5dba06ed-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0x5dba06edd43d8ad43fd4390170dca2b3cb889dbb", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29957645, 1]
  says: the delegate's allowance for ETH is 10 per 1440 minutes, 0 spent
  for: [evidence-2, notes]
- id: allow-5dba06ed-ae7a
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0x5dba06edd43d8ad43fd4390170dca2b3cb889dbb", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29956983, 1]
  says: the delegate's allowance for token 0xae7ab965 is 10 per 1440 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-a9fd4b9f
  code: "0xa9fd4b9f94667dc6b1c77785c61651ad1c67de4c"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-a9fd4b9f-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0xa9fd4b9f94667dc6b1c77785c61651ad1c67de4c", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29957645, 1]
  says: the delegate's allowance for ETH is 10 per 1440 minutes, 0 spent
  for: [evidence-2, notes]
- id: allow-a9fd4b9f-ae7a
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0xa9fd4b9f94667dc6b1c77785c61651ad1c67de4c", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29956983, 1]
  says: the delegate's allowance for token 0xae7ab965 is 10 per 1440 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-4b21794a
  code: "0x4b21794a802c61cf9cd333bc95868133ebb64d32"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-4b21794a-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0x4b21794a802c61cf9cd333bc95868133ebb64d32", "0x0000000000000000000000000000000000000000"]
  is: [10000000000000000000, 0, 1440, 29956256, 2]
  says: the delegate's allowance for ETH is 10 per 1440 minutes, 0 spent
  for: [evidence-2, notes]
- id: allow-4b21794a-ae7a
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0x4b21794a802c61cf9cd333bc95868133ebb64d32", "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"]
  is: [10000000000000000000, 0, 1440, 29956982, 1]
  says: the delegate's allowance for token 0xae7ab965 is 10 per 1440 minutes, 0 spent
  for: [evidence-2, notes]
- id: nowsteth-5dba06ed
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0x5dba06edd43d8ad43fd4390170dca2b3cb889dbb", "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the wstETH that holds the Safe's value
  for: [what, justification, notes]
- id: nowsteth-a9fd4b9f
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0xa9fd4b9f94667dc6b1c77785c61651ad1c67de4c", "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the wstETH that holds the Safe's value
  for: [what, justification, notes]
- id: nowsteth-4b21794a
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3", "0x4b21794a802c61cf9cd333bc95868133ebb64d32", "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"]
  is: [0, 0, 0, 0, 0]
  says: the delegate has no allowance for the wstETH that holds the Safe's value
  for: [what, justification, notes]
- id: bal-wsteth
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: balanceOf(address)(uint256)
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3"]
  is: 0x22b1ca7059cacb11a
  says: the Safe holds 40 wstETH, for which no delegate has an allowance
  for: [what, justification]
- id: bal-steth
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: balanceOf(address)(uint256)
  args: ["0x789268fa8b0704aff44ace685703ad81759030b3"]
  is: 0x756fb4225b8aef2
  says: the Safe holds 0.53 stETH beside its 0.02 ETH, the dust its delegates' allowances cover
  for: [what, notes]
- id: threshold
  call: "0x789268fa8b0704aff44ace685703ad81759030b3"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 owner signatures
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
  note: "tools/verify_card.py, another model, from --prepare: the claims hold: three delegates at 10 ETH + 10 stETH per day re-read at the block, and the wstETH that holds the value has no allowance (checked per delegate)"
  claims: "05e10ae19844891033d3d9b44f7bd221e714ec4d674e6a6acff34ea67e2f168b"
related: []
---

## What happens

This Safe enables the allowance module with 3 delegate keys. A delegate spends its recurring allowance on its own ECDSA signature, without the owners; a forged delegate key spends that allowance until the Safe removes the delegate. The wstETH that holds the value has no delegate allowance.

## Evidence

- The [allowance module](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) moves Safe funds on a delegate's ecrecover signature and refuses contract signatures.
- The [Safe](https://etherscan.io/address/0x789268fa8b0704aff44ace685703ad81759030b3) enables it at block 26,646,000; each delegate may send 10 ETH and 10 stETH every day, and none may spend the Safe's wstETH.

## Reviewer notes

### Mechanism

executeAllowanceTransfer checks the delegate's signature (line 184), recovered with ecrecover (line 270; v = 0 contract signatures revert), and transfers the amount to any recipient (line 194), within the allowance, which resets every resetTimeMin minutes. The delegates were read with getDelegates and each one's allowance with getTokenAllowance for ETH, stETH and wstETH: 10 ETH and 10 stETH per 1440 minutes each, 0 spent, and no wstETH allowance. The Safe holds 0.02 ETH, 0.53 stETH, 40 wstETH and dust, so a forged key can drain only the ETH and stETH dust today; the wstETH that holds the value is out of the delegates' reach. The Safe's owners (2 signatures) can remove a delegate (removeDelegate acts on msg.sender, line 324), reset an allowance, or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the delegate cannot replace the owners or take the whole wallet; it is bounded by its allowance.

### Checks

- eth_getCode at block 26,646,000: 171 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0x789268fa8b0704aff44ace685703ad81759030b3: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 0.02 ETH + 4 priced tokens = $68,606
- token balances of the Safe read across the priced tokens of tools/tokens.json at block 26,646,000: 0.02 ETH, 0.53 stETH, 40 wstETH, and USDT and USDC dust

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
- 2026-12-17: confirmed by skylenet's agent (GLM): all three delegates and their ETH, stETH and wstETH allowances re-read at the block; the wstETH that holds the value has no allowance.
