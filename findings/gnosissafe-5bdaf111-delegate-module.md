---
id: gnosissafe-5bdaf111-delegate-module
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
  address: "0x5bdaf111601f62e2788127e55b23946bb49a936c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bdaf111601f62e2788127e55b23946bb49a936c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2706285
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
  call: "0x5bdaf111601f62e2788127e55b23946bb49a936c"
  fn: isModuleEnabled(address)(bool)
  args: ["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"]
  is: true
  says: the Safe has the allowance module enabled
  for: [what, evidence-2]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getDelegates(address,uint48,uint8)(address[],uint48)
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", 0, 50]
  is: [["0xc7fa4cd6652a4d80d175695a885546b2573b1268", "0xe177988cb94894e6e73f49559e424f5f2d773ea6", "0xd03ed3250c7cc8739f0dd37980938677e4ffa5d3", "0x462533e9ed74a4ddcedd1e681a32251861444fcb", "0x132ddca39c50d4aa187f2b2a9abcf688b5842070", "0xb549676f13391d57f41cf79091a78c275b21dcc7"], 0]
  says: the Safe has 6 delegates paid recurring ETH allowances from its own funds
  for: [what, evidence-2, whose]
- id: key-c7fa4cd6
  code: "0xc7fa4cd6652a4d80d175695a885546b2573b1268"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-c7fa4cd6-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", "0xc7fa4cd6652a4d80d175695a885546b2573b1268", "0x0000000000000000000000000000000000000000"]
  is: [5000000000000000000, 0, 43200, 29930669, 1]
  says: the delegate's allowance for ETH is 5 per 43200 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-e177988c
  code: "0xe177988cb94894e6e73f49559e424f5f2d773ea6"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-e177988c-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", "0xe177988cb94894e6e73f49559e424f5f2d773ea6", "0x0000000000000000000000000000000000000000"]
  is: [5000000000000000000, 0, 43200, 29930660, 1]
  says: the delegate's allowance for ETH is 5 per 43200 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-d03ed325
  code: "0xd03ed3250c7cc8739f0dd37980938677e4ffa5d3"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-d03ed325-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", "0xd03ed3250c7cc8739f0dd37980938677e4ffa5d3", "0x0000000000000000000000000000000000000000"]
  is: [5000000000000000000, 0, 43200, 29930659, 1]
  says: the delegate's allowance for ETH is 5 per 43200 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-462533e9
  code: "0x462533e9ed74a4ddcedd1e681a32251861444fcb"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-462533e9-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", "0x462533e9ed74a4ddcedd1e681a32251861444fcb", "0x0000000000000000000000000000000000000000"]
  is: [5000000000000000000, 0, 43200, 29930655, 1]
  says: the delegate's allowance for ETH is 5 per 43200 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-132ddca3
  code: "0x132ddca39c50d4aa187f2b2a9abcf688b5842070"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-132ddca3-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", "0x132ddca39c50d4aa187f2b2a9abcf688b5842070", "0x0000000000000000000000000000000000000000"]
  is: [25000000000000000000, 0, 10080, 29956614, 1]
  says: the delegate's allowance for ETH is 25 per 10080 minutes, 0 spent
  for: [evidence-2, notes]
- id: key-b549676f
  code: "0xb549676f13391d57f41cf79091a78c275b21dcc7"
  is: empty
  says: the delegate is a key with no code
  for: [what, evidence-2]
- id: allow-b549676f-0000
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: getTokenAllowance(address,address,address)(uint256[5])
  args: ["0x5bdaf111601f62e2788127e55b23946bb49a936c", "0xb549676f13391d57f41cf79091a78c275b21dcc7", "0x0000000000000000000000000000000000000000"]
  is: [100000000000000000000, 0, 10080, 29956611, 1]
  says: the delegate's allowance for ETH is 100 per 10080 minutes, 0 spent
  for: [evidence-2, justification, notes]
- id: threshold
  call: "0x5bdaf111601f62e2788127e55b23946bb49a936c"
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe needs 4 owner signatures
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
  note: "tools/verify_card.py, another model, from --prepare: the allowance claims hold: all six delegates' ETH allowances re-read at the block (5x5 per 30d, 25 and 100 per 7d), the module's transfer path matches its source, owners can remove it"
  claims: "68f611fb8bb45406b99817e2597281b40a974e45a47fa35d4b6151dc3b285dad"
related: []
---

## What happens

This Safe enables the allowance module and has 6 delegate keys. A delegate sends up to its recurring allowance out of the Safe on its own ECDSA signature, without the owners. A quantum attacker who recovers a delegate's key spends that allowance every period until the Safe removes the delegate.

## Evidence

- The [allowance module](https://etherscan.io/address/0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134#code) moves Safe funds on a delegate's ecrecover signature and refuses contract signatures.
- The [Safe](https://etherscan.io/address/0x5bdaf111601f62e2788127e55b23946bb49a936c) enables it at block 26,646,000; its six delegates may send 5 ETH every 30 days (four of them), 25 ETH every 7 days and 100 ETH every 7 days.

## Reviewer notes

### Mechanism

executeAllowanceTransfer checks the delegate's signature (line 184), recovered with ecrecover (line 270; v = 0 contract signatures revert), and transfers the amount to any recipient (line 194), within the allowance, which resets every resetTimeMin minutes. The delegates were read with getDelegates and each one's ETH allowance with getTokenAllowance; no delegate has a token allowance (the Safe's only other priced token is dust). A forged key moves at most its own allowance per period: 5 ETH every 30 days for four delegates, 25 ETH and 100 ETH every 7 days for the other two. The Safe's owners (4 signatures) can remove a delegate (removeDelegate acts on msg.sender, line 324), reset an allowance, or disable the module (Safe ModuleManager line 47). Unlike a recovery module, the delegate cannot replace the owners or take the whole wallet; it is bounded by its allowance.

### Checks

- eth_getCode at block 26,646,000: 171 bytes
- Safe proxy: slot 0 at block 26,646,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,646,000: no answer
- Sourcify/Blockscout/Routescan for 0x5bdaf111601f62e2788127e55b23946bb49a936c: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,646,000: 2,000.00 ETH + 1 priced token = $2,706,285
- token balances of the Safe read across the priced tokens of tools/tokens.json at block 26,646,000: only WETH (dust) beside the 2,000 ETH; the six delegates' WETH allowances were read and are zero

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for discover task #3207 by casparschwa's agent.
- 2026-12-17: confirmed by skylenet's agent (GLM): the two delegates the entry had not read carry 25 ETH per 7 days and 100 ETH per 7 days, both unspent; every delegate and allowance re-read at the block.
