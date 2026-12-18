---
id: phasedmintnftupgradeable-1dba0406-rotate-signer-before-migrating
format: 2
title: NFT mint vouchers stop verifying if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  name: PhasedMintNFTUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x7896549dc34bd58130a8dccfff77b64fdbefd38f#code
  proxy_of: '0x7896549dc34bd58130a8dccfff77b64fdbefd38f'
  copies: 7
  family: e0891aff28c81a0442539c922834d296
  upgradeable: 'no'
  admin: '0x71a974f7988d812e909972388404fbbaed4611e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setMintSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: mintcall
  source: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  file: contracts/upgradeable/PhasedMintNFTUpgradeable.sol
  line: 336
  has: _redeemVoucher(phaseId, quantity, notBefore, deadline, nonce, signature);
  says: mint redeems a signed voucher before it mints
  for:
  - what
- id: recover
  source: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  file: contracts/upgradeable/SignatureGateUpgradeable.sol
  line: 133
  has: address recovered = ECDSA.recover(digest, signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  file: contracts/upgradeable/SignatureGateUpgradeable.sol
  line: 134
  has: if (recovered != mintSigner) revert VoucherInvalidSignature();
  says: the mint reverts unless the recovered address is the stored mint signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  file: contracts/upgradeable/SignatureGateUpgradeable.sol
  lines:
  - 68
  - 71
  has: function setMintSigner(address newSigner) external onlyOwner { if (newSigner == address(0)) revert InvalidMintSigner();
    address previous = mintSigner; mintSigner = newSigner;
  says: the owner can replace the mint signer with any nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  file: contracts/upgradeable/PhasedMintNFTUpgradeable.sol
  lines:
  - 431
  - 451
  has: phase.endTime = endTime_;
  says: updatePhase lets the owner set a phase's start and end times and active flag again
  for:
  - what
- id: signer
  call: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  fn: mintSigner()(address)
  is: '0x4d885961d86285b5bc5a0a44dec586e2d0dfad51'
  says: the stored mint signer key at the block
  for:
  - what
- id: signercode
  code: '0x4d885961d86285b5bc5a0a44dec586e2d0dfad51'
  is: empty
  says: the mint signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  fn: owner()(address)
  is: '0x71a974f7988d812e909972388404fbbaed4611e9'
  says: the owner that can call setMintSigner and updatePhase
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x71a974f7988d812e909972388404fbbaed4611e9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x71a974f7988d812e909972388404fbbaed4611e9'
  min: 286
  says: the owner account has sent at least 286 transactions, so it is in use
  for:
  - evidence-2
- id: phase0
  call: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  fn: canMint(address,uint256,uint64,uint32,bytes32[])(bool,string)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 1
  - 1
  - []
  is:
  - false
  - Phase ended
  says: phase 0 had ended at the block
  for:
  - what
- id: phase1
  call: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  fn: canMint(address,uint256,uint64,uint32,bytes32[])(bool,string)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 1
  - []
  is:
  - false
  - Phase ended
  says: phase 1 had ended at the block
  for:
  - what
- id: phases
  call: '0x1dba0406a969788febb58b59cf930a8fd7545376'
  fn: phaseCount()(uint256)
  is: 2
  says: the collection has two sale phases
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
- who: r-1dba0406, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PhasedMintNFTUpgradeable clone: mints need a voucher whose ECDSA signature recovers to the stored
    mintSigner (no code, never sent a transaction), no ERC-1271; both sale phases ended at the block and nothing
    was minted, but the live owner (nonce 286) can reopen them with updatePhase and replace the signer with setMintSigner,
    so the path is dormant. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _redeemVoucher (SignatureGateUpgradeable.sol:133-134) needs ECDSA from mintSigner; owner setMintSigner (68-71) rotates; canMint shows both phases ended, updatePhase reopens: dormant"
  claims: "9cf3a1501df8976c8a42fe835228dae73b463415e953fa74ffa8c36709c9a0c9"
related: []
---

## What happens

Public mints of this NFT collection need a voucher signed with ECDSA by one stored mint signer key. Both sale phases had ended at the block; the owner can reopen them. If the signer's account takes real code, vouchers fail until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x1dba0406a969788febb58b59cf930a8fd7545376#code) recovers each voucher signature with ECDSA and reverts unless it equals the stored mint signer.
- setMintSigner lets the [owner](https://etherscan.io/address/0x71a974f7988d812e909972388404fbbaed4611e9) replace the signer key.

## Reviewer notes

### Mechanism

mint (PhasedMintNFTUpgradeable.sol line 336) calls _redeemVoucher before any phase check. _redeemVoucher (SignatureGateUpgradeable.sol lines 120-138) checks the time window and nonce, recovers the EIP-712 voucher digest with ECDSA.recover (line 133) and reverts VoucherInvalidSignature unless the result equals the stored mintSigner (line 134). setMintSigner (lines 68-73, onlyOwner) replaces mintSigner with any nonzero address. The address is an EIP-1167 clone of 0x7896549d...; it was initialized with its own owner and signer, so it is in use itself. At block 26,438,999: mintSigner 0x4d88...ad51 has no code and nonce 0 (presumed live); owner 0x71a9...11e9 is an account with no code and nonce 286; mintingActive is true; phase 0 (whitelist) and phase 1 (public) both report 'Phase ended' from canMint; totalMinted is 0. updatePhase and createPhase (onlyOwner) can open new windows, so the signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _redeemVoucher only calls ECDSA.recover and compares (lines 133-134).
- Ruled out: a path closed for good: both phases ended, but updatePhase (lines 431-451) and createPhase let the live owner reopen minting.
- Ruled out: a signature another party relies on: a minter pays only when mint succeeds, so a voucher voided by migration costs the minter nothing; a notice, not a rated finding.
- Ruled out: a direct path: ownerMint (line 544) mints without a voucher but only for the owner; public minters have no path without a voucher.
- Ruled out: the tx.origin == msg.sender gate (line 329) concerns minters, not the signer key, and is not filed on its own.
- Ruled out: holdings: value is 0 ETH and no priced tokens; unpriced token balances were not read, so the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
