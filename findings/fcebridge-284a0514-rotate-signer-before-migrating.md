---
id: fcebridge-284a0514-rotate-signer-before-migrating
format: 2
title: FCEM bridge stops minting if its validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator moves to real code, and the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  name: FCEBridge
  code: verified
  code_url: https://etherscan.io/address/0x284a0514f7a7e000030d3023c289f2c1326468c5#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the validator with setBridgeValidator before the validator's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  file: contracts/FCEBridge.sol
  line: 129
  has: address addr = ecrecover(hashMessage(message), v, r, s);
  says: checkSign recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  file: contracts/FCEBridge.sol
  line: 131
  has: if(addr == bridgeValidators[chainIdTo]) {
  says: the recovered address must equal the stored validator of the destination chain
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  file: contracts/FCEBridge.sol
  lines:
  - 180
  - 188
  has: IERC20BurnableMintable(tokenTo).mint(recipient, amount);
  says: redeem requires checkSign and then mints the token to the recipient
  for:
  - what
- id: setter
  source: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  file: contracts/FCEBridge.sol
  lines:
  - 209
  - 210
  has: bridgeValidators[chainId] = newValidator;
  says: setBridgeValidator, gated by the default admin role, replaces the validator
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5558bc04c0c6c2d1bfa1e34f4719595a5dee9f07'
  is: true
  says: the deployer's account holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: validator
  call: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  fn: bridgeValidators(uint256)(address)
  args:
  - 1
  is: '0xeaa541af041dd602136be1921356bff99339c80f'
  says: the validator for Ethereum redeems
  for:
  - what
- id: vcode
  code: '0xeaa541af041dd602136be1921356bff99339c80f'
  is: empty
  says: the validator's account has no code at the block
  for:
  - what
- id: open
  call: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  fn: isFCEBridgeAvailable()(bool)
  is: true
  says: the bridge is available at the block
  for:
  - what
- id: minter
  call: '0x5df5cd347ff2754e0dcd720be9b0123848a1aa0d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3496e2e73c4d42b75d702e60d9e48102720b8691234415963a5a857b86425d07'
  - '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  is: true
  says: the bridge holds the role that the Wrapped FCEM-ETH token's mint requires
  for:
  - what
- id: tokname
  call: '0x5df5cd347ff2754e0dcd720be9b0123848a1aa0d'
  fn: name()(string)
  is: Wrapped FCEM-ETH
  says: the token the bridge mints on Ethereum
  for:
  - what
- id: route-open
  call: '0x284a0514f7a7e000030d3023c289f2c1326468c5'
  fn: isBridgeValid(uint256,uint256,address,address)(bool)
  args:
  - '11133111'
  - '1'
  - '0x23031b48810cda8efa758518f93fa9766d26f08d'
  - '0x5df5cd347ff2754e0dcd720be9b0123848a1aa0d'
  is: 'true'
  says: the route that redeems into Wrapped FCEM-ETH is valid at the block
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
- who: r-284a0514-b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FCE bridge redeem mints only on one stored validator''s ECDSA signature; the deployer holds the
    default admin role and can replace the validator; INFORMATIONAL notice. Correction: the card check found the
    open-route sentence unbacked; added an isBridgeValid check for the route into Wrapped FCEM-ETH, and a fresh
    refuter agrees'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSign (FCEBridge.sol:129-131) compares ecrecover with bridgeValidators[1], a codeless key; setBridgeValidator (209) is held by the deployer; bridge, route and minter role are live at the block."
  claims: "45582bdd3d1eee6c2ac916f1f162eb92beb882bdbe29ee5d3ad1173f7f7ac736"
related: []
---

## What happens

This bridge mints Wrapped FCEM-ETH on Ethereum when one stored validator key signs the redeem with ECDSA; the bridge is open at the block. If that key's account takes real code, redeems fail; an EIP-7702 delegation keeps working.

## Evidence

- [checkSign](https://etherscan.io/address/0x284a0514f7a7e000030d3023c289f2c1326468c5#code) recovers the signer with ecrecover and compares it with the stored validator for Ethereum.
- [setBridgeValidator](https://etherscan.io/address/0x284a0514f7a7e000030d3023c289f2c1326468c5#code) lets the default admin, held by the deployer's account, replace the validator.

## Reviewer notes

### Mechanism

redeem (FCEBridge.sol, lines 165-192) requires the bridge to be available and the route valid, then checkSign (lines 109-136) hashes the redeem fields with the personal-sign prefix, recovers the signer with ecrecover and compares it with bridgeValidators[chainid]; on success redeem mints tokenTo to the recipient. bridgeValidators[1] is 0xeaa541af041dd602136be1921356bff99339c80f, an account with no code and nonce 0 at the block. setBridgeValidator (lines 209-213), gated by DEFAULT_ADMIN_ROLE, replaces it; the deployer 0x5558bc04c0c6c2d1bfa1e34f4719595a5dee9f07 holds that role. The bridge holds the minter role of Wrapped FCEM-ETH (0x5df5cd347ff2754e0dcd720be9b0123848a1aa0d), and the route from chain 11133111 to Ethereum is valid.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: checkSign has none (lines 109-136).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 129).
- Ruled out: a direct mint without a signature: redeem is the only call to mint (line 188); swap burns without a signature (lines 143-163).
- Ruled out: copies: the code-copy table lists no other account running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
