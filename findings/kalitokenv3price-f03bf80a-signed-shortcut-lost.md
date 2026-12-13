---
id: kalitokenv3price-f03bf80a-signed-shortcut-lost
format: 2
title: Tetherasset token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  name: KaliTokenV3Price
  code: verified
  code_url: https://etherscan.io/address/0x15bd22a6bafd86dfcbfdb55efb51c911d2d6d675#code
  proxy_of: '0x15bd22a6bafd86dfcbfdb55efb51c911d2d6d675'
  copies: 1
  upgradeable: 'no'
  admin: '0x464711ee3c8c3b1a5b57a5381faf347103eca8ab'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: name
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: name()(string)
  is: Tetherasset
  says: the token's name at the block is Tetherasset
  for:
  - what
- id: recover
  source: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x15bd22a6bafd86dfcbfdb55efb51c911d2d6d675'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code this clone runs never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x15bd22a6bafd86dfcbfdb55efb51c911d2d6d675'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code this clone runs never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: portal-set
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: portal()(address)
  is: '0x464711ee3c8c3B1A5B57A5381faf347103eCA8Ab'
  says: the token's bonding-curve portal is 0x464711ee...a8ab, which is also its owner
  for:
  - evidence-3
  - what
  - whose
- id: portal-bal
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x464711ee3c8c3B1A5B57A5381faf347103eCA8Ab'
  is: '999999802000039203992237610'
  says: the portal holds about 999,999,802 tokens
  for:
  - evidence-3
  - what
  - whose
- id: portal-code
  code: '0x464711ee3c8c3b1a5b57a5381faf347103eca8ab'
  is: contract
  says: the portal is a contract
  for:
  - notes
- id: deployer-const
  source: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  file: contracts/v2/KaliTokenV3Price.sol
  line: 107
  has: PORTAL_DEPLOYER = 0x9e975d3024b9551e28245b4cEC92e4deb1a5fb64
  says: the code names 0x9e975d30...fb64 the portal's deployer
  for:
  - evidence-3
  - whose
- id: deployer-bal
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e975d3024b9551e28245b4cEC92e4deb1a5fb64'
  is: '197809961060390159028'
  says: the portal's deployer holds about 197.8 tokens
  for:
  - evidence-3
  - whose
- id: deployer-code
  code: '0x9e975d3024b9551e28245b4cec92e4deb1a5fb64'
  is: delegation
  target: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  says: the deployer's account has an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: nonce-portal
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: nonces(address)(uint256)
  args:
  - '0x464711ee3c8c3B1A5B57A5381faf347103eCA8Ab'
  is: '0'
  says: the portal has never used permit
  for:
  - notes
- id: nonce-deployer
  call: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  fn: nonces(address)(uint256)
  args:
  - '0x9e975d3024b9551e28245b4cEC92e4deb1a5fb64'
  is: '0'
  says: the deployer has never used permit
  for:
  - notes
- id: ecrecover-gas
  source: '0xf03bf80a87ff1bd94c7454e722af0f6d2c098888'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f03bf80a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kali bonding-curve token clone: permit accepts only an ECDSA signature of the holder, no ERC-1271
    path; approve sets the same allowance directly. Migration notice: INFORMATIONAL (PQ-19). Refuter agreed; whose
    (operator) backed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "fddf88904c67d8305c2ee7049791232c176272514a194110cccd3cfbab473f97"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover to equal the holder (ERC20PermitUpgradeable lines 71-74) with no ERC-1271 selector, approve sets the caller's allowance, and the 1e27 supply is 999,999,802 held by the portal."
  claims: "fddf88904c67d8305c2ee7049791232c176272514a194110cccd3cfbab473f97"
related: []
---

## What happens

The Tetherasset token sets an allowance by approve, or by permit when ECDSA recovers the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. Its bonding-curve portal holds all but about 198 of its 1,000,000,000 tokens.

## Evidence

- [permit](https://etherscan.io/address/0xf03bf80a87ff1bd94c7454e722af0f6d2c098888#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xf03bf80a87ff1bd94c7454e722af0f6d2c098888#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xf03bf80a87ff1bd94c7454e722af0f6d2c098888#readContract) has 1,000,000,000 tokens; its portal holds 999,999,802 and the portal's deployer about 197.8.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of KaliTokenV3Price (0x15bd22a6...d675), initialized as Tetherasset (symbol USDT), 18 decimals, 1,000,000,000 supply minted to the caller of initialize. It inherits OpenZeppelin 4.9 ERC20PermitUpgradeable and does not override permit or approve. permit (ERC20PermitUpgradeable.sol lines 56-75) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover with all remaining gas (ECDSAUpgradeable.sol line 139), requires it to equal the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance with no signature. At block 26,438,999 owner() and portal() are 0x464711ee...a8ab, an EIP-1967 proxy that holds 999,999,802.000039 tokens; the hard-coded PORTAL_DEPLOYER 0x9e975d30...fb64, an account with an EIP-7702 delegation, holds 197.81; about 0.19 tokens are elsewhere. Neither the portal nor the deployer has used permit (nonces 0). The owner's functions set metadata and lift the transfer constraint; none mints or moves holders' tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20PermitUpgradeable.sol lines 56-75) and the implementation's runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSAUpgradeable.sol line 139), no fixed gas amount.
- Ruled out: unused code: this clone was initialized, its supply exists and the portal and its deployer hold it at the block; the portal lists the token as tradable.
- Ruled out: a second signed path: permit is the only recovery in the source; the owner-only functions do not move tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
