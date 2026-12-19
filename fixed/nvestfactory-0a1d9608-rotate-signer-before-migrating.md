---
id: nvestfactory-0a1d9608-rotate-signer-before-migrating
format: 2
title: Nvest launches stop if the platform signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Launches need the signer key's ECDSA signature; the owner can replace it, so the holder must rotate
  before migrating.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  name: NvestFactory
  code: verified
  code_url: https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4fa474d40a74ee8ef61cad31720f7093e7ed7046'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Rotate the signer key with setSigner before that account takes real code; an EIP-7702 delegation can keep
  the current key.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: src/NvestFactory.sol
  line: 512
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: the launch requires the quote signature to recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: creator-sig
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: src/NvestFactory.sol
  line: 511
  has: SignatureChecker.isValidSignatureNow(creator, creatorDigest(lh), creatorSig)
  says: the creator's signature is checked by asking the creator's own account
  for:
  - what
- id: erc1271
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 22
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: an account with code is asked through ERC-1271, so a creator account with real code keeps working
  for:
  - notes
- id: builtin
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 140
  - 145
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which forwards all gas
  for:
  - notes
- id: rotate
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: src/NvestFactory.sol
  line: 277
  has: function setSigner(address s) external onlyOwner
  says: the owner replaces the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-only
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: src/NvestFactory.sol
  lines:
  - 456
  - 460
  has: onlyRelayer
  says: only the stored relayer account can submit a launch
  for:
  - notes
- id: deposit
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: src/NvestFactory.sol
  lines:
  - 396
  - 399
  has: if (msg.value != launchFee) revert DepositWrong();
  says: a creator pays the native launch fee in when depositing for a launch
  for:
  - what
- id: escrow-refund
  source: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  file: src/NvestFactory.sol
  lines:
  - 442
  - 450
  has: if (msg.sender != e.creator) revert NotCreator();
  says: only the creator reclaims an escrow, and the deposit returns to the creator after the signed deadline
  for:
  - whose
- id: signer-now
  call: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  fn: signer()(address)
  is: '0x4fa474d40a74ee8ef61cad31720f7093e7ed7046'
  says: the stored signer key that the quote signature must recover to
  for:
  - evidence-2
  - what
- id: owner-now
  call: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  fn: owner()(address)
  is: '0x4fa474d40a74ee8ef61cad31720f7093e7ed7046'
  says: the owner that can call setSigner is a live key
  for:
  - action
  - evidence-2
- id: relayer-now
  call: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  fn: relayer()(address)
  is: '0x4fa474d40a74ee8ef61cad31720f7093e7ed7046'
  says: the relayer that submits launches is the same account today
  for:
  - evidence-2
- id: not-paused
  call: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  fn: paused()(bool)
  is: false
  says: launches are not paused at the block
  for:
  - evidence-3
- id: launched
  call: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  fn: allTokensLength()(uint256)
  is: 3
  says: three tokens have launched through this factory
  for:
  - notes
- id: key-code
  code: '0x4fa474d40a74ee8ef61cad31720f7093e7ed7046'
  is: empty
  says: the signer key's account holds no code at the block
  for:
  - evidence-2
- id: key-live
  nonce: '0x4fa474d40a74ee8ef61cad31720f7093e7ed7046'
  is: 40
  says: the signer key's account is an active sender
  for:
  - notes
- id: real-launch
  tx: '0x1281242bc7a233393750501a5f3442cfe5393553cc41dead0fd6a7ed6a9f885d'
  to: '0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c'
  ok: true
  says: a real launch succeeded through this factory
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a1d9608, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice. NvestFactory launches require an ecrecover
    quote signature matching the stored signer (source line 512, no ERC-1271 branch there), one key that also holds
    owner and relayer (an EOA at the block, nonce 40), so if that account takes real code launches stop until setSigner
    rotates it. A real launch succeeded in Jan 2025 and paused is false, so the path is live; deposits are delayed,
    not locked, since creators can reclaim after the signed deadline. Both readers agree.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 511-512 match: creator sig via ERC-1271, quote via ecrecover to the stored signer; setSigner (277, owner-only) rotates it; path open and used (not paused, real launch)."
  claims: "ece1920235ad769136683a964f8135780ff3b0811afb857e0aee90d3fe4f3543"
related: []
---

## What happens

Creators pay a launch fee here; each launch needs the creator's and the platform signer's signatures. Its signature is recovered with ecrecover against a stored key the owner can replace. If that account takes real code, launches stop until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [launch code](https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code) recovers the platform signer's signature with ecrecover and requires the stored signer's key.
- [setSigner replaces the stored signer](https://etherscan.io/address/0x0a1d96085e2c6e2dc3e5ed89ac26707adf41644c#code); the same account is owner, relayer and signer today and holds no code.
- A [real launch](https://etherscan.io/tx/0x1281242bc7a233393750501a5f3442cfe5393553cc41dead0fd6a7ed6a9f885d) succeeded through this factory, and launches are not paused.

## Reviewer notes

### Mechanism

launch() is the only way to deploy a token here, and it is callable only by the stored relayer account (line 459). At the block one account, 0x4fA474d40A74eE8ef61CaD31720f7093e7ed7046, holds all three roles: owner(), relayer() and signer() all return it; it has sent 40 transactions and holds no code. _verify (src/NvestFactory.sol:511-512) first checks the creator's signature with SignatureChecker.isValidSignatureNow, which asks an account with code through ERC-1271 (SignatureChecker.sol:22-28), so a creator account that takes real code keeps working. It then recovers the quote signature with ECDSA.recover(quoteDigest(lh, startTick), signerSig) and requires it to equal the stored signer. That recovery is the ecrecover builtin (ECDSA.sol:142), which forwards all gas, so nothing fails before anyone migrates. Under EIP-8151 the builtin returns nothing for an account with real code, so recover reverts with BadSignature and every launch stops until the owner stores a replacement key with setSigner (line 277, owner-only). The key's own account is the owner, so it can install the replacement before it takes code; if its holder abandons the address instead, nothing can replace the key. Cancel and reclaim need no signature, and a stuck escrow returns to its creator after the signed deadline (lines 442-450), so deposits are delayed, not locked. Not paused; three tokens launched; the latest traced launch (block 26,252,131) succeeded with both signatures recovering to the signer key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The creator's path already handles accounts with code: the creator's signature goes through SignatureChecker.isValidSignatureNow, which asks an account with code through ERC-1271 (SignatureChecker.sol lines 22-28), so the fault is only the stored signer's key.
- Ruled out: No fixed-gas failure: the recovery is the ecrecover builtin (ECDSA.sol line 142), which forwards all gas; no call gives the precompile a constant amount.
- Ruled out: Not a re-checked signature: the quote is checked in the same call that launches, and the creator can reclaim a stuck escrow without any signature after the signed deadline (NvestFactory.sol lines 442-450), so no party is left holding a signature the signer could void by migrating.
- Ruled out: The path is open and used: launches are not paused, three tokens have launched, and a real launch succeeded at block 26,252,131.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
