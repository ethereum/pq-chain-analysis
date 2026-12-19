---
id: contract-2a6a6bb7-7702-own-key-only
format: 2
title: Proposer account's signed calls stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x2a6a6bb78336f89b5113424f54e226a9fe66faf0"
  name: TrustlessProposerEntry
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b3068a7dc934ccebf7784cbd9266d80948a98a1#code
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
  code: '0x2a6a6bb78336f89b5113424f54e226a9fe66faf0'
  is: delegation
  target: '0x1b3068a7dc934ccebf7784cbd9266d80948a98a1'
  says: the account's code is an EIP-7702 delegation to TrustlessProposerEntry
  for:
  - evidence-3
  - justification
  - what
  - name
- id: nonce
  nonce: '0x2a6a6bb78336f89b5113424f54e226a9fe66faf0'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a6a6bb78336f89b5113424f54e226a9fe66faf0'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: name
  source: '0x1b3068a7dc934ccebf7784cbd9266d80948a98a1'
  file: src/contracts/proposer/TrustlessProposerEntry.sol
  line: 14
  has: contract TrustlessProposerEntry is TrustlessProposer
  says: the verified logic is TrustlessProposerEntry
  for:
  - name
  - what
- id: own
  source: '0x1b3068a7dc934ccebf7784cbd9266d80948a98a1'
  file: src/contracts/proposer/TrustlessProposer.sol
  line: 135
  has: if (_signer != address(this)) revert SignatureInvalid();
  says: a call runs only when the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x1b3068a7dc934ccebf7784cbd9266d80948a98a1'
  file: src/contracts/proposer/TrustlessProposer.sol
  line: 114
  has: if (msg.sender != PROPOSER_MULTICALL && address(this) != msg.sender) revert Unauthorized();
  says: only the fixed multicall or the account itself may call
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == the immutable PROPOSER_MULTICALL or ADDRESS, together with a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "3518d8396309542e58591e88a242a70e6d4120b777bbd6d7aea86008851c31d0"
related: []
---

## What happens

This account runs TrustlessProposerEntry through an EIP-7702 delegation, which keeps working. Calls come from the account or one fixed multicall and need a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x1b3068a7dc934ccebf7784cbd9266d80948a98a1#code) runs a signed call only when the signature recovers the account itself.
- The [same code](https://etherscan.io/address/0x1b3068a7dc934ccebf7784cbd9266d80948a98a1#code) takes a call only from the account itself or one fixed multicall contract.
- The [account](https://etherscan.io/address/0x2a6a6bb78336f89b5113424f54e226a9fe66faf0) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to TrustlessProposerEntry 0x1b3068a7dc934ccebf7784cbd9266d80948a98a1 (verified on Etherscan). onCall(target, data, value) accepts only PROPOSER_MULTICALL, an immutable, or the account itself as caller (line 114), recovers the signer of the typed call with ECDSA.tryRecover and reverts unless it equals address(this) (line 135). The multicall can only submit. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x1b3068a7dc934ccebf7784cbd9266d80948a98a1)
- the delegate 0x1b3068a7dc934ccebf7784cbd9266d80948a98a1 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x2a6a6bb78336f89b5113424f54e226a9fe66faf0: not verified
- Sourcify/Blockscout/Routescan for 0x1b3068a7dc934ccebf7784cbd9266d80948a98a1: verified, name TrustlessProposerEntry
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: verified as TrustlessProposerEntry (solc 0.8.30), src/contracts/proposer/TrustlessProposer.sol and TrustlessProposerEntry.sol.
- Ruled out: another key: the only signed function is onCall, and its signer must be address(this) (line 135).
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the immutable PROPOSER_MULTICALL or ADDRESS, together with a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
