---
id: thorchain-router-d37bbe57-tss-vault-releases-pool
format: 2
title: THORChain router pays ERC-20 out on a vault key's call
status: confirmed
severity: MEDIUM
justification: Pooled deposits; a forged vault key takes its credit. The fix needs vaults to churn credit or move to a new router.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  name: "THORChain_Router"
  project: thorchain
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 6649933
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Churn vault credit to addresses that authorise with a post-quantum scheme, or move it to a router that checks one.
evidence_level: source
checks:
- id: transferout-fn
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 107
  has: function transferOut(address payable to, address asset, uint amount, string memory memo) public payable nonReentrant {
  says: any caller can call transferOut, naming any recipient
  for: [evidence-1, what]
- id: transferout-decrement
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 116
  has: "_vaultAllowance[msg.sender][asset] -= amount; // Reduce allowance"
  says: transferOut spends the caller's own credit and checks nothing else about the caller
  for: [evidence-1, justification, what]
- id: transferout-pays
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 117
  has: '"transfer(address,uint256)" , to, amount'
  says: the token is then sent to the recipient the caller named
  for: [evidence-1, what]
- id: deposit-credit
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 85
  has: "_vaultAllowance[vault][asset] += safeAmount; // Credit to chosen vault"
  says: a deposit credits the vault address the depositor chose with what was transferred in
  for: [what, evidence-2]
- id: transfer-allowance
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 94
  has: function transferAllowance(address router, address newVault, address asset, uint amount, string memory memo) external nonReentrant {
  says: a vault can move its credit to another vault address, or to another router
  for: [action, justification, notes]
- id: return-vault-assets
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 145
  has: function returnVaultAssets(address router, address payable asgard, Coin[] memory coins, string memory memo) external payable nonReentrant {
  says: a vault can return its credit to another vault address, or to another router
  for: [action, justification, notes]
- id: adjust-allowances
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 176
  has: _vaultAllowance[msg.sender][_asset] -= _amount;
  says: moving credit between vaults is also authorised only by the caller's address
  for: [notes]
- id: managed-comment
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 21
  has: "// THORChain_Router is managed by THORChain Vaults"
  says: the source names the contract and says THORChain vaults manage it
  for: [what, project]
- id: vault-allowance-a
  call: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: vaultAllowance(address,address)(uint256)
  args: ["0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd", "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"]
  is: 599188013974
  says: this vault address holds credit for the token at the block
  for: [evidence-2]
- id: vault-allowance-b
  call: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: vaultAllowance(address,address)(uint256)
  args: ["0x5eff2b6656ce2fce45962096c578674d56fc48b8", "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"]
  is: 527174690496
  says: a second vault address holds its own credit for the same token
  for: [evidence-2]
- id: router-token-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"]
  is: 3278826744767
  says: the router holds more of this token than either vault's credit, so each key is one share of the pool
  for: [evidence-2, justification]
- id: vault-nonce
  nonce: "0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd"
  min: 1
  says: the vault address has sent transactions, so its public key is on chain
  for: [evidence-1]
- id: vault-code
  code: "0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd"
  is: empty
  says: the vault address is an ordinary key with no code, so one secp256k1 signature authorises its calls
  for: [evidence-1, justification]
- id: vault-b-nonce
  nonce: "0x5eff2b6656ce2fce45962096c578674d56fc48b8"
  min: 1
  says: the second vault address has sent transactions too
  for: [evidence-2]
- id: vault-b-code
  code: "0x5eff2b6656ce2fce45962096c578674d56fc48b8"
  is: empty
  says: the second vault address is an ordinary key with no code
  for: [evidence-2]
- id: vault-transfer-out
  logs: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  topic: "0xa9cd03aa3c1b4515114539cd53d22085129d495cb9e9f9af77864526240f1bf7"
  topics: ["0x0000000000000000000000003ddae0f14c1d6432226eb1ac0398ef8c0e0176dd"]
  from: 26609001
  to: 26610000
  min: 1
  says: the vault address called transferOut in the 1,000 blocks to the pinned block, so the path is in use
  for: [evidence-3, notes]
- id: vault-b-transfer-out
  logs: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  topic: "0xa9cd03aa3c1b4515114539cd53d22085129d495cb9e9f9af77864526240f1bf7"
  topics: ["0x0000000000000000000000005eff2b6656ce2fce45962096c578674d56fc48b8"]
  from: 26609001
  to: 26610000
  min: 1
  says: the second vault address called transferOut in the same blocks
  for: [evidence-2, notes]
- id: vault-tx
  tx: "0xc93baa359f4cf5d5315296402f9d46afff109b9f54cb7c35168900d78d86273d"
  to: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  ok: true
  says: the vault address called the router in a transaction shortly before the pinned block
  for: [evidence-3]
- id: no-transfer-allowance-logs
  logs: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  topic: "0x05b90458f953d3fcb2d7fb25616a2fddeca749d0c47cc5c9832d0266b5346eea"
  from: 26609001
  to: 26610000
  count: 0
  says: no credit was moved between vaults or routers in these blocks
  for: [notes]
- id: no-vault-transfer-logs
  logs: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  topic: "0x281daef48d91e5cd3d32db0784f6af69cd8d8d2e8c612a3568dca51ded51e08f"
  from: 26609001
  to: 26610000
  count: 0
  says: no credit was moved between vaults or routers in these blocks
  for: [notes]
- id: no-proxy
  storage: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [admin, proxy_of]
- id: no-proxy-admin
  storage: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [admin]
- id: no-owner
  selector: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: owner()
  absent: true
  says: the router has no owner function
  for: [admin]
- id: no-transferownership
  selector: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: transferOwnership(address)
  absent: true
  says: the router has no way to change an owner
  for: [admin]
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferOut (THORChain_Router.sol:107-122) pays from _vaultAllowance[msg.sender] with no signature or pause; vault keys are code-less EOAs with nonces, live (65/71 TransferOut logs)."
  claims: "dc49932354e1e34b774cced3226f81252b9593b016b8d54e8acc95c4adf347b7"
related: []
---

## What happens

Users deposit ERC-20 here and the router credits the vault address they chose. transferOut pays any recipient from the calling vault's credit and checks no signature. A vault is an ordinary key: whoever recovers it can spend that vault's credit.

## Evidence

- [transferOut spends the caller's credit](https://etherscan.io/address/0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146#code) and pays any recipient; the caller is a key with no code.
- [Each vault key holds its own credit](https://etherscan.io/address/0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146#code), one share of what the router holds of a token; two such keys are read.
- [A vault key called the router](https://etherscan.io/tx/0xc93baa359f4cf5d5315296402f9d46afff109b9f54cb7c35168900d78d86273d) shortly before the block.

## Reviewer notes

### Mechanism

deposit (line 85) credits _vaultAllowance[vault][asset]. transferOut (107-122) decrements _vaultAllowance[msg.sender][asset] (116) and pays the recipient the caller names (117); nothing else gates an ERC-20 release, so the router verifies no signature: the vault key is simply the caller, and its public key is on chain from its past transactions (vault-nonce, vault-code). A holder of that key spends that vault's credit only, not the whole pool: several vault addresses hold credit (vault-allowance-a, -b) and the router holds more than either (router-token-balance). The ETH branch of transferOut checks nothing but moves only the caller's own msg.value.

### Checks

- Rating, quantum-exposure steps: (1) impact: a CRQC holder of a vault key takes that vault's credit in every token. (2) Who can fix: the vault itself, through transferAllowance (94) or returnVaultAssets (145), moves credit to another vault address or another router; the router has no owner, admin or proxy slot (no-proxy, no-proxy-admin, no-owner, no-transferownership), so the router cannot be changed. (3) The fix needs every vault to act, and either an address that authorises with a post-quantum scheme or a new router: a new deployment and several parties, MEDIUM. (4) Who changes the verification is established from source (transfer-allowance, return-vault-assets). (5) No statement from the team is used.
- Rule 6, live: both vault keys called transferOut in the 1,000 blocks to the pinned block (vault-transfer-out, vault-b-transfer-out); the router has no pause. The contract is not shown retired: no transferAllowance or VaultTransfer logs were found in the same blocks.
- A key-held vault address with no code is out of scope on its own; the router is in scope because it holds users' tokens and releases them on that caller alone.
- The "current vault" claim of the first draft rested on a team API that could not be reached; it is dropped. Which vaults the team treats as current is not established here.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
- 2026-12-12: #2063: re-read; claim narrowed from "the pool" to each vault key's own credit; team-API ref check and unread "current vault" claim dropped; added proxy-slot, second-vault, balance, logs and tx checks; the old tx cited was 17 days before the block, replaced; rating MEDIUM kept by the steps in Checks.
- 2026-12-12: #2063: second reader confirmed after an independent reviewer pass.
