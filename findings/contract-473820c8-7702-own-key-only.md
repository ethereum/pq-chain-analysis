---
id: contract-473820c8-7702-own-key-only
format: 2
title: Biz account stops working if it moves to real code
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
  address: "0x473820c8449ebe7e6a40f121ae28edbdd7c19e28"
  name: Biz
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55e756ee933501b4ea8d7448b4521abde21f3a15#code
  proxy_of:
  copies: 12
  family: '0xe1d03b214acdd68e65ca06dff0470777e8f711d5f4378c80fa98abf0cc01cb86'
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
  code: '0x473820c8449ebe7e6a40f121ae28edbdd7c19e28'
  is: delegation
  target: '0x55e756ee933501b4ea8d7448b4521abde21f3a15'
  says: the account's code is an EIP-7702 delegation to Biz
  for:
  - evidence-3
  - justification
  - name
  - what
- id: nonce
  nonce: '0x473820c8449ebe7e6a40f121ae28edbdd7c19e28'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x473820c8449ebe7e6a40f121ae28edbdd7c19e28'
  is: '124850000000000'
  says: the account holds 0.000125 ETH
  for:
  - evidence-3
- id: name
  source: '0x55e756ee933501b4ea8d7448b4521abde21f3a15'
  file: contractss/Biz.sol
  line: 20
  has: contract Biz is BizHandler {
  says: the verified logic is Biz
  for:
  - name
  - what
- id: own
  source: '0x55e756ee933501b4ea8d7448b4521abde21f3a15'
  file: contractss/Biz.sol
  line: 290
  has: isValid = (address(this) == ECDSA.recover(hash, signature));
  says: every signature check of the logic passes only when ECDSA recovers the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x55e756ee933501b4ea8d7448b4521abde21f3a15'
  file: contractss/Biz.sol
  lines:
  - 257
  - 260
  has: _getEncodedMsgHash(BIZ_EXEC_HASH, keccak256(abi.encode(calls, bizGuard.incrementNonce()))), signature
  says: executeWithSignature runs a batch only after that signature check
  for:
  - evidence-1
  - what
- id: self
  source: '0x55e756ee933501b4ea8d7448b4521abde21f3a15'
  file: contractss/Biz.sol
  line: 85
  has: if (msg.sender != address(this)) revert OnlySelf();
  says: execute and executeBatch run only when the account calls itself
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
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path uses _validateSignature, ECDSA.recover == address(this) (contractss/Biz.sol:290); execute/executeBatch are onlySelf (line 85); deleg, nonce, bal ok"
  claims: "72bad7966abf600401a96f8d1cb19b798dd587e0f4a89c95d63d53f38a3b9574"
related: []
---

## What happens

This account runs Biz through an EIP-7702 delegation, which keeps working. Signed batches, user operations and ERC-1271 checks pass only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x55e756ee933501b4ea8d7448b4521abde21f3a15#code) accepts a signature only when it recovers the account itself.
- Its [plain execute](https://etherscan.io/address/0x55e756ee933501b4ea8d7448b4521abde21f3a15#code) runs only on the account's own call.
- The [account](https://etherscan.io/address/0x473820c8449ebe7e6a40f121ae28edbdd7c19e28) delegates to this logic, has nonce 1 and holds 0.000125 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Biz 0x55e756ee933501b4ea8d7448b4521abde21f3a15 (verified). _validateSignature (lines 289-291) requires ECDSA.recover to equal address(this); validateUserOp (line 169, EntryPoint v0.7 only), isValidSignature (line 196) and executeWithSignature (lines 257-270) all use it. execute and executeBatch are onlySelf (lines 85, 206, 215); execute4337Op/Ops need the EntryPoint and a flag set by a validated user operation (or a storage value Biz never writes). The immutable BizGuard's owner can only switch the ERC-4337 flow off or on (set4337Flag); it cannot authorise. There is no stored key or module. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 12 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x55e756ee933501b4ea8d7448b4521abde21f3a15)
- the delegate 0x55e756ee933501b4ea8d7448b4521abde21f3a15 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x473820c8449ebe7e6a40f121ae28edbdd7c19e28: not verified
- Sourcify/Blockscout/Routescan for 0x55e756ee933501b4ea8d7448b4521abde21f3a15: verified, name Biz
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Source read (contractss/Biz.sol, also verified on Etherscan): every signed path goes through _validateSignature (line 290); the unsigned paths require msg.sender == address(this) (line 85) or the EntryPoint with a validated flag.
- Ruled out: another key, owner or module: BizGuard (contractss/BizGuard.sol) holds per-account nonces and the ERC-4337 switch only.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile.
- Copies: 12 accounts delegate to 0x55e756ee933501b4ea8d7448b4521abde21f3a15 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's source: the delegate's every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; `copies` (12) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 12, every account on the delegate at block 26,650,000 (#3670).
