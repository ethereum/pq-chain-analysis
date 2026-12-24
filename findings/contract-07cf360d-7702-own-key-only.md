---
id: contract-07cf360d-7702-own-key-only
format: 2
title: Swap account would lose its signed swaps if it took this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes the logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07cf360d551b5d81160fac95dcaa30be9c122430'
  code: verified
  code_url: https://etherscan.io/address/0xc07149a0e0eabfd88280c720feaeac8b30e87d2f#code
  copies: 3
  family: '0x52d6b21465528de97ea93283b0b185d9fef0e1c9a6d17e89835f3bfc86ebcc3d'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move funds out first, before giving this account real code: this logic
  accepts only its own key.'
evidence_level: source
checks:
- id: deleg
  code: '0x07cf360d551b5d81160fac95dcaa30be9c122430'
  is: delegation
  target: '0xc07149a0e0eabfd88280c720feaeac8b30e87d2f'
  says: the account's code is an EIP-7702 delegation to PaySmartSwap
  for:
  - justification
  - what
  - whose
- id: user
  source: '0xc07149a0e0eabfd88280c720feaeac8b30e87d2f'
  file: contracts/swap/PaySmartSwap.sol
  line: 12
  has: 用户通过 EIP-7702 委托此合约代码到自己的 EOA 地址
  says: the logic is meant for users who delegate their own EOA to it
  for:
  - whose
- id: nonce
  nonce: '0x07cf360d551b5d81160fac95dcaa30be9c122430'
  is: 11
  says: 'the account has a nonce of 11: it has sent transactions with its own key'
  for:
  - whose
- id: recover
  source: '0xc07149a0e0eabfd88280c720feaeac8b30e87d2f'
  file: contracts/swap/PaySmartSwap.sol
  line: 147
  has: address signer = ECDSA.recover(ethSignedMessageHash, signature);
  says: execute recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: self
  source: '0xc07149a0e0eabfd88280c720feaeac8b30e87d2f'
  file: contracts/swap/PaySmartSwap.sol
  line: 150
  has: require(signer == address(this), "Invalid signature");
  says: the signer must be the account the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc07149a0e0eabfd88280c720feaeac8b30e87d2f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - action
  - what
- id: pm
  call: '0x769895d6259da19d9309d760f0ed97dcfd05103b'
  fn: isAuthorizedPaymaster(address)(bool)
  args:
  - '0x7c44295fdfe4c788cf5745881fa414f8f620292c'
  is: true
  says: 'the paymaster that calls this account is authorised at the block: the signed path is live'
  for:
  - what
- id: reg
  call: '0x07cf360d551b5d81160fac95dcaa30be9c122430'
  fn: PAYMASTER_REGISTRY()(address)
  is: '0x769895d6259da19d9309d760f0ed97dcfd05103b'
  says: the registry the account's logic asks
  for:
  - notes
- id: paused
  call: '0x769895d6259da19d9309d760f0ed97dcfd05103b'
  fn: paused()(bool)
  is: false
  says: the registry is not paused
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x07cf360d551b5d81160fac95dcaa30be9c122430'
  is: 4697653833087460
  says: the account holds 0.0047 ETH
  for:
  - action
  - what
- id: txok
  tx: '0x73f01ea18aa36e7da0b7f903773704ee9ea18329464c9645e387950f8983f099'
  to: '0x07cf360d551b5d81160fac95dcaa30be9c122430'
  ok: true
  says: a paymaster's call to execute (selector 0x55197395) on this account succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07cf360d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account on PaySmartSwap: execute needs OZ 5.1 ECDSA recovery to the account itself;
    PQ-20 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. EIP-7702 account on PaySmartSwap: execute needs OZ 5.1 ECDSA recovery to the account itself; PQ-20 INFORMATIONAL. Refuter agreed."
  claims: "f16ba47f9d24473904436c7fcac05323aee312786a5e3739be2e4710c721a3d4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "1d86a6959e787d1988a325d2a58ccd61a898eb682c7c9d9634c0d5024494b27d"
related: []
---

## What happens

This account delegates to swap logic that runs a paymaster's swap or transfer only if the signature recovers to the account itself. A delegation keeps working; as real code its own signatures would stop counting and what it holds would be locked.

## Evidence

- [execute](https://etherscan.io/address/0xc07149a0e0eabfd88280c720feaeac8b30e87d2f#code) recovers the signer with ECDSA and requires it to equal the account's own address.
- A [paymaster transaction](https://etherscan.io/tx/0x73f01ea18aa36e7da0b7f903773704ee9ea18329464c9645e387950f8983f099) called execute on this account and succeeded.

## Reviewer notes

### Mechanism

The address is an account whose code is an EIP-7702 delegation to PaySmartSwap (0xc071...7d2f, verified). execute (lines 120-174) is open to a paymaster the registry authorises (lines 91-98); it checks the deadline and order index, builds a digest of the order, the call data, address(this), the chain id and the deadline, recovers it with OpenZeppelin 5.1.0 ECDSA.recover (line 147) and requires signer == address(this) (line 150), then self-calls smartSwap or transferWithFee, which are onlySelf. There is no stored key, owner or ERC-1271 path. At block 26,438,999 the registry 0x7698...103b reports paymaster 0x7c44...292c authorised and is not paused, so the signed path is live. Under EIP-8151 a delegation still recovers; if the account took this logic as real code, recovery returns nothing and execute reverts, and an account with real code cannot send its own transactions, so what it holds would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 or code-first check: the logic calls ECDSA.recover directly (line 147), not SignatureChecker, and the isValidSignature selector 0x1626ba7e is absent from its code.
- Ruled out: a direct path after migration: smartSwap and transferWithFee are onlySelf (line 87); today the key holder can call them by sending a transaction to its own address, but an account with this logic as real code cannot send transactions and the logic has no validation entry of its own.
- Ruled out: a failure with nobody migrating: the recovery uses the library's staticcall with all gas, no fixed gas amount; the dossier lists no replays for this code.
- Ruled out: transaction 0x80f0...dd94 to this account (block 25,838,464) reverted with 'Router not trusted' in smartSwap, after the signature check, so it says nothing about the signature.
- Ruled out: copies: the study counts 6 addresses with this code; the dossier names none, and this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 6 -> 3, every account on the delegate at block 26,438,999 (#3670).
