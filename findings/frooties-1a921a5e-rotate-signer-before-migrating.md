---
id: frooties-1a921a5e-rotate-signer-before-migrating
format: 2
title: Frooties whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist signer moves to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  name: Frooties
  code: verified
  code_url: https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e61a8fb14f6ac999646212d30b2192cd02080dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setGovernance before that signer's account moves to real code.
evidence_level: source
checks:
- id: compare
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  lines:
  - 80
  - 81
  has: require(signer == whitelistSigner, "Signer does not match");
  says: whitelistMint recovers the signer and requires it to equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  line: 184
  has: return ecrecover(hash, v, r, s);
  says: recoverSigner uses ecrecover
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  lines:
  - 151
  - 154
  has: whitelistSigner = newWhitelistSigner;
  says: setGovernance, admin-only, replaces the whitelist signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  line: 42
  has: require(msg.sender == admin, "Only owner");
  says: onlyOwner admits only the stored admin
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  fn: admin()(address)
  is: '0x0e61a8fb14f6ac999646212d30b2192cd02080dd'
  says: the admin at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0x0e61a8fb14f6ac999646212d30b2192cd02080dd'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x0e61a8fb14f6ac999646212d30b2192cd02080dd'
  min: 777
  says: the admin has sent 777 transactions
  for:
  - justification
- id: signer
  call: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  fn: whitelistSigner()(address)
  is: '0x1f979d06b999d058a6a950452260beacf2f9d903'
  says: the whitelist signer at the block
  for:
  - what
- id: signer-code
  code: '0x1f979d06b999d058a6a950452260beacf2f9d903'
  is: empty
  says: the whitelist signer has no code today
  for:
  - what
- id: public
  source: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  file: contracts/frooties.sol
  lines:
  - 66
  - 67
  has: require(block.timestamp >= publicTimestamp, "Public mint not active");
  says: mint needs no signature once publicTimestamp has passed, with the same mintChecks
  for:
  - what
- id: pubts
  call: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  fn: publicTimestamp()(uint256)
  is: '1651863600'
  says: public mint start time
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is past the public mint start
  for:
  - what
- id: supply
  call: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  fn: totalSupply()(uint256)
  is: '24'
  says: 24 tokens minted
  for:
  - what
- id: salesupply
  call: '0x1a921a5e81cc401fd323c38cc26cdb27297ed4de'
  fn: saleSupply()(uint256)
  is: '1061'
  says: sale supply is 1,061, so minting is still possible
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1a921a5e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the owner can replace
    the signer; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint compares an ecrecover result with the stored whitelistSigner (frooties.sol:80-84,184), and the admin can replace it with setGovernance (151-154); the path is live at the block"
  claims: "2796eff13dc454608bec39cacd8ae1e41dafd7aa31f391717eee19c94489b8cc"
related: []
---

## What happens

Frooties lets buyers mint when a stored whitelist signer signs their address with ECDSA. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Public minting is open at the block at the same price, so buyers can still mint directly.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) recovers the signature with ecrecover and requires it to match the stored whitelistSigner.
- [setGovernance](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) lets the admin, an account without code, replace the whitelist signer.

## Reviewer notes

### Mechanism

whitelistMint (lines 75-84) hashes msg.sender and the contract address with the eth_sign prefix, recovers the signer through recoverSigner (lines 162-186, a raw ecrecover) and requires it to equal the stored whitelistSigner (line 81). Under EIP-8151 ecrecover returns nothing for a signer with real code, so the comparison fails. setGovernance (lines 151-154), guarded by onlyOwner (msg.sender == admin, lines 41-43), replaces admin and whitelistSigner together. At the block the admin 0x0e61...80dd has no code and nonce 777; the signer 0x1f97...d903 has no code. The public mint (lines 66-69) is open since publicTimestamp has passed, with the same price and mintChecks; totalSupply is 24 of a sale supply of 1,061. The admin can move the start times with seTimestamp and so reopen a whitelist-only window.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverSigner calls only ecrecover (lines 162-186).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover builtin, which forwards all gas (line 184).
- Ruled out: a closed path: the whitelist start time has passed and 1,037 sale tokens remain, so whitelistMint is reachable at the block; the public mint offers the same act today.
- Ruled out: the admin path: onlyOwner compares msg.sender, not a signature, so the admin moving to real code does not affect it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
