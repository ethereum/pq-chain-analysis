---
id: contract-c9c874fb-7702-own-key-only
format: 2
title: BatchCallAndSponsor account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc9c874fb5c2963cb8bf0faa86e2b2cc1cd1bdde5"
  name: BatchCallAndSponsor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x239b26a77a81c95f96efc8b6cba85f72aacf51c0#code
  proxy_of:
  copies: 1
  family:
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
evidence_level: source
checks:
- id: deleg
  code: '0xc9c874fb5c2963cb8bf0faa86e2b2cc1cd1bdde5'
  is: delegation
  target: '0x239b26a77a81c95f96efc8b6cba85f72aacf51c0'
  says: the account's code is an EIP-7702 delegation to BatchCallAndSponsor
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0xc9c874fb5c2963cb8bf0faa86e2b2cc1cd1bdde5'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9c874fb5c2963cb8bf0faa86e2b2cc1cd1bdde5'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x239b26a77a81c95f96efc8b6cba85f72aacf51c0'
  file: project/contracts/BatchCallAndSponsor.sol
  line: 27
  has: 'contract BatchCallAndSponsor is EIP712 {'
  says: 'the verified logic is BatchCallAndSponsor'
  for:
  - name
  - what
- id: own
  source: '0x239b26a77a81c95f96efc8b6cba85f72aacf51c0'
  file: project/contracts/BatchCallAndSponsor.sol
  lines:
  - 58
  - 59
  has: 'if (signer != address(this)) revert InvalidSigner(signer);'
  says: 'a signed batch runs only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x239b26a77a81c95f96efc8b6cba85f72aacf51c0'
  file: project/contracts/BatchCallAndSponsor.sol
  line: 65
  has: 'if (msg.sender != address(this)) revert NotSelf();'
  says: 'an unsigned batch runs only when the account calls itself'
  for:
  - action
  - evidence-2
  - what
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "82dac89e928ea1664c19ce4fc72bd6b81af07adcda69094ffdffd9d849f04761"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x239b26a77a81c95f96efc8b6cba85f72aacf51c0#code) runs a signed batch only when the signature recovers the account itself.
- Its [unsigned execute](https://etherscan.io/address/0x239b26a77a81c95f96efc8b6cba85f72aacf51c0#code) runs a batch only when the account calls itself.
- The [account](https://etherscan.io/address/0xc9c874fb5c2963cb8bf0faa86e2b2cc1cd1bdde5) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x239b26a77a81c95f96efc8b6cba85f72aacf51c0 (verified). execute(calls, deadline, signature) (lines 56-61) checks the deadline, recovers the EIP-712 signer over the batch and the stored nonce and reverts unless it is address(this) (lines 58-59). execute(calls) (lines 64-67) runs only when msg.sender is the account itself. The only state is the nonce; there is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x239b26a77a81c95f96efc8b6cba85f72aacf51c0)
- the delegate 0x239b26a77a81c95f96efc8b6cba85f72aacf51c0 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc9c874fb5c2963cb8bf0faa86e2b2cc1cd1bdde5: not verified
- Sourcify/Blockscout/Routescan for 0x239b26a77a81c95f96efc8b6cba85f72aacf51c0: verified, name BatchCallAndSponsor
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read on Etherscan: the two execute functions are the only external entries that make calls.
- Ruled out: another key, owner or module: the contract's only state is the nonce.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
