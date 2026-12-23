---
id: token-d31a0cf0-fixed-signer
format: 2
title: StopDAO token claims stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; the key is fixed and claimants cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  name: token
  code: verified
  code_url: https://etherscan.io/address/0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: claim-selector
  selector: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: claim(uint256,uint8,bytes32,bytes32)
  says: the runtime code carries the claim selector
  for:
  - evidence-1
  - what
- id: claim-digest
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 295
  has: bytes32 digest = sha256(abi.encodePacked(msg.sender, amount.toString()));
  says: the signed digest binds the caller's address and the decimal amount
  for:
  - evidence-1
  - justification
  - what
- id: claim-recover
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 296
  has: 'require(ecrecover(digest, v, r, s) == cSigner, "StopDAO: Invalid signer");'
  says: claim recovers the signer with ecrecover and requires it to equal cSigner
  for:
  - evidence-1
  - justification
  - what
- id: claim-mint
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  lines:
  - 297
  - 298
  has: minted[msg.sender] = 1; _mint(msg.sender, amount);
  says: a passing claim records the caller as claimed and mints the amount to the caller
  for:
  - what
- id: claim-once
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 294
  has: 'require(minted[msg.sender] == 0, "StopDAO: Claimed");'
  says: each address can claim once
  for:
  - notes
- id: claim-cap
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  lines:
  - 292
  - 293
  has: 'require(total <= MAX_SUPPLY, "StopDAO: Exceed max supply");'
  says: claim stops once the total supply would exceed MAX_SUPPLY
  for:
  - evidence-2
  - what
- id: signer-set
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 286
  has: cSigner = 0x686308940C9DEe0D06aecE3f8A25552559f27d45;
  says: the constructor sets cSigner to 0x6863…7d45
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-immutable
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 289
  has: address public immutable cSigner;
  says: cSigner is immutable, so no function can change it
  for:
  - action
  - evidence-3
  - justification
- id: ctor-mints
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  lines:
  - 283
  - 285
  has: _mint(ADDR_DAO, AMOUNT_DAO); _mint(ADDR_STAKING, AMOUNT_STAKING); _mint(ADDR_LP, AMOUNT_LP);
  says: the constructor mints the DAO, staking and LP allocations
  for:
  - evidence-2
  - what
- id: alloc-dao
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 266
  has: uint256 public constant AMOUNT_DAO = MAX_SUPPLY / 100 * 20;
  says: the DAO allocation is 20% of MAX_SUPPLY
  for:
  - notes
- id: alloc-staking
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 270
  has: uint256 public constant AMOUNT_STAKING = MAX_SUPPLY / 100 * 20;
  says: the staking allocation is 20% of MAX_SUPPLY
  for:
  - notes
- id: alloc-lp
  source: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  file: contracts/sos.sol
  line: 274
  has: uint256 public constant AMOUNT_LP = MAX_SUPPLY / 100 * 10;
  says: the liquidity provider allocation is 10% of MAX_SUPPLY
  for:
  - notes
- id: max-supply
  call: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: MAX_SUPPLY()(uint256)
  is: '1000000000000000000000000000000'
  says: MAX_SUPPLY() returns 1e30 at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: _totalSupply()(uint256)
  is: '500035000000000000000000000000'
  says: total supply at the block is 5.00035e29, above the 5e29 minted at deployment
  for:
  - evidence-2
  - what
- id: signer-call
  call: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: cSigner()(address)
  is: '0x686308940c9dee0d06aece3f8a25552559f27d45'
  says: cSigner() returns 0x6863…7d45 at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x686308940c9dee0d06aece3f8a25552559f27d45'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x686308940c9dee0d06aece3f8a25552559f27d45'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
  - what
- id: claim-revert
  call: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: claim(uint256,uint8,bytes32,bytes32)
  args:
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'StopDAO: Invalid signer'
  says: 'a claim with a wrong signature reverts with StopDAO: Invalid signer'
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - notes
- id: no-mint
  selector: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: mint(address,uint256)
  absent: true
  says: the code has no separate mint selector
  for:
  - notes
- id: no-proxy
  storage: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-owner
  call: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner function
  for:
  - notes
