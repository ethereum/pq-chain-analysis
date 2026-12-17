---
id: dystovesting-232ab8c3-vesting-signer
format: 2
title: DystoVesting registers any vesting amount one ECDSA signer key approves
status: confirmed
severity: MEDIUM
justification: A forged signer registers any vested amount and claims the pool; the owner can reclaim the tokens or upgrade.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6"
  name: "DystoVesting"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6#code
  proxy_of: "0xc9c3a6caa86df81d4d51e286b67fdc55be097229"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x63e0d0dda97df12fc7bba0c67377a5a6c3ed973b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the signer check to a post-quantum scheme, or reclaim the tokens first.
evidence_level: source
checks:
- id: recover
  source: "0xc9c3a6caa86df81d4d51e286b67fdc55be097229"
  file: "contracts/DystoVesting.sol"
  line: 88
  has: "require(signerAddress == ECDSA.recover(signedHash, signature), \"Invalid signature\");"
  says: "registration requires an ECDSA signature of the stored signer"
  for: [what, evidence-1, justification]
- id: amount
  source: "0xc9c3a6caa86df81d4d51e286b67fdc55be097229"
  file: "contracts/DystoVesting.sol"
  line: 103
  has: "beneficiary.vestedAmount = vestedAmount;"
  says: "the signed amount becomes the caller's vested amount"
  for: [what, evidence-1]
- id: pay
  source: "0xc9c3a6caa86df81d4d51e286b67fdc55be097229"
  file: "contracts/DystoVesting.sol"
  line: 203
  has: "token.transfer(msg.sender, unlockedTokens);"
  says: "claim pays the unlocked part from the pool"
  for: [what]
- id: set-signer
  source: "0xc9c3a6caa86df81d4d51e286b67fdc55be097229"
  file: "contracts/DystoVesting.sol"
  line: 267
  has: "function setSignerAddress(address _signerAddress) public onlyOwner {"
  says: "the owner can only store another signer address"
  for: [justification, action]
- id: reclaim
  source: "0xc9c3a6caa86df81d4d51e286b67fdc55be097229"
  file: "contracts/DystoVesting.sol"
  line: 285
  has: "function reclaimTokens() external onlyOwner {"
  says: "the owner can take all tokens out"
  for: [justification, action]
- id: signer
  call: "0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6"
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
  call: "0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6"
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
  call: "0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6"
  fn: dystoTokenAddress()(address)
  is: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  says: "the vested token"
  for: [what, notes]
- id: pool
  call: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  fn: balanceOf(address)(uint256)
  args: ["0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6"]
  is: 1252509126713167423041547
  says: "the contract holds 1,252,509.126713 DYSTO"
  for: [what, evidence-2, notes]
- id: symbol
  call: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  fn: symbol()(string)
  is: "DYSTO"
  says: "the token symbol"
  for: [notes]
- id: funding
  logs: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 20619784
  to: 20619784
  has: "e04f63e721a19093e8e2373d01c60817f1792d90"
  says: "the owner pushed the first 107,192.482797 DYSTO into the pool"
  for: [whose, notes]
- id: funding-2
  logs: "0xde466831fde62e5141d49ba9d962d3fa3fae466f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 21126546
  to: 21126546
  has: "6641404e74287eeeed343af3b19d1b35ea27e047"
  says: "a 2-of-3 Safe pushed 17,000,000 DYSTO into the pool"
  for: [whose, notes]
- id: registrations
  logs: "0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6"
  topic: "0x79e0330bdafcab433a3447a57510cdfbfb68eee1e5699724d03e59d32288395f"
  from: 21198925
  to: 21198925
  count: 1
  says: "a beneficiary registered a schedule (BeneficiaryInitialized)"
  for: [whose, notes]
- id: pa-owner
  call: "0x63e0d0dda97df12fc7bba0c67377a5a6c3ed973b"
  fn: owner()(address)
  is: "0x19fa2976a8d55a8d733da471d6dcc1a308572b72"
  says: "the owner of the proxy's admin, who can upgrade it"
  for: [action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: initializeBeneficiary stores the signed amount after ECDSA.recover equals signerAddress, and the funding, registration and pool checks re-ran ok at the block"
  claims: "b28aa81d6fc81d3b482f991c1e3a316b1fde7efbeaf04a52e822cbd9eb2bd9db"
related:
- dystovesting-232ab8c3-rotate-signer-before-migrating
---

## What happens

A beneficiary registers its own schedule, vested amount included, with a signature from one stored signer key checked by ECDSA. A quantum attacker with that key registers itself for any amount and claims the pool (1,252,509.126713 DYSTO).

## Evidence

- [initializeBeneficiary](https://etherscan.io/address/0xc9c3a6caa86df81d4d51e286b67fdc55be097229#code) stores the signed vestedAmount for the caller once ECDSA recovers signerAddress; claim pays it.
- [The signer](https://etherscan.io/address/0x1d9b16648d723d4d85d2d82d62844598e2060175) 0x1d9b1664 has no code; the contract holds 1,252,509.126713 DYSTO.

## Reviewer notes

### Mechanism

initializeBeneficiary hashes (msg.sender, initialRelease, vestedAmount, start, end, monthly percentage) as an eth_sign message and requires ECDSA.recover to equal signerAddress; it then stores those values for msg.sender, once per vesting type. claim pays the unlocked part with token.transfer from the contract's balance; no total of registered amounts is checked against it. setSignerAddress stores another ECDSA address; reclaimTokens lets the owner take every token out. The contract is a transparent proxy whose admin can upgrade it.

### Checks

- eth_getCode at block 26,641,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,641,000: 0xc9c3a6caa86df81d4d51e286b67fdc55be097229
- EIP-1967 admin slot at block 26,641,000: 0x63e0d0dda97df12fc7bba0c67377a5a6c3ed973b
- Sourcify/Blockscout/Routescan for 0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xc9c3a6caa86df81d4d51e286b67fdc55be097229: verified, name DystoVesting
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: signer 0x1d9b16648d723d4d85d2d82d62844598e2060175, owner 0xe04f63e721a19093e8e2373d01c60817f1792d90 (no code), token 0xde466831fde62e5141d49ba9d962d3fa3fae466f (DYSTO), 1,252,509.126713 DYSTO held (not priced, so value.usd reads 0).
- Ruled out: an ERC-1271 or other scheme on registration; ECDSA only.
- Same signer key as the other DystoVesting deployment (0x232ab8c3 / 0xa5b2a4da), different code.
- whose: the pool was deposited by the owner and a 2-of-3 Safe — a scan of the token's transfers into the contract
  over its whole life found only their five deposits, 21,379,780.26 DYSTO in all — and 124 beneficiaries registered
  schedules in its first month (the last at block 21,198,925), entitlements totalling 34,089,991 DYSTO, more than was
  ever deposited. Every token the contract holds is owed to registered beneficiaries' claims.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; whose read from the funding and registration scans (task #3245).
