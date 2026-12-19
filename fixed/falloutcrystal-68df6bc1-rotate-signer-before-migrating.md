---
id: falloutcrystal-68df6bc1-rotate-signer-before-migrating
format: 2
title: Fallout Crystal mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admins can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  name: FalloutCrystal
  code: verified
  code_url: https://etherscan.io/address/0x68df6bc1df2bdfa09bb49528718106e547efe39a#code
  copies: 1
  admin: '0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: compare
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: '@massless.io/smart-contract-library/contracts/signature/Signature.sol'
  lines:
  - 34
  - 37
  has: if (signatureAddress != _signer) revert SignatureFailed(signatureAddress, _signer);
  says: the recovered address must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin
  for:
  - evidence-1
- id: p2sig
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: contracts/FalloutCrystal.sol
  lines:
  - 147
  - 162
  has: onlySignedTx(
  says: phase2Mint requires the stored signer's signature over the buyer, salt, jungle amount and quantity
  for:
  - what
- id: setter
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: contracts/FalloutCrystal.sol
  lines:
  - 376
  - 381
  has: _setSignerAddress(signerAddress_);
  says: setSignerAddress replaces the stored signer, guarded by onlyAdminOrModerator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roles
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: '@massless.io/smart-contract-library/contracts/utils/AdminPermissionable.sol'
  lines:
  - 21
  - 27
  has: modifier onlyAdminOrModerator() {
  says: the owner, admins and moderators pass onlyAdminOrModerator
  for:
  - evidence-2
- id: unpause
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: contracts/FalloutCrystal.sol
  lines:
  - 188
  - 190
  has: function unpauseMint() external onlyAdminOrModerator {
  says: the owner, an admin or a moderator can resume a paused sale
  for:
  - what
- id: state
  call: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  fn: getSaleState()(uint8)
  is: 2
  says: the sale state is 2, PAUSED
  for:
  - what
- id: type
  call: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  fn: getSaleType()(string)
  is: Phase2Mint
  says: the paused sale is phase 2
  for:
  - what
- id: signer
  call: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  fn: signerAddress()(address)
  is: '0xd497c27c285e9d32ca316e8d9b4ccd735dee4c15'
  says: the stored signer
  for:
  - what
- id: signercode
  code: '0xd497c27c285e9d32ca316e8d9b4ccd735dee4c15'
  is: empty
  says: the signer has no code, so it still signs here
  for:
  - notes
- id: owner
  call: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  fn: owner()(address)
  is: '0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f'
  says: the owner, who passes onlyAdminOrModerator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f'
  is: empty
  says: the owner is an account without code, able to send transactions
  for:
  - what
- id: supply1
  call: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 4811
  says: 4,811 of the 7,000 level-1 tokens are minted, so the supply cap is not reached
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: pays-eth
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: contracts/FalloutCrystal.sol
  line: 224
  has: if (msg.value != ethPrice) revert IncorrectEthValue();
  says: buyers pay the mint price in ETH to this contract
  for:
  - whose
- id: split
  source: '0x68df6bc1df2bdfa09bb49528718106e547efe39a'
  file: '@massless.io/smart-contract-library/contracts/utils/WithdrawalSplittable.sol'
  line: 87
  has: if (!payable(beneficiaries[i].wallet).send(amounts[i]))
  says: withdrawEth pays the contract's ETH only to its stored beneficiary wallets
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68df6bc1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FalloutCrystal: a stored-signer notice (PQ-17), re-rated from LOW to INFORMATIONAL. phase1Mint
    and phase2Mint pass through onlySignedTx (Signature.sol 28-41), which reverts unless ECDSA returns the stored
    _signer (0xd497c27c, no code at the block). setSignerAddress (376-381) replaces the signer, for the owner, an
    admin or a moderator. There is no ERC-1271 path. The sale is dormant, not closed: sale state 2 (paused) on Phase2Mint,
    4,811 of 7,000 level-1 tokens minted, endMint never called, and the owner has no code and can unpauseMint. The
    signer must move to real code before anything breaks, so this is a migration notice. Correction: the author
    left whose empty. I set it to operator: buyers pay the mint price in ETH to the contract (line 224), and withdrawEth
    sends it only to the stored beneficiary wallets (WithdrawalSplittable line 87). Refuter agreed with no objections
    (its answer is kept as refute-before-edit.json); verify_card accepted (--answer).'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlySignedTx (Signature.sol 34-37) reverts unless ECDSA returns the stored signer; setSignerAddress (376-381) replaces it; sale state 2 paused, owner live"
  claims: "3276e53cae55a5f5e7665813164725e1332604a93ef4b7199682237e69faf3b9"
related: []
---

## What happens

Fallout Crystal mints its sale tokens to buyers who bring a signature from one stored signer key. The sale is paused; the owner can resume it. If the signer's account takes real code, mints fail until a new signer is set; an EIP-7702 delegation keeps working.

## Evidence

- [onlySignedTx](https://etherscan.io/address/0x68df6bc1df2bdfa09bb49528718106e547efe39a#code) recovers the mint signature with ECDSA and reverts unless it is the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x68df6bc1df2bdfa09bb49528718106e547efe39a#code) lets the owner, an admin or a moderator replace the signer.

## Reviewer notes

### Mechanism

phase1Mint and phase2Mint (FalloutCrystal.sol 115-172) run whenSaleIsActive, maxSupplyLimit and onlySignedTx. onlySignedTx (Signature.sol 28-41) rejects a used hash, recovers the signer of the eth-signed hash with OpenZeppelin ECDSA (plain ecrecover, all gas) and reverts unless it equals the stored _signer. setSignerAddress (376-381) replaces _signer for the owner, a DEFAULT_ADMIN_ROLE holder or a MODERATOR_ROLE holder. State at block 26,438,999: sale state 2 (PAUSED), sale type Phase2Mint, signer 0xd497c27c285e9d32ca316e8d9b4ccd735dee4c15 (no code), owner 0x8e5f332a0662c8c06bdd1eed105ba1c4800d4c2f (no code). unpauseMint (188-190) returns a PAUSED sale to ACTIVE; startPhase1Mint and startPhase2Mint can also set a new phase; only endMint makes the sale FINISHED for good, and it has not been called. Supply caps are fixed in the constructor (7000, 2992, 8); totalSupply(1) is 4811, so room is left. Phase 2 also needs the buyer to hold or stake a Jungle Freaks Genesis token and caps a call at 5; phase 1 marks each Genesis token used. These are per-buyer conditions, not sale-wide guards. The path is dormant and a live owner can restart it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: Signature.sol and ECDSA.sol have no isValidSignature call.
- Ruled out: a fixed gas amount for the recovery: ECDSA.sol line 169 uses the ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: the sale is PAUSED, not FINISHED, and the owner is an account without code that can call unpauseMint.
- Ruled out: holdings: the ETH balance is 0 at the block; token balances were not listed, so the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
