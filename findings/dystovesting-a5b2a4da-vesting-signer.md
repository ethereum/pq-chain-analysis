---
id: dystovesting-a5b2a4da-vesting-signer
format: 2
title: DystoVesting registers any vesting amount one ECDSA signer key approves
status: confirmed
severity: MEDIUM
justification: A forged signer registers any vested amount and claims the pool; the owner can reclaim the tokens, then redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  name: "DystoVesting"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe04f63e721a19093e8e2373d01c60817f1792d90"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy with a post-quantum check of the signer before depositing again.
evidence_level: source
checks:
- id: recover
  source: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  file: "contracts/DystoVesting.sol"
  line: 87
  has: "require(signerAddress == ECDSA.recover(signedHash, signature), \"Invalid signature\");"
  says: "registration requires an ECDSA signature of the stored signer"
  for: [what, evidence-1, justification]
- id: amount
  source: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  file: "contracts/DystoVesting.sol"
  line: 102
  has: "beneficiary.vestedAmount = vestedAmount;"
  says: "the signed amount becomes the caller's vested amount"
  for: [what, evidence-1]
- id: pay
  source: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  file: "contracts/DystoVesting.sol"
  line: 157
  has: "token.transfer(msg.sender, unlockedTokens);"
  says: "claim pays the unlocked part from the pool"
  for: [what]
- id: set-signer
  source: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  file: "contracts/DystoVesting.sol"
  line: 221
  has: "function setSignerAddress(address _signerAddress) public onlyOwner {"
  says: "the owner can only store another signer address"
  for: [justification, action]
- id: reclaim
  source: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  file: "contracts/DystoVesting.sol"
  line: 239
  has: "function reclaimTokens() external onlyOwner {"
  says: "the owner can take all tokens out"
  for: [justification, action]
- id: signer
  call: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  fn: signerAddress()(address)
  is: "0x1d9b16648d723d4d85d2d82d62844598e2060175"
  says: "the stored signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0x1d9b16648d723d4d85d2d82d62844598e2060175"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: owner
  call: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  fn: owner()(address)
  is: "0xe04f63e721a19093e8e2373d01c60817f1792d90"
  says: "the owner, who can reclaim the tokens"
  for: [action, notes]
- id: owner-code
  code: "0xe04f63e721a19093e8e2373d01c60817f1792d90"
  is: empty
  says: "the owner is an account without code"
  for: [notes]
- id: token
  call: "0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"
  fn: dystoTokenAddress()(address)
  is: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  says: "the vested token"
  for: [what, notes]
- id: pool
  call: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  fn: balanceOf(address)(uint256)
  args: ["0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1"]
  is: 0
  says: "the contract holds 0 DYSTO"
  for: [what, evidence-2, notes]
- id: symbol
  call: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  fn: symbol()(string)
  is: "DYSTO"
  says: "the token symbol"
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the registration path and signer match the verified source, the pool check reads 0 DYSTO, and every check re-ran ok at the block"
  claims: "f9ec3d80f2eb4a5cd85a33625f23208fc0c03a9360ad0cdc5dc358ebb8b04af9"
related:
- dystovesting-a5b2a4da-rotate-signer-before-migrating
---

## What happens

A beneficiary registers its own schedule, vested amount included, with a signature from one stored signer key checked by ECDSA. A quantum attacker with that key registers itself for any amount and claims whatever is deposited (the contract holds no DYSTO).

## Evidence

- [initializeBeneficiary](https://etherscan.io/address/0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1#code) stores the signed vestedAmount for the caller once ECDSA recovers signerAddress; claim pays it.
- [The signer](https://etherscan.io/address/0x1d9b16648d723d4d85d2d82d62844598e2060175) 0x1d9b1664 has no code; the contract holds 0 DYSTO.

## Reviewer notes

### Mechanism

initializeBeneficiary hashes (msg.sender, initialRelease, vestedAmount, start, end, monthly percentage) as an eth_sign message and requires ECDSA.recover to equal signerAddress; it then stores those values for msg.sender, once per vesting type. claim pays the unlocked part with token.transfer from the contract's balance; no total of registered amounts is checked against it. setSignerAddress stores another ECDSA address; reclaimTokens lets the owner take every token out. The contract is not a proxy.

### Checks

- eth_getCode at block 26,641,000: 10,439 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0xe04f63e721a19093e8e2373d01c60817f1792d90
- Sourcify/Blockscout/Routescan for 0xa5b2a4da8610fbaaf364fca750dbe6dfa0004aa1: verified, name DystoVesting
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: signer 0x1d9b16648d723d4d85d2d82d62844598e2060175, owner 0xe04f63e721a19093e8e2373d01c60817f1792d90 (no code), token 0xde466831fde62e5141d49ba9d962d3fa3fae466f (DYSTO), 0 DYSTO held (not priced, so value.usd reads 0).
- Ruled out: an ERC-1271 or other scheme on registration; ECDSA only.
- Same signer key as the other DystoVesting deployment (0x232ab8c3 / 0xa5b2a4da), different code.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed (task #3245).
