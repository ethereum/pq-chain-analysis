---
id: precollateralizedminter-3a4f41da-signer-key
format: 2
title: One forgeable signing key can mint USDf without limit
status: confirmed
severity: LOW
justification: One forged key mints unlimited USDf; the admin Safe can revoke that key or this minter in one call.
category: quantum-exposure
pattern: PQ-4
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  name: PreCollateralizedMinter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Give USDf's minter role to a contract that checks post-quantum signatures, then revoke this one's.
evidence_level: executed
checks:
- id: recover
  source: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  file: src/PreCollateralizedMinter.sol
  line: 66
  has: require(hasRole(MINTER_ROLE, ECDSA.recover(hash, signature)), InvalidSignature());
  says: one ECDSA signature by a minter key is all the check there is
  for:
  - what
  - evidence-1
  - justification
- id: mint-line
  source: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  file: src/PreCollateralizedMinter.sol
  line: 69
  has: USDF.mint(params.recipient, params.amount);
  says: the signed amount is minted to the signed recipient
  for:
  - what
  - evidence-1
- id: key
  call: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x6cbf64be2af1faf2041c34c877eea7dc2c135dd9'
  is: true
  says: the key 0x6cbf64be may sign mints
  for:
  - what
  - evidence-1
- id: key-code
  code: '0x6cbf64be2af1faf2041c34c877eea7dc2c135dd9'
  is: empty
  says: that key is a plain account
  for:
  - what
  - evidence-1
- id: mint
  call: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  data: '0x5cec23e79c22ff5f21f0b81b113e63f7db6da94fedef11b2119b4088b89664fb9a3cb65800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414fe2de4aed1ea16999eacfa29598d8cbb1bff39861f3c5e6e450fd8bd5d2411638f9d5e1a0a177b54085a5e9f9de6afd7f5e705c57d8ad0195e39ebe2d376f6b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59':
      stateDiff:
        '0x1e6a53eca82026aa5f270b4edc12aca4371fe87f9ce564cfdc1e8e9fb13fad31': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key given the minter role, its signature mints 1 billion USDf, sent by any account
  for:
  - what
  - evidence-2
  - justification
- id: mint-no-role
  call: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  data: '0x5cec23e79c22ff5f21f0b81b113e63f7db6da94fedef11b2119b4088b89664fb9a3cb65800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000414fe2de4aed1ea16999eacfa29598d8cbb1bff39861f3c5e6e450fd8bd5d2411638f9d5e1a0a177b54085a5e9f9de6afd7f5e705c57d8ad0195e39ebe2d376f6b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: without the role, the same signature is refused
  for:
  - evidence-2
  - notes
- id: usdf-minter
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  is: true
  says: this contract holds USDf's minter role
  for:
  - what
  - evidence-3
- id: usdf-admin
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7'
  is: true
  says: the Safe 0x1e482b60 holds USDf's admin role
  for:
  - evidence-3
  - justification
  - action
- id: revoke-key
  call: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000006cbf64be2af1faf2041c34c877eea7dc2c135dd9'
  from: '0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7'
  is: 0x
  says: the Safe can revoke the key here
  for:
  - justification
  - evidence-3
- id: revoke-minter
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000003a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  from: '0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7'
  is: 0x
  says: the Safe can revoke this contract's minter role on USDf
  for:
  - justification
  - action
  - evidence-3
- id: grant-minter
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7'
  is: 0x
  says: and grant it to another account
  for:
  - action
  - justification
- id: supply
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: totalSupply()(uint256)
  is: 1464006261084939573644217127
  says: USDf supply at the block, the value named
  for:
  - whose
  - notes
- id: used
  tx: '0xee940407147c5314579dde43f3dd367a85055241adc8f8d7a349c1f8e9a98350'
  to: '0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'
  ok: true
  says: a mint through this contract 6,389 blocks before the block
  for:
  - notes
- {"id": "safe-no-key", "call": "0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"], "is": false, "says": "the Safe itself may not sign mints", "for": ["notes"]}
- {"id": "safe-admin", "call": "0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"], "is": true, "says": "the Safe is the admin of this contract", "for": ["notes"]}
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 66 requires an ECDSA-recovered MINTER_ROLE holder, line 69 mints signed amount; 1bn USDf mint passes with a test key, refused without; USDf supply 1.464B at 0.9958 feed is about $1.46B."
  claims: "03df900b387bfdec4af6785daeeda77371640434b5ed73711260906677e0f148"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 15 checks hold; hasRole reads the Safe 0x1e482b60 as admin without the mint-signer role, and key-code reads 0x6cbf64be as a plain account"
  claims: "1f44bb657ca691db80919af4cc668be4403e16db38d5d7c3355faf45b4adc360"
related:
- precollateralizedminter-3a4f41da-rotate-signer-before-migrating
---

## What happens

This contract mints USDf to whatever account and amount one ECDSA key has signed for, and anyone can submit the signature. A quantum attacker who derives that key can mint USDf without limit and sell it, at the cost of everyone who holds the token.

## Evidence

- [preCollateralizedMint](https://etherscan.io/address/0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59#code) mints the signed amount once ECDSA recovers a holder of the minter role; that holder is [one plain account](https://etherscan.io/address/0x6cbf64be2af1faf2041c34c877eea7dc2c135dd9).
- In a simulation, a test key given that role signs a mint of 1 billion USDf and [this contract](https://etherscan.io/address/0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59) runs it; without the role it is refused.
- [USDf](https://etherscan.io/address/0xfa2b947eec368f42195f24f36d2af29f7c24cec2) lets this contract mint; the [admin Safe](https://etherscan.io/address/0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7) can revoke that, or the key.

## Reviewer notes

### Mechanism

preCollateralizedMint (lines 43-71) checks the reference, amount, recipient, expiry and nonce, all chosen by the signer, then recovers the EIP-712 signer and requires MINTER_ROLE (66), and calls USDf.mint (69). Nothing checks collateral on chain and no cap stopped a mint of 1 billion. The caller is not checked.

### Checks

- eth_getCode at block 26,700,000: 3,395 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59: verified, name PreCollateralizedMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- The key 0x6cbf64be is a plain account. The admin is the Safe 0x1e482b60 (4 of 6), which holds no mint role here itself.
- The simulation writes the role of a test key (AccessControl roles at slot 0) with an override and signs a real EIP-712 digest.
- Ruled out: an ERC-1271 path; only a recovered address counts.
- Rated LOW: one known operator replaces the key or the minter by one call, and an account that has moved to post-quantum keys can hold USDf's minter role directly, so no new contract has to come first.
- Value: this contract holds nothing, so value.usd is 0. At stake is every holder's USDf: a supply of 1,464,006,261 at block 26,700,000, about $1.46 billion.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment and checks written; the mint executed with a test key.
- 2026-12-26: finder: checks added for facts the notes stated without one.