- id: amended-eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and needs its own code to vouch
  for:
  - action
  - justification
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: self-balance
  call: '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e'
  is: 0
  says: the contract holds none of its own tokens at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d31a0cf0, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StopDAO 0xd31a0cf0: claim() mints to the caller only when ecrecover over sha256(msg.sender, decimal
    amount) equals the immutable signer cSigner; the digest binds msg.sender and the mint goes to the caller, so
    the signer cannot send the claim for a user. The path is live at the block (total supply 500,035,000,000,000,000,000,000,000,000,
    above the constructor mint and below MAX_SUPPLY 1e30) and the signer has no code (nonce 0). Migration notice
    (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): if the signer account takes real code, voucher
    holders'' claims fail while the signer loses nothing. Fix: keep the signer''s account free of real code, or
    deploy a replacement with a new signer first. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: claim compares ecrecover over sha256(msg.sender, amount) to the immutable cSigner, no setter, path live; users lose, third-party"
  claims: "f1deeb7d618cd25dafb13867e141b70ed271d3a60470684f39ac78c7236b409f"
related: []
---

## What happens

StopDAO's live claim mints tokens to the caller when ecrecover of sha256(caller, amount) matches its fixed signer. If that signer's account takes real code, users' voucher claims fail; EIP-7702 delegations work. The voucher binds the caller, so the signer cannot send it or vouch; warming is no help.

## Evidence

- [claim](https://etherscan.io/address/0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e#code) hashes the caller and amount, recovers the signer with ecrecover, and requires it to equal cSigner.
- cSigner() returns [0x6863…7d45](https://etherscan.io/address/0x686308940C9DEe0D06aecE3f8A25552559f27d45); that account has no code at the block, so the claim is live today.
- [claim](https://etherscan.io/address/0xd31a0cf069779d5abb8eec48d7bf83f94c2de94e#code) reverts with "StopDAO: Invalid signer" on a wrong signature; cSigner is immutable and set in the constructor.

## Reviewer notes

### Mechanism

Verified source contracts/sos.sol is the StopDAO (STOP) token; not a proxy, no owner or upgrade. claim (lines 291-299) takes (amount, v, r, s): it requires _totalSupply + amount <= MAX_SUPPLY (1e30, line 263) and minted[msg.sender] == 0, builds digest = sha256(abi.encodePacked(msg.sender, amount.toString())) (line 295), requires ecrecover(digest, v, r, s) == cSigner (line 296), sets minted[msg.sender] = 1 and calls _mint(msg.sender, amount) (lines 297-298). cSigner is immutable (line 289), set only in the constructor to 0x686308940C9DEe0D06aecE3f8A25552559f27d45 (line 286); no function changes it. Under EIP-8151 ecrecover returns nothing for an account with real code, so once cSigner's account takes real code claim reverts; an EIP-7702 delegation still recovers. The claimant sends the voucher; the digest binds msg.sender, so the signer cannot send it for the claimant, and the vouch needs the signer's own code, which the claimant cannot make it do: unfixed third-party, since the signer does not lose and warming only affects gas. At the block cSigner() is 0x6863…7d45 (no code, nonce 0); total supply 500,035,000,000,000,000,000,000,000,000 is above the 500,000,000,000,000,000,000,000,000,000 minted in the constructor, so claims minted 35,000,000 STOP and the cap is not reached: live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claim calls ecrecover directly (line 296), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: claim forwards all gas to ecrecover, so the higher recovery price does not break it.
- Ruled out: a direct path: _mint appears only in the constructor and in claim (lines 283-285, 298); the code has no mint selector (0x40c10f19).
- Ruled out: a setter or upgrade: cSigner is immutable (line 289), set in the constructor (line 286); no owner, no upgrade selector, empty EIP-1967 slot.
- Ruled out: PQ-15: the voucher is checked in the same call that uses it; no party acts on it beforehand.
- Ruled out: key-state: cSigner has no code and nonce 0 at the block, so the path works today.
- Ruled out: path-closed: supply is 5.00035e29 against a 1e30 cap, so claims remain open.
- Ruled out: unused-implementation: not a proxy, and in use: the supply is above the constructor mints.
- Ruled out: value-whose: value 0 at the block (0 ETH, no priced tokens, none of its own tokens held); whose is left empty.
- Ruled out: breaks-by-itself: no replay is listed; the signer has no code at the block and claim forwards all gas.
- Ruled out: copies: the dossier lists no other address running this code, so the card is about this address alone.
- Ruled out: guards: only the supply cap (line 293) and minted[msg.sender] == 0 (line 294), neither reached at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
