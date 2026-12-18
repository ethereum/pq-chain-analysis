---
id: contract-6665b63a-7702-own-key-only
format: 2
title: UxuySmartProxyV3 account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x6665b63a1371715cc5c7e2928ac0f3527452a941"
  name: UxuySmartProxyV3
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b399090530a5884e387a08d718faf6b1f7bc41d#code
  proxy_of:
  copies: 12
  family: '0xff62e882cceff964cbf01763a7f8b7627f5a1050688061f5a305aea245c1e4fe'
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: source
checks:
- id: deleg
  code: '0x6665b63a1371715cc5c7e2928ac0f3527452a941'
  is: delegation
  target: '0x0b399090530a5884e387a08d718faf6b1f7bc41d'
  says: 'the account''s code is an EIP-7702 delegation to UxuySmartProxyV3'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x6665b63a1371715cc5c7e2928ac0f3527452a941'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6665b63a1371715cc5c7e2928ac0f3527452a941'
  is: '220962958420'
  says: the account holds 0.000000221 ETH
  for:
  - evidence-3
- id: name
  source: '0x0b399090530a5884e387a08d718faf6b1f7bc41d'
  file: contracts/UxuySmartProxyV3.sol
  line: 19
  has: contract UxuySmartProxyV3
  says: the verified logic is UxuySmartProxyV3
  for:
  - name
  - what
- id: own
  source: '0x0b399090530a5884e387a08d718faf6b1f7bc41d'
  file: contracts/UxuySmartProxyV3.sol
  line: 125
  has: 'require(recovered == address(this), "Invalid owner signature");'
  says: a relayed batch runs only when the recovered signer is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x0b399090530a5884e387a08d718faf6b1f7bc41d'
  file: contracts/UxuySmartProxyV3.sol
  line: 194
  has: '_verifyOwnerSig(_hashTypedData(_executeStructHash(params)), params.ownerSignature);'
  says: executeBatchByAdmin checks the owner signature before any call
  for:
  - evidence-1
  - what
- id: own-1271
  source: '0x0b399090530a5884e387a08d718faf6b1f7bc41d'
  file: contracts/UxuySmartProxyV3.sol
  line: 260
  has: 'if (err == ECDSA.RecoverError.NoError && recovered == address(this)) {'
  says: isValidSignature accepts only a signature recovering the account itself
  for:
  - evidence-1
- id: self
  source: '0x0b399090530a5884e387a08d718faf6b1f7bc41d'
  file: contracts/UxuySmartProxyV3.sol
  line: 79
  has: 'msg.sender == address(this) && tx.origin == address(this),'
  says: the direct batch runs only when the account calls itself from its own transaction
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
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

This account runs UxuySmartProxyV3 through an EIP-7702 delegation, which keeps working. A platform admin relays batches only with the account's own signature; other batches need its own call. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [verified logic](https://etherscan.io/address/0x0b399090530a5884e387a08d718faf6b1f7bc41d#code) runs an admin-relayed batch, and answers isValidSignature, only when the signature recovers the account itself.
- Its [direct batch](https://etherscan.io/address/0x0b399090530a5884e387a08d718faf6b1f7bc41d#code) runs only when the account calls itself from its own transaction.
- The [account](https://etherscan.io/address/0x6665b63a1371715cc5c7e2928ac0f3527452a941) delegates to this logic, has nonce 1 and holds 0.000000221 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to UxuySmartProxyV3 0x0b399090530a5884e387a08d718faf6b1f7bc41d (verified). executeBatchByAdmin (lines 181-212) may be called by a registry-approved admin, checks a deadline and the stored nonce, and requires an EIP-712 signature over the calls, gas fee and gas receiver, whose recovered signer must equal address(this) (lines 122-126, 194). executeBatch (line 166) and pause/unpause require msg.sender == tx.origin == address(this) (lines 77-83). isValidSignature returns the magic value only for address(this) (lines 258-264). There is no stored key or module. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 12 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x0b399090530a5884e387a08d718faf6b1f7bc41d)
- the delegate 0x0b399090530a5884e387a08d718faf6b1f7bc41d is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x6665b63a1371715cc5c7e2928ac0f3527452a941: not verified
- Sourcify/Blockscout/Routescan for 0x0b399090530a5884e387a08d718faf6b1f7bc41d: verified, name UxuySmartProxyV3
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the registry's admins signing for the account: they only relay; every relayed batch needs the account's own signature (line 194).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.tryRecover calls the ecrecover builtin with all gas.
- Copies: 12 accounts delegate to 0x0b399090530a5884e387a08d718faf6b1f7bc41d at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The registry can pause all accounts globally (line 92), which stops both batch paths; it cannot sign for the account. The registry was not read.
