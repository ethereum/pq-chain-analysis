---
id: radioactivefuturepunks-ffd163ef-rotate-signer-before-migrating
format: 2
title: Punks presale stops if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  name: RadioactiveFuturePunks
  code: verified
  code_url: https://etherscan.io/address/0xffd163efc5ce5fc707e8784ed535e143b572ae4a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x596633d399958f7ab8bffdc123af4fefc09e02a9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  file: contracts/RFPA.sol
  line: 1466
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the voucher is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  file: contracts/RFPA.sol
  line: 1461
  has: return recoverSigner(ethSignedMessageHash, signature) == signerAddress;
  says: the recovered address is compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  file: contracts/RFPA.sol
  line: 1310
  has: require(isValidSignature(_msgSender(), sig), "wallet not whitelisted");
  says: a phase 1 mint requires a valid voucher for the buyer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  file: contracts/RFPA.sol
  lines:
  - 1418
  - 1419
  has: signerAddress = _newSignerAddress;
  says: setSignerAddress, callable by the owner, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  fn: owner()(address)
  is: '0x596633d399958f7ab8bffdc123af4fefc09e02a9'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x596633d399958f7ab8bffdc123af4fefc09e02a9'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: signer
  storage: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000010'
  is: '0x0000000000000000000000004b1274e16226c6dd187b77ee08390f8eb3bc6227'
  says: the stored signer is still the deployment value
  for:
  - notes
- id: signer-code
  code: '0x4b1274e16226c6dd187b77ee08390f8eb3bc6227'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: active
  call: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  fn: saleIsActive()(bool)
  is: true
  says: the sale is active
  for:
  - what
- id: phase
  call: '0xffd163efc5ce5fc707e8784ed535e143b572ae4a'
  fn: salePhase()(uint8)
  is: 1
  says: the first presale phase, which requires a voucher
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ffd163ef, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RadioactiveFuturePunks: phase-1 presale mints need a voucher whose ecrecover result equals the stored
    signer, with no ERC-1271 path; the owner, an account without code, replaces it with setSignerAddress: PQ-17,
    INFORMATIONAL, liveness. The sale is active in phase 1 at the block (50 of 7,888 minted), idle for 90 days.
    Refuter agreed; no corrections.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Phase 1 mint needs a voucher compared with stored signerAddress (RFPA.sol:1310,1461,1466); owner (no code) can rotate it via setSignerAddress (1418); sale active, phase 1"
  claims: "7f9e1b50afab8d24f8f0c192359297add9f4d60be537d64ee4398e3f3a326503"
related: []
---

## What happens

This NFT sale mints presale tokens only to buyers who show an ECDSA voucher from a stored signer key. At the block the sale is active in its first presale phase. If the signer account takes real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xffd163efc5ce5fc707e8784ed535e143b572ae4a#code) recovers the voucher with ecrecover and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x596633d399958f7ab8bffdc123af4fefc09e02a9), an account without code, can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

mintFuturePunks requires saleIsActive and a salePhase other than 0. In phases 1 and 2 it requires isValidSignature(msg.sender, sig): the buyer's address is hashed with the Ethereum signed-message prefix, recovered with ecrecover and compared with the stored signerAddress. The buyer's own account is never recovered, so buyers whose accounts have real code are not affected; only the signer key is. setSignerAddress (onlyOwner) writes signerAddress. At block 26,438,999 the sale is active in phase 1, the signer in storage is still the deployment value 0x4b12...6227, an account without code, and the owner 0x5966...02a9 is an account without code. In phase 3 the mint needs no signature; the owner moves the phase forward with nextSalePhase.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the ecrecover result with signerAddress; there is no code check or ERC-1271 call.
- Ruled out: an unset or already-migrated key: the signer slot holds 0x4b1274e16226c6dd187b77ee08390f8eb3bc6227, an account without code.
- Ruled out: a closed path: saleIsActive is true and salePhase is 1 at the block; the owner can still change both.
- Ruled out: a direct path for the same act: the presale branches always require the voucher; only the owner moving to phase 3 drops the requirement for every buyer, which is a different sale.
- Ruled out: something that breaks with nobody migrating: ecrecover is called by Solidity with all remaining gas, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
