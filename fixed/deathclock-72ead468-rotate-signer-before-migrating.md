---
id: deathclock-72ead468-rotate-signer-before-migrating
format: 2
title: DeathClock mints and resets stop if its voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  name: DeathClock
  code: verified
  code_url: https://etherscan.io/address/0x72ead468ce60a4096035ad0562eb26bf44b5d3e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc52351897e3295286ce38775e3741fb81bee928d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the DeathWish signer with setDeathWishSigner before the signer's account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: signer
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: deathWishSigner()(address)
  is: '0x03fb83c8c2edf4a1fc6b4518c4be081e4e065afc'
  says: the signer address the contract stores at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x03fb83c8c2edf4a1fc6b4518c4be081e4e065afc'
  is: empty
  says: the stored signer account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-mint
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: contracts/DeathClock.sol
  line: 241
  has: return ECDSA.recover(digest, signature);
  says: the mint voucher is recovered with ECDSA from its EIP-712 digest
  for:
  - evidence-1
  - what
- id: recover-reset
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: contracts/DeathClock.sol
  line: 274
  has: return ECDSA.recover(digest, signature);
  says: the reset voucher is recovered with ECDSA from its EIP-712 digest
  for:
  - evidence-1
  - what
- id: compare-mint
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: contracts/DeathClock.sol
  line: 195
  has: if (signer != deathWishSigner) revert InvalidDeathWish();
  says: a mint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: compare-reset
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: contracts/DeathClock.sol
  line: 122
  has: if (signer != deathWishSigner) revert InvalidDeathWish();
  says: a reset requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: oz-zero
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns no address is reported as an invalid signature
  for:
  - justification
  - what
- id: oz-throw
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 90
  - 93
  has: _throwError(error);
  says: ECDSA.recover throws the error that tryRecover returned
  for:
  - justification
  - what
- id: oz-revert
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes ECDSA.recover revert
  for:
  - justification
  - what
- id: setter
  source: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  file: contracts/DeathClock.sol
  lines:
  - 164
  - 166
  has: function setDeathWishSigner(address _deathWishSigner) external onlyOwner
  says: only the owner can replace the stored signer through setDeathWishSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: owner()(address)
  is: '0xc52351897e3295286ce38775e3741fb81bee928d'
  says: the owner that onlyOwner admits at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xc52351897e3295286ce38775e3741fb81bee928d'
  min: 1
  says: the owner account has sent transactions and can call the setter
  for:
  - action
- id: setter-ok
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  data: '0xf79e88e7000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xc52351897e3295286ce38775e3741fb81bee928d'
  reverts: false
  says: the owner's call to setDeathWishSigner passes in a simulation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-denied
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  data: '0xf79e88e7000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: setDeathWishSigner reverts for a non-owner caller
  for:
  - evidence-2
  - what
- id: public-mint
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: publicCanMint()(bool)
  is: true
  says: public minting is on at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: totalSupply()(uint256)
  is: 14
  says: 14 clocks are minted at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: maxSupply()(uint256)
  is: 500
  says: the collection is capped at 500 clocks
  for:
  - evidence-3
  - what
- id: no-erc1271
  selector: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract's code has no final ERC-1271 selector
  for:
  - notes
- id: no-legacy-1271
  selector: '0x72ead468ce60a4096035ad0562eb26bf44b5d3e4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract's code has no legacy ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-72ead468, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: DeathClock 0x72ead468ce60a4096035ad0562eb26bf44b5d3e4 recovers the signer
    with ECDSA in mint and reset and compares it with the stored deathWishSigner (DeathClock.sol 195, 122); setDeathWishSigner
    is onlyOwner and the owner 0xc523...928d is an account with an EIP-7702 delegation whose simulated call passes.
    The path is live at the block: publicCanMint is true and 14 of 500 clocks are minted; 0 calls in 90 days. Refuter
    agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept: mint and reset recover with ECDSA and compare to stored deathWishSigner (DeathClock.sol:195,122); onlyOwner setter :164; publicCanMint true, 14/500."
  claims: "1e3be6b82413cb3a4bb3bc708ae0a6fea7409b687fa939152d15e01260ae50fd"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accept: mint and reset recover with ECDSA and compare to stored deathWishSigner (DeathClock.sol:195,122); onlyOwner setter :164; publicCanMint true, 14/500."
  claims: "1e3be6b82413cb3a4bb3bc708ae0a6fea7409b687fa939152d15e01260ae50fd"
related: []
---

## What happens

DeathClock mints and resets clocks on a signature that recovers to its stored signer. If the signer's account takes real code, every mint and reset reverts; an EIP-7702 delegation keeps working. Public minting is on at the block with 14 of 500 clocks minted, and the owner can replace the signer.

## Evidence

- [DeathClock's verified source](https://etherscan.io/address/0x72ead468ce60a4096035ad0562eb26bf44b5d3e4#code) recovers each voucher with ECDSA and requires the recovered address to equal the stored signer.
- [The stored signer](https://etherscan.io/address/0x03fb83c8C2edF4A1fc6B4518c4bE081E4E065AfC) holds no code at the block; the owner's setDeathWishSigner replaces it and refuses any other caller.
- [The contract](https://etherscan.io/address/0x72ead468ce60a4096035ad0562eb26bf44b5d3e4#code) has public minting on at the block and 14 of 500 clocks minted.

## Reviewer notes

### Mechanism

mintDeathClock (and preMintDeathClock in the whitelist phase) calls _mintDeathClock, which hashes the DeathWish with EIP-712 and recovers the signature with OpenZeppelin ECDSA.recover; the recovered address must equal the stored deathWishSigner or the call reverts. reset does the same with a DeathReassigment voucher: _verifyReassigment recovers the signature and requires the result to equal deathWishSigner. setDeathWishSigner is onlyOwner and writes deathWishSigner. At the block deathWishSigner is 0x03fb83c8c2edf4a1fc6b4518c4be081e4e065afc, an account with no code, and owner is 0xc52351897e3295286ce38775e3741fb81bee928d, an account that has sent transactions and holds an EIP-7702 delegation. OpenZeppelin ECDSA.tryRecover treats a zero address from ecrecover as InvalidSignature and recover reverts with 'ECDSA: invalid signature'; under EIP-8151 ecrecover returns nothing once the recovered account has real code, so every mint and reset reverts until the owner replaces the signer. publicCanMint is true and 14 of 500 clocks are minted, so the mint path is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the contract's code has no isValidSignature selector (both final and legacy selectors absent), and both voucher paths call ECDSA.recover directly with no code check on the signer.
- Ruled out: Fixed gas: the recovery is the ecrecover call inside OpenZeppelin ECDSA.recover with no gas cap in the contract; the dossier has no replay or trace of a failing transaction.
- Ruled out: Signature re-checked after others relied on it: each voucher is verified in the same call that redeems it (mint or reset), not in a later call.
- Ruled out: Path closed: publicCanMint is true and 14 of 500 clocks are minted at the block, so mints are open; the owner can toggle the phase and replace the signer.
- Ruled out: Unused code: this address is not a proxy (the tool read the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty and no DELEGATECALL) and the dossier lists no copies.
- Ruled out: Key state: deathWishSigner is set to 0x03fb83c8c2edf4a1fc6b4518c4be081e4e065afc with no code at the block; setDeathWishSigner passes simulated from the owner and reverts for a non-owner.
- Ruled out: Fault usable today: none found on the paths read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
