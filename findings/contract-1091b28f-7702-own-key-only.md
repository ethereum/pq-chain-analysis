---
id: contract-1091b28f-7702-own-key-only
format: 2
title: TransferDelegate account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1091b28f8455b94feab58a05cfb005efc806306e"
  name: TransferDelegate
  project:
  label:
  code: verified
  code_url: https://eth.blockscout.com/address/0x1ff2739d2604db789c49c5042490b220d863c14a?tab=contract
  proxy_of:
  copies: 3
  family: '0x1d3fc349539d9049411bb8381ded509f53423dcbafb7d7670afc14fa5693b1f3'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x1091b28f8455b94feab58a05cfb005efc806306e'
  is: delegation
  target: '0x1ff2739d2604db789c49c5042490b220d863c14a'
  says: the account's code is an EIP-7702 delegation to TransferDelegate
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x1091b28f8455b94feab58a05cfb005efc806306e'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1091b28f8455b94feab58a05cfb005efc806306e'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x1ff2739d2604db789c49c5042490b220d863c14a'
  file: contracts/TransferDelegate.sol
  line: 9
  has: contract TransferDelegate is SignerERC7702 {
  says: the verified logic is TransferDelegate, built on OpenZeppelin's SignerERC7702
  for:
  - name
  - what
- id: signed
  source: '0x1ff2739d2604db789c49c5042490b220d863c14a'
  file: contracts/TransferDelegate.sol
  lines:
  - 27
  - 29
  has: require(valid, "Invalid signature");
  says: the signed transfer runs only when _rawSignatureValidation accepts the signature
  for:
  - evidence-1
  - what
- id: own
  source: '0x1ff2739d2604db789c49c5042490b220d863c14a'
  file: '@openzeppelin/contracts/utils/cryptography/signers/SignerERC7702.sol'
  line: 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: _rawSignatureValidation accepts only a signature that recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x1ff2739d2604db789c49c5042490b220d863c14a'
  file: contracts/TransferDelegate.sol
  line: 38
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned transfer runs only when the account calls itself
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) (transfer with signature) or CALLER == ADDRESS (transfer without); checks ok at 26650000"
  claims: "187cc417ac51a37e9bd93592f741155c6b0f0edd5de366426b635dacf2b07553"
related: []
---

## What happens

This account runs TransferDelegate through an EIP-7702 delegation, which keeps working. A signed transfer needs a signature recovering the account itself; the unsigned one needs its own call. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [verified logic](https://eth.blockscout.com/address/0x1ff2739d2604db789c49c5042490b220d863c14a?tab=contract) runs a signed transfer only when the signature recovers the account itself.
- Its [unsigned transfer](https://eth.blockscout.com/address/0x1ff2739d2604db789c49c5042490b220d863c14a?tab=contract) runs only on the account's own call.
- The [account](https://etherscan.io/address/0x1091b28f8455b94feab58a05cfb005efc806306e) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to TransferDelegate 0x1ff2739d2604db789c49c5042490b220d863c14a (verified on Sourcify/Blockscout/Routescan, not on Etherscan). transfer(token, amount, to, signature) (lines 17-31) hashes the chain id, the stored nonce and the arguments and requires _rawSignatureValidation, which OpenZeppelin's SignerERC7702 implements as tryRecover equal to address(this) (SignerERC7702.sol line 23). transfer(token, amount, to) (lines 33-40) requires msg.sender == address(this). Both bump the nonce and send ETH or a token. There is no owner, stored key or ERC-1271 function. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x1ff2739d2604db789c49c5042490b220d863c14a)
- the delegate 0x1ff2739d2604db789c49c5042490b220d863c14a is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1091b28f8455b94feab58a05cfb005efc806306e: not verified
- Sourcify/Blockscout/Routescan for 0x1ff2739d2604db789c49c5042490b220d863c14a: verified, name TransferDelegate
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (contracts/TransferDelegate.sol and SignerERC7702.sol): the only signed path goes through _rawSignatureValidation; the unsigned path requires msg.sender == address(this).
- Ruled out: another key, owner or module: the only state is the nonce.
- Ruled out: a fixed gas amount: ECDSA.tryRecover forwards all gas to the precompile.
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Copies: 3 accounts delegate to 0x1ff2739d2604db789c49c5042490b220d863c14a at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) (transfer with signature) or CALLER == ADDRESS (transfer without). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).
