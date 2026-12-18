---
id: contract-aca479ac-7702-own-key-only
format: 2
title: Account's signed transfers stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc#code
  proxy_of:
  copies: 4
  family: '0x715c8330fb5f0f53b4ecb455920cff3eae5dadda6e27186101774a0707a368cd'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc'
  is: delegation
  target: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc'
  is: 10
  says: 'the account''s transaction nonce is 10: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc'
  is: '3286957613000'
  says: the account holds 0.0000033 ETH
  for:
  - evidence-3
- id: sel
  selector: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  fn: batchTransactions(address,address[],uint256[],bytes[],uint256[],bool,uint256,bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: sel-rescue
  selector: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  fn: rescueBatch(address,address,address,(uint8,address,uint256,uint256)[],uint256,bytes)
  says: the signed rescue function is in the code
  for:
  - what
- id: own
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 30926001600160a01b03926125c1929190612699565b16146125d357
  says: ADDRESS is compared for equality with the masked value a helper returns; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 6082015282805260015afa1561272057
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: home
  bytecode: '0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e'
  has: 307f000000000000000000000000f4ad74f2bf4c8c9b1709c86893af664d3cd2da9e6001600160a01b03161461190957
  says: ADDRESS is compared with the code's own deployment address; equality jumps away
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified signed-transfer logic through an EIP-7702 delegation, which keeps working. Its transfers, batches and rescues run only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e#code) runs a signed operation only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e#code) refuses to run at its own deployment address, so it acts only for a delegating account.
- The [account](https://etherscan.io/address/0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc) delegates to this logic, has nonce 10 and holds 0.0000033 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e (no verified source). The signed entries (batchTransactions 0x9b05c733, rescueERC20 0xf7d972e4, rescueBatch 0x1adddae4 and others in ETH, ERC-20, NFT and batch namespaces) and isValidSignature share one check: it first requires ADDRESS to differ from the deployment address (0x257c-0x25ab), then recovers the signer in helper 0x2699 (ecrecover with all remaining gas at 0x2713) and goes on only when it equals ADDRESS (0x25ac-0x25c7). All SLOADs are namespaced nonce mappings; the fee rate is a constant. No stored key, owner or other ERC-1271 signer was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 4 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e)
- the delegate 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xaca479ac83ab36b01ca5e9b43f80a11b5cbe5acc: not verified
- Sourcify/Blockscout/Routescan for 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the deployment-address guard (0x257c), the recovery (0x2713) and the comparison with ADDRESS (0x25ac-0x25c7).
- Copies: 4 accounts delegate to 0xf4ad74f2bf4c8c9b1709c86893af664d3cd2da9e at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- That every signed entry, isValidSignature included, reaches the shared check at 0x2579 was read from the disassembly, not from a run of each entry.
