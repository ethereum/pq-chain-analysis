---
id: contract-2834dc9a-7702-own-key-only
format: 2
title: SignatureBasedExecutorV2 account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x2834dc9a99d7e217b9feec6c420abdc4d91d9b98"
  name: SignatureBasedExecutorV2
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2eb0c999ac01098da44763aa7e87479d905ecdc7#code
  proxy_of:
  copies: 2
  family: '0x67278ffe6aa216941c6e6d0ae95c5b6c8ad866601d6e638f45e25106f44303be'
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
  code: '0x2834dc9a99d7e217b9feec6c420abdc4d91d9b98'
  is: delegation
  target: '0x2eb0c999ac01098da44763aa7e87479d905ecdc7'
  says: the account's code is an EIP-7702 delegation to SignatureBasedExecutorV2
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x2834dc9a99d7e217b9feec6c420abdc4d91d9b98'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2834dc9a99d7e217b9feec6c420abdc4d91d9b98'
  is: '296922160284000'
  says: the account holds 0.000297 ETH
  for:
  - evidence-3
- id: name
  source: '0x2eb0c999ac01098da44763aa7e87479d905ecdc7'
  file: SignatureBasedExecutorV2.sol
  line: 18
  has: 'contract SignatureBasedExecutorV2 {'
  says: 'the verified logic is SignatureBasedExecutorV2'
  for:
  - name
  - what
- id: signer
  source: '0x2eb0c999ac01098da44763aa7e87479d905ecdc7'
  file: SignatureBasedExecutorV2.sol
  line: 140
  has: 'require(signer != address(0) && signer == owner, "Invalid signature");'
  says: 'a transfer runs only when the recovered signer is the owner argument'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x2eb0c999ac01098da44763aa7e87479d905ecdc7'
  file: SignatureBasedExecutorV2.sol
  line: 74
  has: 'require(owner == address(this), "Owner mismatch");'
  says: 'the owner argument must be the account itself'
  for:
  - action
  - evidence-2
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == the facilitator named in the signed struct, and a signature recovering the owner argument, which must equal ADDRESS; checks ok at 26650000"
  claims: "fcd1ce898ec6c8caee1d8b038649c3968d95f93bb6651a716df517eab5c7b30b"
related: []
---

## What happens

This account runs SignatureBasedExecutorV2 through an EIP-7702 delegation, which keeps working. A token transfer runs only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x2eb0c999ac01098da44763aa7e87479d905ecdc7#code) moves a token only when the signer recovered is the named owner.
- The [same logic](https://etherscan.io/address/0x2eb0c999ac01098da44763aa7e87479d905ecdc7#code) requires that owner to be the account itself.
- The [account](https://etherscan.io/address/0x2834dc9a99d7e217b9feec6c420abdc4d91d9b98) delegates to this logic, has nonce 2 and holds 0.000297 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SignatureBasedExecutorV2 0x2eb0c999ac01098da44763aa7e87479d905ecdc7 (verified). executeTransfer (lines 63-98) requires the owner argument to equal address(this) (line 74), the caller to be the facilitator named in the signed struct (line 82), and the per-owner nonce; it recovers the EIP-712 signer (line 139) and requires it to equal the owner (line 140), then moves one ERC-20. The EIP-712 domain uses the deployment address, not the account. There is no other signer, owner or ERC-1271 path, and no function that moves ETH. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2eb0c999ac01098da44763aa7e87479d905ecdc7)
- the delegate 0x2eb0c999ac01098da44763aa7e87479d905ecdc7 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x2834dc9a99d7e217b9feec6c420abdc4d91d9b98: not verified
- Sourcify/Blockscout/Routescan for 0x2eb0c999ac01098da44763aa7e87479d905ecdc7: verified, name SignatureBasedExecutorV2
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read on Etherscan: executeTransfer is the only function that moves value.
- Ruled out: another key, owner or module: the only signed path compares the recovered address with the owner argument, which must equal address(this) (lines 74, 140).
- Copies: 2 accounts delegate to 0x2eb0c999ac01098da44763aa7e87479d905ecdc7 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the facilitator named in the signed struct, and a signature recovering the owner argument, which must equal ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).
