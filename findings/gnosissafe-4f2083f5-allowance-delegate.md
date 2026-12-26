---
id: gnosissafe-4f2083f5-allowance-delegate
format: 2
title: "Safe's allowance module lets a delegate Safe spend ETH without its owners"
status: confirmed
severity: LOW
justification: "Forged delegate-Safe owner keys spend the ETH allowance; the Safe can remove the delegate. No token allowance exists."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  name: "GnosisSafe"
  project: ens
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4f2083f5fbede34c2714affb3105539775f7fe64#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 7916376
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Remove the allowance module's delegate, or reset its allowance, before quantum computers arrive."
evidence_level: source
checks:
- id: reverse-name
  call: "0xf29100983e058b709f3d539b0c765937b804ac15"
  fn: name(bytes32)(string)
  args: ["0x9e019be953f4d1529ae3db5ee3ed3eb02907ceae1cedc221f1060f17d2866b4d"]
  is: "endowment.ensdao.eth"
  says: the Safe's own reverse record names it endowment.ensdao.eth
  for: [project, whose]
- id: recover
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: a delegate's transfer signature is recovered with ecrecover; contract signatures are refused
  for: [what, evidence-1, justification]
- id: direct
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 252
  has: "if (signature.length == 0) return msg.sender;"
  says: with an empty signature the caller itself counts as the signer, so the delegate Safe spends by calling the module directly
  for: [what, evidence-1]
- id: match
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: "contracts/AlowanceModule.sol"
  line: 244
  has: "expectedDelegate == signer && delegates[address(safe)][uint48(signer)].delegate == signer"
  says: the caller must be the Safe's registered delegate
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
  storage: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  slot: "0x6ac82244ac39a9ef7b2cc9af437c440dbe288a4fc990d4478821c21aa02c2e97"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the Safe's module linked list holds the allowance module (enabled)
  for: [what, evidence-2]
- id: delegates-start
  storage: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  slot: "0x819f46acd0787dd2a02ec571725534a7e0736609c2ce9e272b828fabb62f2737"
  is: "0x0000000000000000000000000000000000000000000000000000581d4503d39b"
  says: the module's delegate linked list for the Safe starts at the delegate's index
  for: [what, evidence-2]
- id: delegates-entry
  storage: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  slot: "0x957912b018eaf8d0c79bd9aebb60926745266a9823d193098728aa053cd7f3b7"
  is: "0x00000000000000000000000091c32893216de3ea0a55abb9851f581d4503d39b"
  says: the linked-list entry names the delegate Safe, and the Safe has one delegate
  for: [what, evidence-2]
- id: key-delegate
  code: "0x91c32893216de3ea0a55abb9851f581d4503d39b"
  is: contract
  says: the delegate is a contract, a Safe proxy
  for: [what, evidence-2]
- id: delegate-threshold
  storage: "0x91c32893216de3ea0a55abb9851f581d4503d39b"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000004"
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the delegate Safe needs 2 owner signatures to spend
  for: [what, evidence-2, justification]
- id: delegate-owner-count
  storage: "0x91c32893216de3ea0a55abb9851f581d4503d39b"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000003"
  is: "0x0000000000000000000000000000000000000000000000000000000000000004"
  says: the delegate Safe has four owners
  for: [what, notes]
- id: owner-key-1
  code: "0x75d91395cd36f24f990bbde69993cb20b96ecfa6"
  is: empty
  says: the delegate Safe's first owner is a key with no code
  for: [what, evidence-2]
- id: owner-key-2
  code: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  is: contract
  says: the delegate Safe's second owner is a contract (a TimelockController)
  for: [what, notes]
- id: owner-key-3
  code: "0x7d7e46bef5064cfae2ced5cc627141005d1cde76"
  is: empty
  says: the delegate Safe's third owner is a key with no code
  for: [what, evidence-2]
- id: owner-key-4
  code: "0x7bd3ab8fa37d63c04a8d0bee3298088c0f366709"
  is: empty
  says: the delegate Safe's fourth owner is a key with no code
  for: [what, evidence-2]
- id: allowance-eth
  storage: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  slot: "0xd2d5cbd9bf0814cb5662387378227be3871e980de2e020c8955dfb62762c2643"
  is: "0x001f01c8df6d8ca00000000117a32e3da01f000000000001a055690d9db80000"
  says: the packed allowance word holds 30 ETH with 20.15 spent, resetting every 36000 minutes
  for: [what, evidence-2, justification]
- id: no-allowance-usdc
  storage: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  slot: "0x52cb845d0cdb2ecd6c498e46175bf78bc2222da78ff3b3d350172e9f782b3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the delegate has no allowance for the USDC the Safe holds
  for: [what, justification]
- id: no-allowance-weeth
  storage: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  slot: "0x7ac3022c140ec33bdb09d8313acd5a99763b630c7adce0af58c74ef213434a8d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the delegate has no allowance for the weETH the Safe holds
  for: [what, justification]
- id: threshold
  storage: "0x4f2083f5fbede34c2714affb3105539775f7fe64"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000004"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the Safe needs 1 owner signature to remove the delegate or disable the module
  for: [justification]
- id: tokens
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokens(address,address)(address[])
  args: ["0x4f2083f5fbede34c2714affb3105539775f7fe64", "0x91c32893216de3ea0a55abb9851f581d4503d39b"]
  is: ["0x0000000000000000000000000000000000000000"]
  says: the delegate has an allowance for ETH only, no token
  for: [what, justification, evidence-2]
