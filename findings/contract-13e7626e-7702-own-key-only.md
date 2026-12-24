---
id: contract-13e7626e-7702-own-key-only
format: 2
title: MetaMask delegator account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x13e7626ed5abfd3c95d3c0904ee66d8d3ff3d166"
  name: MetaMaskEIP7702Delegator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x85695d1fa68ad0096f9115ae5763b54be3e463e1#code
  proxy_of:
  copies: 4
  family: '0xa348d9f80cad437a2324d6b925257bafde7e18fae3488aa697881c8c8db25c18'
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
  code: '0x13e7626ed5abfd3c95d3c0904ee66d8d3ff3d166'
  is: delegation
  target: '0x85695d1fa68ad0096f9115ae5763b54be3e463e1'
  says: 'the account''s code is an EIP-7702 delegation to MetaMaskEIP7702Delegator'
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x13e7626ed5abfd3c95d3c0904ee66d8d3ff3d166'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13e7626ed5abfd3c95d3c0904ee66d8d3ff3d166'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: name
  source: '0x85695d1fa68ad0096f9115ae5763b54be3e463e1'
  file: src/MetaMaskEIP7702Delegator.sol
  line: 8
  has: 'contract MetaMaskEIP7702Delegator is EIP7702StatelessDeleGator {'
  says: 'the verified logic is MetaMaskEIP7702Delegator'
  for:
  - name
  - what
- id: own
  source: '0x85695d1fa68ad0096f9115ae5763b54be3e463e1'
  file: lib/delegation-framework/src/EIP7702/EIP7702StatelessDeleGator.sol
  line: 55
  has: 'if (ECDSA.recover(_hash, _signature) == address(this)) return ERC1271Lib.EIP1271_MAGIC_VALUE;'
  says: 'a signature counts only when ECDSA recovers the account itself'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x85695d1fa68ad0096f9115ae5763b54be3e463e1'
  file: lib/delegation-framework/src/EIP7702/EIP7702DeleGatorCore.sol
  line: 125
  has: 'if (msg.sender != address(entryPoint) && msg.sender != address(this)) revert NotEntryPointOrSelf();'
  says: 'direct execution runs only for the EntryPoint or the account itself'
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == ADDRESS, the immutable EntryPoint (after validateUserOp passes the same signature) or the immutable DelegationManager; checks ok at 26650000"
  claims: "f7ab0f098946786490d9018b2f11a4de82e72e69935af26bafca512d38c36cf7"
related: []
---

## What happens

This account runs MetaMask's EIP-7702 delegator through an EIP-7702 delegation, which keeps working. User operations, delegations and ERC-1271 answers need a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x85695d1fa68ad0096f9115ae5763b54be3e463e1#code) accepts a signature only when ECDSA recovers the account itself.
- Its [direct execute](https://etherscan.io/address/0x85695d1fa68ad0096f9115ae5763b54be3e463e1#code) runs only for the EntryPoint or the account's own call.
- The [account](https://etherscan.io/address/0x13e7626ed5abfd3c95d3c0904ee66d8d3ff3d166) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to MetaMaskEIP7702Delegator 0x85695d1fa68ad0096f9115ae5763b54be3e463e1 (verified). EIP7702StatelessDeleGator._isValidSignature (line 55) returns the ERC-1271 magic value only when ECDSA.recover gives address(this); validateUserOp and isValidSignature both use it. execute is onlyEntryPointOrSelf (EIP7702DeleGatorCore.sol line 125); executeFromExecutor answers only the immutable DelegationManager, which redeems delegations the account signed. No key is stored. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 4 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x85695d1fa68ad0096f9115ae5763b54be3e463e1)
- the delegate 0x85695d1fa68ad0096f9115ae5763b54be3e463e1 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x13e7626ed5abfd3c95d3c0904ee66d8d3ff3d166: not verified
- Sourcify/Blockscout/Routescan for 0x85695d1fa68ad0096f9115ae5763b54be3e463e1: verified, name EIP7702StatelessDeleGator
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (EIP7702StatelessDeleGator.sol line 55, EIP7702DeleGatorCore.sol line 125): the only signer is address(this); the DelegationManager and EntryPoint are immutables that act on the account's signature.
- Copies: 4 accounts delegate to 0x85695d1fa68ad0096f9115ae5763b54be3e463e1 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == ADDRESS, the immutable EntryPoint (after validateUserOp passes the same signature) or the immutable DelegationManager. addDeposit (0x4a58db19) only forwards msg.value to the EntryPoint. The DelegationManager is called by redeemers, and it asks the root delegator's isValidSignature, which this logic answers only for a signature recovering ADDRESS (EIP7702StatelessDeleGator line 55). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 4, every account on the delegate at block 26,650,000 (#3670).
