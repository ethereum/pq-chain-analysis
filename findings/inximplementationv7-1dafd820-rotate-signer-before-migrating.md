---
id: inximplementationv7-1dafd820-rotate-signer-before-migrating
format: 2
title: INX rerolls stop if the stored signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner, a live key, can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dafd82031eff6863adf3a25907310faee72ca5f'
  name: INXImplementationV7
  code: verified
  code_url: https://etherscan.io/address/0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb#code
  proxy_of: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  copies: 2
  family: 357b101b25dc0319ba9899d981a3057c
  upgradeable: 'yes'
  admin: '0xfde203d881dce53e35e1e313c48f9676927a4ecf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 729
impact: liveness
action: Set a new signer with setSigner before the signer's account moves to real code, and before reopening rerolls.
evidence_level: source
checks:
- id: ecdsa-reroll
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  line: 419
  has: if (ECDSA.recover(ethHash, signature_) != INXStorage.layout().signer) revert InvalidSignature();
  says: reroll requires ECDSA to recover the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-batch
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  line: 457
  has: if (ECDSA.recover(ethHash, signature_) != INXStorage.layout().signer) revert InvalidSignature();
  says: batchReroll requires ECDSA to recover the stored signer
  for:
  - what
- id: precompile
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: setsigner
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  lines:
  - 532
  - 533
  has: function setSigner(address signer_) external onlyOwner {
  says: setSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
- id: onlyowner
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/OwnableUpgradeable.sol
  line: 82
  has: if (owner() != _msgSender()) {
  says: owner-only functions check the caller, not a signature
  for:
  - action
  - evidence-1
- id: setphase
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  lines:
  - 519
  - 520
  has: function setPhase(uint8 phase_) external onlyOwner {
  says: the owner sets the phase
  for:
  - evidence-2
  - what
- id: phasecheck
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  line: 410
  has: if (INXStorage.layout().phase != 4) revert ErrWrongPhase();
  says: rerolls need phase 4
  for:
  - what
- id: cap
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  line: 729
  has: if (totalSupply_ + quantity_ > PUBLIC_MINT_CAP) revert ErrMaxSupplyReached();
  says: the mints stop once the public cap of 2,499 is reached
  for:
  - what
- id: maxrerolls
  source: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  file: src/INXImplementationV7.sol
  line: 424
  has: if (s.rerollCount >= MAX_REROLLS) revert ErrMaxRerollsReached();
  says: rerolls stop at 593
  for:
  - what
- id: signer
  call: '0x1dafd82031eff6863adf3a25907310faee72ca5f'
  fn: signer()(address)
  is: '0xcca3b97da10fba4abda1b4309121ef73c8500870'
  says: the stored signer at the block
  for:
  - what
- id: signereoa
  code: '0xcca3b97da10fba4abda1b4309121ef73c8500870'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: owner
  call: '0x1dafd82031eff6863adf3a25907310faee72ca5f'
  fn: owner()(address)
  is: '0xb4edd0d89bb0ea0864ffaa381fa226087d8ee8c9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownereoa
  code: '0xb4edd0d89bb0ea0864ffaa381fa226087d8ee8c9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xb4edd0d89bb0ea0864ffaa381fa226087d8ee8c9'
  is: 103
  says: the owner has sent 103 transactions, a live key
  for:
  - action
  - evidence-2
  - justification
- id: phase
  call: '0x1dafd82031eff6863adf3a25907310faee72ca5f'
  fn: phase()(uint8)
  is: 0
  says: 'the phase is 0 at the block: no mint and no reroll is open'
  for:
  - what
- id: supply
  call: '0x1dafd82031eff6863adf3a25907310faee72ca5f'
  fn: totalSupply()(uint256)
  is: 2500
  says: all 2,500 tokens are minted
  for:
  - what
- id: rerolls
  call: '0x1dafd82031eff6863adf3a25907310faee72ca5f'
  fn: rerollCount()(uint256)
  is: 561
  says: 561 of 593 rerolls are used
  for:
  - what
- id: implsigner
  call: '0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation has no signer of its own
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1dafd820, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INX proxy (implementation V7): rerolls accept only an OpenZeppelin ECDSA signature from one stored
    signer, no ERC-1271; mints are closed (supply 2,500), rerolls are dormant but the owner (no code, nonce 103)
    can reopen them with setPhase and replace the signer with setSigner. Migration notice: INFORMATIONAL PQ-17 (re-rated
    from LOW). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reroll needs the stored signer by ECDSA; setSigner is owner-only and the owner is a live code-less key with 103 transactions"
  claims: "e5b00fe728046a328e54a741336f8ccc421550770b26d589c3682fb1d476a73b"
related: []
---

## What happens

INX holders pay for a reroll only with an ECDSA signature from one stored signer key. Mints are sold out; rerolls are off, and the owner can turn them back on. If the signer's account takes real code, rerolls fail; an EIP-7702 delegation keeps working.

## Evidence

- [reroll](https://etherscan.io/address/0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb#code) accepts a reroll only if ECDSA recovers the stored signer; setSigner, owner only, replaces it.
- The [owner](https://etherscan.io/address/0xb4edd0d89bb0ea0864ffaa381fa226087d8ee8c9), an account without code that has sent 103 transactions, can set the phase and the signer.

## Reviewer notes

### Mechanism

The proxy runs INXImplementationV7. Every signed function (mint_pyramidsQuirkling, mint_mintPass, mint_eth, mint_quirklingETH, reroll, batchReroll) hashes its terms with msg.sender, applies the eth-signed prefix and requires OpenZeppelin ECDSA.recover (the ecrecover precompile, ECDSA.sol line 142) to equal INXStorage.layout().signer (lines 249, 292, 334, 374, 419, 457). The four mints need phase 1 to 3 and pass _validateSupplyCap (line 729: totalSupply + 1 must not exceed 2,499); totalSupply is 2,500 at the block and no function lowers it, so the mints are closed for good. reroll and batchReroll need phase 4 (lines 410, 443) and rerollCount below 593 (lines 89, 424); at the block phase is 0 and rerollCount is 561, so rerolls are dormant and setPhase (owner only, line 519) can reopen them, with 32 left. setSigner (line 532, onlyOwner) replaces the signer; onlyOwner checks msg.sender (OwnableUpgradeable line 82), so the owner can call it whatever its own account holds. The signer at the block, 0xcca3...0870, is an account without code that has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the six signed functions compare only the recovered address with the stored signer.
- Ruled out: a fixed gas amount: ECDSA.recover calls Solidity's ecrecover builtin (ECDSA.sol line 142), which forwards the remaining gas.
- Ruled out: a signature another party relies on (rated issue): the signer's signature authorizes an action the holder takes at once in the same call; nothing signed is rechecked later, and batchReroll signatures expire after 5 minutes (line 446).
- Ruled out: path closed for good: the mints are (supply 2,500 above the cap of 2,499), but rerolls are only off (phase 0) and the owner, a live key, can set phase 4 again with 32 rerolls left.
- Ruled out: the implementation 0xffc5e4a7e361f94282090f3cdb0be7eecb7528eb is not used on its own: its signer and owner read as zero at the block.
- Ruled out: copies: the row reports 2 addresses running this code; the dossier lists none, and the other is presumably the implementation above. This proxy is in use on its own.
- Ruled out: the latest 90-day calls (729) are transfers and approvals; the recovery history shows 906 recoveries of the stored signer up to block 24,473,716, read from the dossier and not re-checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
