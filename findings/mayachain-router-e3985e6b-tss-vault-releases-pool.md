---
id: mayachain-router-e3985e6b-tss-vault-releases-pool
format: 2
title: Router releases deposited tokens on one vault key
status: confirmed
severity: MEDIUM
justification: One secp256k1 key spends its token credit with no other check; the router cannot change, only be replaced.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  name: "MAYAChain_Router"
  project: mayachain
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe3985e6b61b814f7cdb188766562ba71b446b46d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 398028
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move deposits and the vault's credit to a new router that checks a post-quantum authorisation before releasing tokens.
evidence_level: source
checks:
- id: transferout-decrement
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 102
  has: "_vaultAllowance[msg.sender][asset] -= amount; // Reduce allowance"
  says: transferOut spends the caller's vault allowance, and nothing else gates the spend
  for:
  - evidence-1
  - justification
  - what
- id: transferout-fn
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 93
  has: function transferOut(address payable to, address asset, uint amount, string memory memo) public payable nonReentrant {
  says: any caller can call transferOut for any recipient
  for:
  - evidence-1
  - what
- id: deposit-credit
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 72
  has: "_vaultAllowance[vault][asset] += safeAmount; // Credit to chosen vault"
  says: deposits credit the chosen vault with the transferred amount
  for:
  - evidence-2
  - what
- id: managed-comment
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 16
  has: "// MAYAChain_Router is managed by MAYAChain Vaults"
  says: the router trusts MAYAChain's vault keys, and the verified source names the team
  for:
  - what
  - project
- id: vault-allowance
  call: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: vaultAllowance(address,address)(uint256)
  args: ["0xfab1eb69ff4aec9b32456c8f154d65e0b7836732", "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"]
  is: 97264764756
  says: this key holds a token credit it can spend in one call
  for:
  - evidence-2
- id: vault-allowance-usdt
  call: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: vaultAllowance(address,address)(uint256)
  args: ["0xfab1eb69ff4aec9b32456c8f154d65e0b7836732", "0xdAC17F958D2ee523a2206206994597C13D831ec7"]
  is: 12275057937
  says: this key also holds a spendable credit in the second token
  for:
  - evidence-2
- id: router-usdc-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xe3985e6b61b814f7cdb188766562ba71b446b46d"]
  is: 217958520266
  says: the router holds the first token in this amount
  for:
  - notes
- id: router-usdt-balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xe3985e6b61b814f7cdb188766562ba71b446b46d"]
  is: 176173257857
  says: the router holds the second token in this amount
  for:
  - notes
- id: usdc-symbol
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: symbol()(string)
  is: "USDC"
  says: the token at this address is named USDC
  for:
  - evidence-2
  - notes
- id: usdt-symbol
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: symbol()(string)
  is: "USDT"
  says: the token at this address is named USDT
  for:
  - evidence-2
  - notes
- id: vault-tx
  tx: "0x4f69f9ee6da571f6d3e1e44cacb6950d5765e4d692bbb330f7a0cbfbff581642"
  to: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  ok: true
  says: a transaction to the router succeeded shortly before the block
  for:
  - evidence-3
- id: vault-nonce
  nonce: "0xfab1eb69ff4aec9b32456c8f154d65e0b7836732"
  min: 1
  says: the vault key that signs today has signed on chain
  for:
  - evidence-1
- id: vault-code
  code: "0xfab1eb69ff4aec9b32456c8f154d65e0b7836732"
  is: empty
  says: the key is a plain account (no code), so its authorisation is one secp256k1 signature
  for:
  - justification
- id: no-owner
  selector: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: owner()
  absent: true
  says: the router has no owner function
  for:
  - admin
- id: no-transferownership
  selector: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: transferOwnership(address)
  absent: true
  says: the router has no way to change an owner
  for:
  - admin
- id: gate-nonvault
  call: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: transferOut(address,address,uint256,string)
  args: ["0x0000000000000000000000000000000000000001", "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48", 1, "x"]
  from: "0x0000000000000000000000000000000000000002"
  reverts_with: "0x4e487b710000000000000000000000000000000000000000000000000000000000000011"
  says: an account with no credit cannot release tokens, so the credit is the only gate
  for:
  - what
  - justification
- id: return-assets
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 131
  has: function returnVaultAssets(address router, address payable asgard, Coin[] memory coins, string memory memo) external payable nonReentrant {
  says: a vault can move its credit to another router, which is the only way off this one
  for:
  - action
  - justification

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
  note: "tools/verify_card.py, another model, from --prepare: transferOut (MAYAChain_Router.sol:93-103) spends _vaultAllowance[msg.sender] to any recipient; key 0xfab1eb69 is a plain account, nonce 3195, credit 97,264 USDC; no pause or owner in source."
  claims: "89921dfbfd62d53df8fb6a0df0e2437531aba772a5a13379b38bd6ae1ad97e25"
related: []
---

## What happens

Users deposit ERC-20 tokens into this router, which credits them to a vault address. That address's key calls transferOut, which spends its credit with no other check. Whoever holds or recovers that one key can send its credit anywhere.

## Evidence

- [transferOut spends the caller's credit](https://etherscan.io/address/0xe3985e6b61b814f7cdb188766562ba71b446b46d#code) and checks nothing else.
- [This plain-account key holds a spendable credit](https://etherscan.io/address/0xe3985e6b61b814f7cdb188766562ba71b446b46d#code) in USDC and USDT, and has sent transactions.
- [A successful transaction to the router](https://etherscan.io/tx/0x4f69f9ee6da571f6d3e1e44cacb6950d5765e4d692bbb330f7a0cbfbff581642) shortly before the block.

## Reviewer notes

### Mechanism

deposit (line 63) pulls the token and credits _vaultAllowance[vault][asset] (line 72). transferOut (line 93) is open to any caller; for tokens it subtracts _vaultAllowance[msg.sender][asset] (line 102) and pays any recipient (line 103), so the key behind the credit is the only gate (gate-nonvault: a caller with no credit reverts with an arithmetic panic). The key 0xfab1eb69... is a plain account (vault-code) with nonce 3,195 at the block (vault-nonce), so its public key is on chain. The code has no owner, pause or signature check (no-owner, no-transferownership; the zero EIP-1967 slots and the absent pause selectors were read by hand). returnVaultAssets (line 131) lets a vault move its credit to another router.

### Checks

- Router holds 217,958 USDC and 176,173 USDT; this key's credit is 97,264 USDC and 12,275 USDT (vault-allowance); the rest belongs to other vault addresses not read here.
- Live: no pause exists, the key's credit is non-zero, and a transaction to the router succeeded 22 blocks before.
- Not shown by a check: that the transaction was a transferOut by this key (the tx kind reads only to and ok).
- ETH path of transferOut forwards the caller's own msg.value; no allowance is involved, so no finding there.

- Rating: impact: a CRQC holder with the key spends its credit. Who can fix: the contract is immutable with no admin, so only the vault operator can act, by moving the credit to a new router (return-assets) and users depositing there: a new deployment users move to. Rate by the fix: MEDIUM, kept.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
- 2026-12-12: #2063: added USDT credit check and USDC/USDT symbol checks; re-read at the block; removed team, chain and API claims no check reads, pool-wide wording and the unbacked transaction-sender claim; added gate and return-assets checks; rating kept MEDIUM.
- 2026-12-12: #2063: second reader confirmed after an independent reviewer pass.
