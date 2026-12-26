---
id: paymentchannels-d60eea94-signer-key
format: 2
title: "Staking channels pay claims on one notary's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key claims the pool set aside for claimers; the operator can only set another ECDSA key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  name: "PaymentChannels"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15229
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a version that checks a post-quantum notary signature, and move the pool and stakes there."
evidence_level: source
checks:
- id: "claim-notary-req"
  source: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  file: "src/PaymentChannels.sol"
  line: 1033
  has: "require(recoveredClaimNotaryAddress == claimNotaryAddress"
  says: "a claim requires the claim notary's signature"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "stake-notary-req"
  source: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  file: "src/PaymentChannels.sol"
  line: 788
  has: "require(recoveredStakeNotaryAddress == stakeNotaryAddress"
  says: "settlement requires the stake notary's signature"
  for:
  - notes
- id: "unstake-notary-req"
  source: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  file: "src/PaymentChannels.sol"
  line: 973
  has: "require(recoveredStakeNotaryAddress == stakeNotaryAddress"
  says: "unstake requires the stake notary's signature"
  for:
  - notes
- id: "reserve-notary-req"
  source: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  file: "src/PaymentChannels.sol"
  lines: [1116, 1117]
  has: "recoveredReserveNotaryAddress == reserveNotaryAddress"
  says: "reserve settlement requires the reserve notary's signature"
  for:
  - notes
- id: "set-claim"
  source: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  file: "src/PaymentChannels.sol"
  lines: [663, 671]
  has: "claimNotaryAddress = _newClaimNotaryAddress;"
  says: "the operator replaces the claim notary"
  for:
  - evidence-3
  - justification
- id: "operator"
  call: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", 0]
  is: "0xa63717a9d0662355cffa2be6ae1badd8fdfb2093"
  says: "the operator role holder at the block"
  for:
  - evidence-3
  - justification
- id: "stake-notary"
  call: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  fn: "stakeNotaryAddress()(address)"
  is: "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84"
  says: "the stake notary key"
  for:
  - evidence-2
- id: "claim-notary"
  call: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  fn: "claimNotaryAddress()(address)"
  is: "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84"
  says: "the claim notary key is the same"
  for:
  - what
  - evidence-2
- id: "reserve-notary"
  call: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  fn: "reserveNotaryAddress()(address)"
  is: "0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84"
  says: "the reserve notary key is the same"
  for:
  - evidence-2
- id: "no-1271"
  bytecode: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd60eea947aae39e507430b30ce11f142304d9cb1"]
  is: "9766478560628759515"
  says: "the contract's ETH"
  for:
  - what
  - whose
- id: "claimable"
  call: "0xd60eea947aae39e507430b30ce11f142304d9cb1"
  fn: "totalClaimableAmount()(uint256)"
  is: 8969525947417394502
  says: "ETH owed to claimers; the rest is stakers' stake and reserve"
  for:
  - what
  - evidence-1
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: claim (PaymentChannels.sol 1033) pays up to the claimable pool on the notary's ECDSA signature, one key fills all three notary roles, and the operator only sets another address"
  claims: "4f44745b97d7c9c2dd2a8aeeafb2d8638d04fb7657ed486b7a1fb6759f7ee4a2"
related:
- paymentchannels-d60eea94-rotate-signer-before-migrating
---

## What happens

This contract holds ETH staked by users and a pool owed to claimers. A claim pays on one ECDSA signature of its notary. A quantum attacker who derives that key can sign itself a claim for the whole pool.

## Evidence

- [The claim check](https://etherscan.io/address/0xd60eea947aae39e507430b30ce11f142304d9cb1#code) recovers the notary's signature with ECDSA and pays the amount it names, up to the claimable pool.
- One [key](https://etherscan.io/address/0x7b4c1a2ec1ba718c2696923305e21e2b6a299d84) fills all three notary roles, for stakes, claims and reserves.
- The [operator](https://etherscan.io/address/0xa63717a9d0662355cffa2be6ae1badd8fdfb2093) can set a new notary address, which still signs with ECDSA.

## Reviewer notes

### Mechanism

claim (PaymentChannels.sol 1033) requires the recovered address to equal claimNotaryAddress and the amount to stay within totalClaimableAmount; any account can be the claimer. Settlements, unstakes and reserve settlements need the same key, and stakes also the staker's signature. The contract isn't a proxy. Rated MEDIUM (exposure rubric, step 3): a new contract that stakers and claimers move to.

### Checks

- eth_getCode at block 26,700,000: 16,335 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xd60eea947aae39e507430b30ce11f142304d9cb1: verified, name PaymentChannels
- value at block 26,700,000: 9.77 ETH + 0 priced tokens = $15,229
- Ruled out: a caller or claimer list: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: a new contract that stakers and claimers move to, with the operator's notary).