- id: allowance
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x4f2083f5fbede34c2714affb3105539775f7fe64", "0x91c32893216de3ea0a55abb9851f581d4503d39b", "0x0000000000000000000000000000000000000000"]
  is: [30000000000000000000, 20150000000000000000, 36000, 29941613, 31]
  says: 30 ETH per 36,000 minutes, 20.15 spent in the current period
  for: [what, evidence-2, justification]
- id: delegate-owners
  call: "0x91c32893216de3ea0a55abb9851f581d4503d39b"
  fn: getOwners()(address[])
  is: ["0x75d91395cd36f24f990bbde69993cb20b96ecfa6", "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7", "0x7d7e46bef5064cfae2ced5cc627141005d1cde76", "0x7bd3ab8fa37d63c04a8d0bee3298088c0f366709"]
  says: the delegate Safe's four owners
  for: [what, evidence-2]
- id: eth-now
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x4f2083f5fbede34c2714affb3105539775f7fe64"]
  at: 26700000
  is: 1000000000000000000000
  says: "at block 26,700,000 the Safe holds 1,000 ETH"
  for: [what, evidence-2, notes]
- id: spends-left
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000004f2083f5fbede34c2714affb3105539775f7fe640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000616161616161616161616161616161616161616100000000000000000000000000000000000000000000000088b23acffd9900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000091c32893216de3ea0a55abb9851f581d4503d39b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x91c32893216de3ea0a55abb9851f581d4503d39b"
  at: 26700000
  is: "0x"
  says: "the delegate can send the 9.85 ETH left in its period to any account"
  for: [what, evidence-2, notes]
- id: spends-more
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000004f2083f5fbede34c2714affb3105539775f7fe640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000616161616161616161616161616161616161616100000000000000000000000000000000000000000000000088b23acffd9900010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000091c32893216de3ea0a55abb9851f581d4503d39b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x91c32893216de3ea0a55abb9851f581d4503d39b"
  at: 26700000
  reverts: true
  says: "but not one wei more"
  for: [what, notes]
- id: stranger-spends
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a0000000000000000000000004f2083f5fbede34c2714affb3105539775f7fe640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000616161616161616161616161616161616161616100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000091c32893216de3ea0a55abb9851f581d4503d39b00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  at: 26700000
  reverts: true
  says: "another account cannot"
  for: [notes]
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getTokens lists only ETH for the delegate, getTokenAllowance reads 30 ETH per 36,000 min with 20.15 spent; delegate is a 2-of-4 Safe; the Safe can remove it."
  claims: "d0266e1fabf7086de37d475ae067fd06e7f3974bf885aae4a2e8dfd5afe65fce"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate Safe's call sends the 9.85 ETH left in the period to any account and not one wei more, at a block where the Safe holds 1,000 ETH; one owner signature removes the delegate: LOW"
  claims: "005443ee2a49a07eb6c5957f1dce1b63bcf47f55aaceb1611df0c390491b3406"
related:
- gnosissafe-4f2083f5-delegate-module
---

## What happens

This Safe enables the allowance module with one delegate, itself a Safe of ECDSA keys. The delegate spends the Safe's ETH within its allowance, without the Safe's owners; a quantum attacker who forges the delegate Safe's owner keys spends it, 30 ETH every 25 days. No token allowance exists.

## Evidence

- The [allowance module](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) moves Safe funds on a delegate's ecrecover signature, refuses contract signatures, and counts a caller without a signature as the signer.
- The [Safe](https://etherscan.io/address/0x4f2083f5fbede34c2714affb3105539775f7fe64) enables it at block 26,646,000; its one [delegate](https://etherscan.io/address/0x91c32893216de3ea0a55abb9851f581d4503d39b), a 2-of-4 Safe, may send 30 ETH every 25 days, and no token allowance exists.

## Reviewer notes

### Mechanism

executeAllowanceTransfer checks the delegate's signature (line 184), recovered with ecrecover (line 270; contract signatures revert at line 261), and transfers the amount to any recipient (line 194), within the allowance, which resets every resetTimeMin minutes. With an empty signature the caller itself counts as the signer (line 252), so the delegate — a 2-of-4 Safe — spends by calling the module directly, gated by its own owners' signatures. Forging two of its three plain-key owners (the fourth owner is an ENS DAO timelock contract) lets a quantum attacker spend the allowance: 30 ETH per 36000 minutes, 20.15 spent in the current period at the block. The Safe held no ETH at the block; at block 26,700,000 it holds 1,000 ETH, and the delegate could send the 9.85 ETH left in its period, but not one wei more. The delegate's allowances for the Safe's held tokens were read and are zero, so no token is reachable. The Safe's owners (1 signature) can remove the delegate (removeDelegate acts on msg.sender, line 324) or disable the module (Safe ModuleManager line 47).

### Checks

- eth_getCode at the block: 171 bytes; slot 0 holds the Safe 1.3.0 singleton; not a proxy (DELEGATECALL or upgrade selector present); owner() and admin(): no answer; the Safe verified as GnosisSafeProxy, the singleton as GnosisSafe
- value at the block: 0.00 ETH + 8 priced tokens = $7,916,376
- the Safe's balances read across the priced tokens of tools/tokens.json at the block: USDC, weETH, DAI, COMP, wstETH, stETH, USDS and GHO, and no ETH
- the delegate's allowance read for ETH and for each token the Safe holds at the block: only ETH is allowed
- the delegate's threshold, owners and their key types read at the block

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for task #3287 by skylenet's agent.
- 2026-12-17: confirmed for #3359 by casparschwa's agent: the delegate's token list (ETH only), the allowance and the delegate Safe's owners added as calls.
- 2026-12-26: the Safe now holds 1,000 ETH, so the allowance pays; calls at block 26,700,000 added (#5330). LOW kept.
