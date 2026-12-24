---
id: contract-fec266a3-7702-own-key-only
format: 2
title: This account's owner key stops working if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account real code; no recovery or session signer is set.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  code: verified
  code_url: https://etherscan.io/address/0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea#code
  copies: 738
  family: '0x0436d3b0d17d7d9b0ca2b868cd438257a77f5bf1ccee111b0ba7c343e1112e73'
  admin: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or set a recover signer with setRecoverSigner before giving this account real
  code.
evidence_level: source
checks:
- id: delegation
  code: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  is: delegation
  target: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  says: the account is an EIP-7702 delegation to the DSRV smart account logic
  for:
  - evidence-2
  - what
  - whose
- id: owner-self
  call: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  fn: owner()(address)
  is: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  says: the account's owner is the account itself
  for:
  - whose
- id: owner-ecdsa
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/DSRVSmartAccount.sol
  line: 864
  has: return _verifyECDSASignature(hash, signatureData, address(this));
  says: an owner signature is checked by ECDSA against the account's own address
  for:
  - evidence-1
  - justification
  - what
- id: recover-compare
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/DSRVSmartAccount.sol
  lines:
  - 932
  - 933
  has: recovered == expectedSigner
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - what
- id: recover-unset
  call: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  fn: getRecoverSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no recover signer is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sessions-none
  call: '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  fn: activeSignerCount()(uint256)
  is: '0'
  says: no session signer is active
  for:
  - evidence-2
  - justification
  - what
- id: set-recover
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/auth/RecoverAuthorization.sol
  line: 60
  has: function setRecoverSigner(address signer) external onlyOwner {
  says: the owner can set a recover signer
  for:
  - action
- id: recover-finalize
  source: '0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea'
  file: src/DSRVSmartAccount.sol
  line: 467
  has: if ($.recoverSigner != msg.sender) revert RecoveryActionForbidden();
  says: the recover signer acts by its own call, without the owner's signature
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  is: '10000000000000'
  says: the account holds 0.00001 ETH
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0'
  is: '20000'
  says: the account holds 0.02 USDC
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fec266a3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to DSRVSmartAccount 1.0.0: owner signatures (also through
    ERC-1271, lines 656 and 864) count only when ECDSA recovers the account''s own address; no recover or session
    signer is set, and onlyOwner needs a call from the account itself, so as real code it would lock its 0.00001
    ETH and 0.02 USDC. setRecoverSigner is callable by its live key first. Re-rated to INFORMATIONAL PQ-20. Refuter
    agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the account delegates to DSRVSmartAccount, owner signatures require ECDSA recovery of the account's own address, no recover or session signer is set, balances read. INFORMATIONAL PQ-20 fits."
  claims: "ced181b03e86de306ba4b1e05bc1c8df1250299b4a5d85c31f9b7cef46fa7d56"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "4086a9bba4188c62c0cc7b7e36ec63188b0a590169387cc9aa3594eca36d259e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 738, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "ca15181137d377910911fc23c9f4f6e4b59b126f2cd270be2923dae2a16e2cd8"
related: []
---

## What happens

This account runs DSRV smart account logic through an EIP-7702 delegation and accepts an owner signature only if ECDSA recovers its own address. No recover or session signer is set. If the account takes real code, owner signatures stop counting and its ETH and USDC are stuck.

## Evidence

- [The account logic](https://etherscan.io/address/0x424b5d94cd8fc92ed77c0d1a85a15c4144ffb3ea#code) accepts an owner signature only if ECDSA recovers the account's own address.
- [The account](https://etherscan.io/address/0xfec266a3b8aed9ebe97400a7e4e3fa907ed4d8b0) delegates to that logic, has no recover or session signer, and holds 0.00001 ETH and 0.02 USDC.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to DSRVSmartAccount 1.0.0. execute and tryExecute check the signature in _isValidSignatureFromComponents: for the Owner type it calls _verifyECDSASignature(hash, sig, address(this)) (line 864), which requires ECDSA.tryRecover to return address(this) (lines 932-933). isValidSignature (ERC-1271) does the same (line 656). Every owner-only function (executeBatch, setRecoverSigner, addSessionSigner*) requires msg.sender == address(this) (SingleOwner line 30). Other signers: session signers (ECDSA or P256 passkeys, policy-limited) and one recover signer that acts by msg.sender after a 14-day challenge (finalizeRecovery, line 467). At the block the recover signer is zero and no session signer is active, so the owner key is the only authority. Under EIP-8151 the delegation still recovers; if the account takes this logic as real code, recovery of its own address returns nothing, and an account with code cannot send its own transactions (EIP-3607), so what it holds is locked unless a recover signer was set first.

### Checks

- Header facts: this address alone, at block 26,438,999; 738 accounts delegate to this code.
- Ruled out: an ERC-1271 path for the owner: isValidSignature itself recovers with ECDSA against address(this) (line 656), it never asks other code.
- Ruled out: a recover or session signer as a second path: getRecoverSigner() returns zero and activeSignerCount() returns 0 at the block.
- Ruled out: a fixed gas amount: the logic recovers with OpenZeppelin ECDSA.tryRecover, which uses the ecrecover builtin with all gas; nothing breaks with nobody migrating.
- Ruled out: other copies: the row's 738 other addresses run the same logic with their own signers and balances; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 739 -> 738, every account on the delegate at block 26,438,999 (#3670).
