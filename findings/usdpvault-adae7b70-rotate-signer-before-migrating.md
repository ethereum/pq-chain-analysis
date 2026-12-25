---
id: usdpvault-adae7b70-rotate-signer-before-migrating
format: 2
title: USDP vault reserves wait on the operator's two signers vouching or rotating
status: confirmed
severity: CRITICAL
justification: Users' reserves leave only on both operator signatures; users cannot make the signers' accounts
  vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  name: UsdpVault
  code: verified
  code_url: https://etherscan.io/address/0xadae7b70ede8b76d9fca39c2ca8901d131a07613#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-locked
unfixed: third-party
action: Have both signers vouch for their signatures or rotate both keys through admin operation 1 before either
  account takes code.
evidence_level: source
checks:
- id: recover
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  line: 605
  has: (address a, ECDSA.RecoverError ea,) = ECDSA.tryRecover(digest, sigA);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
- id: check2
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  line: 607
  has: if (ea != ECDSA.RecoverError.NoError || eb != ECDSA.RecoverError.NoError || a != signerA || b != signerB)
    {
  says: the two recovered addresses must equal the stored signerA and signerB, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  lines:
  - 346
  - 362
  has: _check2(keccak256(abi.encode(RELEASE_TYPEHASH, withdrawKey, token, to, amount, deadline)), sigA, sigB);
  says: a withdrawal is paid only after both signatures pass
  for:
  - what
  - whose
- id: rebalance
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  lines:
  - 376
  - 384
  has: REBALANCE_TYPEHASH
  says: moving reserves to another vault needs both signatures
  for:
  - what
- id: adminsig
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  line: 476
  has: _check2(keccak256(abi.encode(ADMIN_TYPEHASH, op, a, b, adminNonce, deadline)), sigA, sigB);
  says: an admin operation needs both signatures
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigners
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  lines:
  - 478
  - 479
  has: _setSigners(_addr(a), _addr(b));
  says: admin operation 1 installs a new pair of signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  line: 21
  has: Immutable, no proxy.
  says: the contract is not upgradeable
  for:
  - what
- id: reserves
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: src/usdp/UsdpVault.sol
  line: 22
  has: Holds the reserves behind USDP on its chain.
  says: the tokens held back USDP that users hold
  for:
  - whose
- id: gas
  source: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the precompile with no gas amount set
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: txadmin
  tx: '0xfcbf8d803c622b09499667cf27ebcbf4653c3fe5e2bbe26b449e5d3d4c4285b1'
  to: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  ok: true
  says: the replayed transaction calls this vault directly and succeeded
  for:
  - evidence-2
- id: signera
  call: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  fn: signerA()(address)
  is: '0x2c4474130e150fa0bb4daa43e1b48555ce932769'
  says: signer A at the block is 0x2c44…2769
  for:
  - evidence-3
  - justification
- id: signerb
  call: '0xadae7b70ede8b76d9fca39c2ca8901d131a07613'
  fn: signerB()(address)
  is: '0xc274d416804d538d35205fba9d0cf532f2c5f400'
  says: signer B at the block is 0xc274…f400
  for:
  - evidence-3
  - justification
- id: codec274
  code: '0xc274d416804d538d35205fba9d0cf532f2c5f400'
  is: empty
  says: signer 0xc274…f400 has no code at the block
  for:
  - evidence-3
  - justification
- id: code2c44
  code: '0x2c4474130e150fa0bb4daa43e1b48555ce932769'
  is: empty
  says: signer 0x2c44…2769 has no code at the block
  for:
  - evidence-3
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-adae7b70, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UsdpVault: withdrawals, reserve moves and signer replacement all need ECDSA signatures from both
    stored signers, neither of which has code at the block. Re-rated from LOW to INFORMATIONAL (PQ-17), impact funds-locked:
    if one signer moves to real code unreplaced, the reserves stay locked. The refuter agreed; no correction by
    the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release, rebalance and signer changes all need both stored signers' ECDSA signatures (check2, release, rebalance, adminsig, setsigners); not upgradeable (immutable)"
  claims: "3f145d50dbe67d3c7fea39ee5208d83161afea4542a0ee1c25fe87e9387bd660"
- who: "skylenet:T-01a26db3-3a2b-7484-bd42-469e218eec0b, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the 2-of-2 recovery and signer replacement are source-checked; the real admin call succeeded, and evidence_level is source now that the unrecorded replays are gone."
  claims: "99d9f6019d543f92373a6425494d132bae12bd5325d549618dbec68750e48eba"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked every claim against the node re-runs in brief.md (all source, call, tx and code checks returned ok) and against the verified source: _check2 (UsdpVault.sol 603-610) recovers both signatures with ECDSA and requires the stored signerA and signerB, with no ERC-1271 path (no isValidSignature or 1626ba7e anywhere in src); signerA/signerB are written only by the constructor and admin op 1, which itself calls _check2, so no user can rotate the keys; the only unsigned exits, reclaimPending (24h) and claim, return a depositor's own pending coin or owed fees, and the owner functions (setPeer, setDelegate, lock) move no funds. The unfixed: third-party reading holds: users lose the reserves and can neither make the operator's signer accounts vouch (only the signer's own code can write the vouch) nor use the signer setter."
  claims: "dd6e44e3f1d68ca80a3a27935014f75e22f35d7f6b8dadd0d5840d5a16ce0072"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "aa428327950c4f57f39ef0a24cb47429f505e0ff9ee713f882fb31df06be7066"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks and header facts re-ran ok, no other card covers this issue; replacing a signer needs both current signers, so no replacement frees the funds: CRITICAL by R3/R4."
  claims: "aa428327950c4f57f39ef0a24cb47429f505e0ff9ee713f882fb31df06be7066"
related: []
---

## What happens

This vault pays withdrawals and moves its reserves only with ECDSA signatures of both stored signers, and replacing a signer needs both. The reserves are users' deposits, and no user can make the signers' accounts vouch once either takes code that does not.

## Evidence

- The [verified source](https://etherscan.io/address/0xadae7b70ede8b76d9fca39c2ca8901d131a07613#code) recovers both signatures with ECDSA and requires signer A and signer B, also to replace them.
- A real [admin call](https://etherscan.io/tx/0xfcbf8d803c622b09499667cf27ebcbf4653c3fe5e2bbe26b449e5d3d4c4285b1) to this vault succeeded at block 26,344,375.
- Signer A [0x2c44…2769](https://etherscan.io/address/0x2c4474130e150fa0bb4daa43e1b48555ce932769) and signer B [0xc274…f400](https://etherscan.io/address/0xc274d416804d538d35205fba9d0cf532f2c5f400) have no code at the block.

## Reviewer notes

### Mechanism

release, rebalance, swapPending, refundToElysium, cancel, resume, sendConfig and admin all call _check2 (lines 603-610), which recovers sigA and sigB over an EIP-712 digest with ECDSA.tryRecover and requires the first to equal signerA and the second signerB; there is no ERC-1271 path. signerA and signerB are written only by _setSigners (lines 612-617), called by the constructor and by admin op 1 (lines 471-479), which itself needs both signatures and the current adminNonce. So once either signer's account has real code, _check2 always reverts: the reserves (paid out by release, moved by rebalance) stay in the vault and no new signer can be installed. The contract has no proxy (line 21). pause accepts one signature of either signer (lines 449-457), so the other signer can still pause ids. Deposits need no key and keep arriving. Native deposits not yet swapped stay reclaimable by their depositor after 24 hours without any signature (reclaimPending, lines 305-317), and owed fee leftovers through claim (lines 320-328). The owner (Ownable, OAppCore) can only set the hub peer once, the LayerZero delegate, and lock; none of these moves funds or touches the signers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _check2 has none (lines 603-610); ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 148).
- Ruled out: a fixed gas amount or a failure with nobody migrating: the recovery calls the precompile with no gas amount set (ECDSA.sol line 148).
- Ruled out: a signature another party already relied on: release and the other 2-of-2 calls check the signatures in the same call that acts; a withdrawer relies on its burn on the other chain, not on a signature it holds, so this is not a rechecked signature.
- Ruled out: an owner path to the signers or the funds: the owner functions are setPeer (once, hub only), setDelegate and lock (lines 494-533, OAppCore lines 43 and 80); none writes signerA or signerB or moves tokens.
- Ruled out: a direct call for the same act: no function pays out or moves the token reserves without _check2; reclaimPending and claim return only a depositor's own pending native coin or owed fee leftover.
- Ruled out: a fix the users can run: the setter (admin operation 1, lines 471-479) recovers both current signers' signatures like _check2, so once either account has code that does not vouch, only the operator's signers can revive the checks; hence unfixed: third-party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: audit by another family: evidence-2 rested on replay runs the published record does not hold; it now rests on the real call and the source, and evidence_level is source.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
