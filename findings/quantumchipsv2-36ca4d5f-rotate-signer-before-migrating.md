---
id: quantumchipsv2-36ca4d5f-rotate-signer-before-migrating
format: 2
title: "QuantumChipsV2 free claims stop for good if its voucher signer takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  name: "QuantumChipsV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code
  proxy_of:
  copies: 1
  family: "0x487fca94457fa40e85e193c441d0657efa96527eafedcb0f7a50a326c7dec3ba"
  upgradeable: "no"
  admin: "0x3f665386b41fa15c5cccee983050a236e6a10108"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
unfixed: third-party
action: "Keep the voucher signer's account free of real code: the setup is locked, so only a new deployment can replace the key."
evidence_level: "source"
checks:
- id: claim-recover
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [253, 258]
  has: "address signer = ecrecover(claimDigest(msg.sender, deadline), v, r, s); require(signer != address(0) && signer == voucherSigner, \"BAD_VOUCHER\");"
  says: a free claim, one per wallet, requires ecrecover over the wallet and deadline to return the stored voucherSigner
  for: [what, evidence-1]
- id: claim-mint
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [263, 266]
  has: "_owners[id] = msg.sender;"
  says: a claim mints the chip to the claiming wallet
  for: [whose]
- id: claim-gated
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [247, 248]
  has: "require(setupLocked, \"NOT_READY\");"
  says: claims run only once the setup is locked
  for: [notes]
- id: locked
  call: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  fn: setupLocked()(bool)
  is: true
  says: the setup is locked at the block, so the claim path is open and the signer setter is closed
  for: [what, justification, action, evidence-2]
- id: signer-set
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [145, 158]
  has: "require(!setupLocked, \"LOCKED\");"
  says: setVoucherSigner, the only writer of voucherSigner after the constructor, refuses once the setup is locked
  for: [what, justification, action, evidence-2]
- id: signer-set-fn
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [156, 158]
  has: "function setVoucherSigner(address s) external onlyOwner onlyBeforeLock { voucherSigner = s; }"
  says: the setter carries the onlyBeforeLock guard
  for: [justification, action, evidence-2]
- id: lock-once
  source: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  file: contracts/QuantumChipsV2.sol
  lines: [190, 196]
  has: "function lockSetup() external onlyOwner onlyBeforeLock {"
  says: lockSetup, the only writer of setupLocked, sets it to true and itself refuses once locked, so the lock cannot be undone
  for: [justification, action, notes]
- id: signer
  call: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  fn: voucherSigner()(address)
  is: "0xb7212eba6e01d7e125ed56099266ed375bb0bdc4"
  says: the stored voucher signer at the block
  for: [what, evidence-3]
- id: signer-code
  code: "0xb7212eba6e01d7e125ed56099266ed375bb0bdc4"
  is: empty
  says: the voucher signer's account has no code
  for: [evidence-3]
- id: signer-nonce
  nonce: "0xb7212eba6e01d7e125ed56099266ed375bb0bdc4"
  is: 0
  says: the voucher signer's account has sent no transaction, so it is presumed live
  for: [evidence-3]
- id: no-1271
  bytecode: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  has: "1626ba7e"
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for: [evidence-1, notes]
- id: no-1271-legacy
  bytecode: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  has: "20c13b0b"
  absent: true
  says: the runtime code holds no legacy ERC-1271 isValidSignature(bytes,bytes) selector
  for: [notes]
- id: claim-end
  call: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  fn: claimEnd()(uint256)
  is: 0
  says: the claim window has no end
  for: [what, notes]
- id: free-minted
  call: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  fn: freeMinted()(uint256)
  is: 1
  says: one free chip has been claimed at the block
  for: [notes]
- id: free-cap
  call: "0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7"
  fn: freeCap()(uint256)
  is: 1000
  says: the free lane allows 1,000 chips, so free claims remain
  for: [what, notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: who-sends
  source: '0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7'
  file: 'contracts/QuantumChipsV2.sol'
  line: 257
  has: 'address signer = ecrecover(claimDigest(msg.sender, deadline), v, r, s);'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (QuantumChipsV2.sol:247-258) needs ecrecover to return voucherSigner; setVoucherSigner is onlyBeforeLock and setupLocked reads true, so the key is fixed; no ERC-1271"
  claims: "ed512452177dcd7928611dc658045cc038cf23782de3b300deb9a7a39c903597"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "60bc42026e3b9a03fdff7fb6b623163701a96c9c8fd55ee665a1f80b32efe708"
related: []
---

## What happens

This NFT contract gives each wallet one free chip against an EIP-712 voucher from its stored voucher signer, checked with ecrecover only. The setup is locked, so no function can replace that signer: if its account takes real code, free claims stop for good. Minters can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code) mints a free chip only when ecrecover returns the stored voucherSigner; the contract has no ERC-1271 call.
- [setVoucherSigner](https://etherscan.io/address/0x36ca4d5f4d7a4ede01dbb612963530f08d6b16b7#code) works only before lockSetup, and the setup is locked: no function can change the signer now.
- [The voucher signer's account](https://etherscan.io/address/0xb7212eba6e01d7e125ed56099266ed375bb0bdc4) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

claim(deadline, v, r, s) (lines 247-272) requires setupLocked, the open window, msg.sender == tx.origin, an unexpired deadline, no earlier claim by the wallet and free supply left, then requires ecrecover over the EIP-712 digest of (wallet, deadline) to return voucherSigner (lines 257-258) and mints the chip to the caller. voucherSigner is written only by the constructor and by setVoucherSigner (onlyOwner, onlyBeforeLock, lines 156-158). lockSetup (lines 190-196) is the only writer of setupLocked, sets it to true and is itself onlyBeforeLock, so the lock is permanent. At block 26,590,000 setupLocked is true, claimEnd is 0 (no end), and freeMinted is 1 of a freeCap of 1,000: the signed path is live and its key can no longer be replaced. The voucher signer 0xb721…bdc4 has no code and nonce 0. Under EIP-8151, if that account takes real code, ecrecover no longer returns it and every free claim reverts BAD_VOUCHER for good; the paid lane (mintPaid) needs no signature and is unaffected. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts at block 26,590,000; row 372 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x487fca94`, 1 address of the sweep runs this code.
- Read at the block: setupLocked true, voucherSigner 0xb721…bdc4 (no code, nonce 0), owner 0x3f66…0108 (no code, nonce 61), claimStart 1, claimEnd 0, freeMinted 1, freeCap 1,000, balance 0.
- Ruled out: a way to replace the signer: the verified source (exact match) has no other write to voucherSigner or setupLocked, no delegatecall and no proxy; the contract is not upgradeable.
- Ruled out: ERC-1271: the source calls ecrecover only, and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a direct twin for the signer: no function lets the voucher signer grant a free claim by calling; mintPaid is a separate paid act.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): setupLocked reads true at the block, not false; the claim path is live and the signer can no longer be rotated. Rewrote title, justification, action, What happens, Evidence (three bullets) and Mechanism; fixed the claim-gated check's wording; added checks for the lock, the signer's code and nonce, ERC-1271 absence and the mint recipient; set value.whose to users.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
