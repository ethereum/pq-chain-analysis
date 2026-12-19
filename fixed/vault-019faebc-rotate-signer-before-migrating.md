---
id: vault-019faebc-rotate-signer-before-migrating
format: 2
title: 'Vault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Withdraw is shut at the block (no tokens held). A deposit refills it; then a signer with real code breaks withdrawals.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x019faebc3f64e87be910bfb10a2cfd6572b6d28a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6524bf30e2c3207b5bbecc876fa412c8b4bbd064'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  file: contracts/bridge/Vault.sol
  line: 90
  has: 'require(signer == ECDSA.recover(ethSignedMessageHash, signature), "Vault: Invalid signature");'
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  file: contracts/bridge/Vault.sol
  line: 150
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: amount-condition
  source: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  file: contracts/bridge/Vault.sol
  line: 85
  has: 'require(amount > 0, "Vault: Withdraw amount must be larger than zero");'
  says: withdraw refuses a zero amount
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pays-token
  source: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  file: contracts/bridge/Vault.sol
  line: 92
  has: token.safeTransfer(_msgSender(), amount);
  says: withdraw pays the amount in its one token
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: token
  call: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  fn: token()(address)
  is: '0x5e413cb9c2485bd17da39e0a01c305a996203288'
  says: the token at the block is LEET
  for:
  - what
  - evidence-3
  - notes
- id: balance-now
  call: '0x5e413cb9c2485bd17da39e0a01c305a996203288'
  fn: balanceOf(address)(uint256)
  args: ['0x019faebc3f64e87be910bfb10a2cfd6572b6d28a']
  is: 0
  says: the vault holds no LEET at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: transfer-fails
  call: '0x5e413cb9c2485bd17da39e0a01c305a996203288'
  fn: transfer(address,uint256)(bool)
  args: ['0x000000000000000000000000000000000000dead', 1]
  from: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: a transfer of any positive amount from the vault reverts at the block
  for:
  - what
  - justification
  - notes
- id: not-paused
  call: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: deposit
  source: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  file: contracts/bridge/Vault.sol
  line: 73
  has: function deposit(uint256 amount) public whenNotPaused {
  says: anyone can deposit LEET into the vault
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: set-token
  source: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  file: contracts/bridge/Vault.sol
  line: 139
  has: function setToken(address _token) external onlyOwner {
  says: the owner can change the token it pays
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x019faebc3f64e87be910bfb10a2cfd6572b6d28a'
  fn: owner()(address)
  is: '0x6524bf30e2c3207b5bbecc876fa412c8b4bbd064'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - notes
- id: owner-code
  code: '0x6524bf30e2c3207b5bbecc876fa412c8b4bbd064'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x6524bf30e2c3207b5bbecc876fa412c8b4bbd064'
  min: 1
  says: the owner's account has sent transactions
  for:
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (Vault.sol:90) accepts only the stored signer through ECDSA with no 1271 selector; onlyOwner setSigner (line 150) replaces it, and the owner is a live EOA (nonce 39)"
  claims: "329fff8f0b797f5490538397ef10acc9fedb6ab96933ac16427fd99f7bcc89bf"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Vault.sol:90) accepts only the stored signer via ECDSA.recover, no 1271 selector; onlyOwner setSigner (line 150) replaces it; balance 0 but deposit (line 73) refills it"
  claims: "178d9f718f29b7b0c4b5811b40de33d63d76f69918bf07b0b3b8d16a3b39ffc5"
related: []
---

## What happens

Vault checks the stored signer's ECDSA signature for withdrawals, but they are shut at the block: it holds none of LEET, the one token it pays, and a withdrawal must be above zero. Anyone can deposit LEET to refill it; then a signer with real code breaks withdrawals. setSigner replaces the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x019faebc3f64e87be910bfb10a2cfd6572b6d28a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [deposit and setSigner](https://etherscan.io/address/0x019faebc3f64e87be910bfb10a2cfd6572b6d28a#code): anyone can deposit LEET; only the owner can replace the signer.
- withdraw pays a positive amount of [LEET](https://etherscan.io/token/0x5e413cb9c2485bd17da39e0a01c305a996203288), and the vault holds none of it at the block.

## Reviewer notes

### Mechanism

withdraw (contracts/bridge/Vault.sol, line 84) recovers a signer on line 90 and tests it on line 90 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/bridge/Vault.sol, line 150) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- The signature path is dormant: withdraw requires amount > 0 (line 85) and pays it in token() with safeTransfer (line 92); token() is LEET 0x5e413cb9c2485bd17da39e0a01c305a996203288, the vault's LEET balance is 0 at the block, and a transfer of 1 from the vault reverts. The vault is not paused. Anyone can refill it through deposit (line 73), and the owner 0x6524bf30e2c3207b5bbecc876fa412c8b4bbd064, an account without code that has sent transactions, can also change the token with setToken (line 139); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the empty token balance and that any deposit refills it; migration notice and rating stand.
