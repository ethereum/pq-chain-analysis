---
id: mintgatewaylogicv2-c3bbd5ad-mint-authority
format: 2
title: renZEC gateway mints renZEC on one mint authority's ECDSA key
status: confirmed
severity: MEDIUM
justification: One forged mint authority key mints unbacked renZEC; the proxy admin can upgrade the gateway to another scheme.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc3bbd5adb611dd74eca6123f05b18acc886e122d"
  name: "MintGatewayLogicV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc3bbd5adb611dd74eca6123f05b18acc886e122d#code
  proxy_of: "0xd0da0d062d18cc70be85ff94afa880ecee66eedd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdf1d8ed27c54bbe5833320cf5a19fd9e73530145"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the gateway to verify mints with a post-quantum scheme, or end minting.
evidence_level: source
checks:
- id: recover
  source: '0xd0da0d062d18cc70be85ff94afa880ecee66eedd'
  file: contracts/Gateway/MintGatewayV2.sol
  line: 368
  has: return mintAuthority == ECDSA.recover(_sigHash, _sig);
  says: verifySignature recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xd0da0d062d18cc70be85ff94afa880ecee66eedd'
  file: contracts/Gateway/MintGatewayV2.sol
  line: 127
  has: function updateMintAuthority
  says: updateMintAuthority changes the signer
  for:
  - notes
- id: signer
  call: '0xc3bbd5adb611dd74eca6123f05b18acc886e122d'
  fn: mintAuthority()(address)
  is: '0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7'
  says: The signer it keeps in storage is 0x7f64e4e4b2d7589eb0ac8439c0e639856aeceee7 at the block
  for:
  - notes
- id: verifyuse
  source: '0xd0da0d062d18cc70be85ff94afa880ecee66eedd'
  file: contracts/Gateway/MintGatewayV2.sol
  line: 228
  has: '!verifySignature(sigHash, _sig) &&'
  says: mint requires the mint authority signature
  for:
  - what
  - evidence-1
- id: mint
  source: '0xd0da0d062d18cc70be85ff94afa880ecee66eedd'
  file: contracts/Gateway/MintGatewayV2.sol
  line: 267
  has: token.mint(msg.sender, receivedAmountScaled);
  says: a signed mint mints the token to the caller
  for:
  - what
  - evidence-2
  - justification
- id: token
  call: '0xc3bbd5adb611dd74eca6123f05b18acc886e122d'
  fn: token()(address)
  is: '0x1C5db575E2Ff833E46a2E9864C22F4B22E0B37C2'
  says: the token this gateway mints
  for:
  - what
  - evidence-2
- id: tokenowner
  call: '0x1c5db575e2ff833e46a2e9864c22f4b22e0b37c2'
  fn: owner()(address)
  is: '0xc3BbD5aDb611dd74eCa6123F05B18acc886e122D'
  says: the gateway owns the token, so its mints go through
  for:
  - what
  - evidence-2
- id: symbol
  call: '0x1c5db575e2ff833e46a2e9864c22f4b22e0b37c2'
  fn: symbol()(string)
  is: renZEC
  says: the token is renZEC
  for:
  - what
  - notes
- id: burn
  source: '0xd0da0d062d18cc70be85ff94afa880ecee66eedd'
  file: contracts/Gateway/MintGatewayV2.sol
  line: 308
  has: token.burn(msg.sender, _amount);
  says: holders burn the token here to redeem it
  for:
  - whose
  - evidence-2
- id: admin
  storage: '0xc3bbd5adb611dd74eca6123f05b18acc886e122d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000df1d8ed27c54bbe5833320cf5a19fd9e73530145'
  says: the proxy admin that can upgrade the gateway
  for:
  - evidence-3
  - justification
  - action
- id: proxyadminowner
  call: '0xdf1d8ed27c54bbe5833320cf5a19fd9e73530145'
  fn: owner()(address)
  is: '0xfe43c3a01102eda295333f5ad6cc747f03314fdb'
  says: the proxy admin is owned by 0xfe43c3a01102eda295333f5ad6cc747f03314fdb
  for:
  - justification
  - notes
- id: gatewayowner
  call: '0xc3bbd5adb611dd74eca6123f05b18acc886e122d'
  fn: owner()(address)
  is: '0xfe43c3a01102eda295333f5ad6cc747f03314fdb'
  says: the gateway's owner is the same contract
  for:
  - notes
- id: timelock
  call: '0xfe43c3a01102eda295333f5ad6cc747f03314fdb'
  fn: delay()(uint256)
  is: '604800'
  says: that owner is a timelock with a 7-day delay
  for:
  - notes
- id: supply
  call: '0x1c5db575e2ff833e46a2e9864c22f4b22e0b37c2'
  fn: totalSupply()(uint256)
  is: '724999086790'
  says: renZEC's supply at the block, about 7,250 at 8 decimals
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires verifySignature (MintGatewayV2.sol:228,368: ECDSA.recover == stored mintAuthority) then mints renZEC to caller (267); every node check ok at block 26600000"
  claims: "ee2209fdd1c246164667031abd3134c8a28e855b3a146e09d1abd6deb41762ee"
related: []
---

## What happens

This gateway mints renZEC when one stored mint authority signs the mint with ECDSA; holders burn it here to redeem. A quantum attacker who derives the mint authority key can mint any amount of renZEC to itself.

## Evidence

- [mint](https://etherscan.io/address/0xd0da0d062d18cc70be85ff94afa880ecee66eedd#code) requires verifySignature, which recovers the signature with ECDSA and compares it with the mint authority.
- It then [mints renZEC](https://etherscan.io/address/0xd0da0d062d18cc70be85ff94afa880ecee66eedd#code) to the caller; the gateway owns the token.
- The gateway is an [upgradeable proxy](https://etherscan.io/address/0xc3bbd5adb611dd74eca6123f05b18acc886e122d#readProxyContract) whose admin can change its code.

## Reviewer notes

### Mechanism

Proxy 0xc3bbd5ad runs MintGatewayLogicV2 0xd0da0d06. mint (MintGatewayV1.sol 187-241, any caller) builds the signature hash of the payload, amount, caller and nonce, requires verifySignature (292-298: ECDSA.recover equal to mintAuthority), scales the amount and mints renZEC to the caller (235) and the fee to the fee recipient. burn (292-) burns holders' renZEC to redeem. updateMintAuthority (127) is onlyOwnerOrMintAuthority (60-66), so the mint authority key can also replace itself. The gateway owns renZEC. The proxy admin (EIP-1967 admin slot) 0xdf1d8ed2 and the gateway are both owned by 0xfe43c3a0, a timelock with a 7-day delay, so an upgrade or a new mint authority takes at least 7 days. renZEC's supply is about 7,250 (724,999,086,790 at 8 decimals) at the block. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,600,000: 2,428 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xd0da0d062d18cc70be85ff94afa880ecee66eedd
- EIP-1967 admin slot at block 26,600,000: 0xdf1d8ed27c54bbe5833320cf5a19fd9e73530145
- Sourcify/Blockscout for 0xc3bbd5adb611dd74eca6123f05b18acc886e122d: verified, name ZECGateway
- Sourcify/Blockscout for 0xd0da0d062d18cc70be85ff94afa880ecee66eedd: verified, name MintGatewayLogicV2
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: the contract and token names point to Ren, a lead only.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): source checks moved to the running MintGatewayV2.sol, unbacked backing claim dropped, timelock read; MEDIUM kept, confirmed.
