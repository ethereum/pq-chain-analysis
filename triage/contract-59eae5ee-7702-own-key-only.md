---
id: contract-59eae5ee-7702-own-key-only
format: 2
title: BatchCallAndSponsor account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x59eae5ee9f92685a595ecf92e4c0587305be1529"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: delegation
  target: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  says: 'the account''s code is an EIP-7702 delegation to BatchCallAndSponsor'
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: 166
  says: 'the account''s transaction nonce is 166: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59eae5ee9f92685a595ecf92e4c0587305be1529'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: name
  source: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  file: BatchCallAndSponsor.sol
  line: 2845
  has: 'contract BatchCallAndSponsor {'
  says: 'the verified logic is BatchCallAndSponsor'
  for:
  - name
  - what
- id: own
  source: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  file: BatchCallAndSponsor.sol
  lines:
  - 2882
  - 2883
  has: 'require(recovered == address(this), "Invalid signature");'
  says: 'a signed batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: self
  source: '0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00'
  file: BatchCallAndSponsor.sol
  line: 2895
  has: 'require(msg.sender == address(this), "Invalid authority");'
  says: 'an unsigned batch runs only when the account calls itself'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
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

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00#code) runs a signed batch only when the signature recovers the account itself.
- The [logic](https://etherscan.io/address/0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00#code) runs an unsigned batch only on the account's own call.
- The [account](https://etherscan.io/address/0x59eae5ee9f92685a595ecf92e4c0587305be1529) delegates to this logic, has nonce 166 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00 (verified on Sourcify/Blockscout/Routescan, not on Etherscan, one flattened file). execute(calls, signature) (0x6171d1c9) hashes the batch with the stored nonce, recovers the signer with ECDSA and requires it to equal address(this) (lines 2882-2883). execute(calls) (0x3f707e6b, line 2895) runs a batch only when msg.sender is the account itself. The only state is the batch nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00)
- the delegate 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x59eae5ee9f92685a595ecf92e4c0587305be1529: not verified
- Sourcify/Blockscout/Routescan for 0xdec9d0c1ecf6f745f1edba7ac92b94508283bf00: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 4 priced tokens = $2
- Source read (BatchCallAndSponsor.sol): the signed path compares the recovered address with address(this) (lines 2882-2883); the unsigned path requires msg.sender == address(this) (line 2895); the only storage is the nonce.
- Ruled out: another key, owner or module: no state beside the nonce and no ERC-1271 function.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's source is verified on Sourcify/Blockscout/Routescan but not on Etherscan, which the Evidence links; is the Etherscan link the right one for readers?
