---
id: sale-755468ec-rotate-signer-before-migrating
format: 2
title: Sale stops taking deposits if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  name: Sale
  code: verified
  code_url: https://etherscan.io/address/0x755468ecca8288699a1419f2acb7286bfd0d7175#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa72a5cf6547ea4a45e0cad73fd6f0b5cc4799ca2'
value:
  usd: 14
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the owner account, which holds that key, to real code.
evidence_level: source
checks:
- id: entry
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  line: 126
  has: bytes memory payload = _validateDataAndGetPayload(_amount, _data);
  says: depositAndStake takes the price from signed data
  for:
  - evidence-1
  - what
- id: verify
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  line: 209
  has: if (!_verifySignature(signer, keccak256(message), sig)) revert InvalidSignature();
  says: a deposit reverts unless the stored signer signed the data
  for:
  - evidence-1
  - what
- id: recover
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  lines:
  - 233
  - 234
  has: address recoveredSigner = _messageHash.recover(_signature);
  says: the signature is recovered with ECDSA and compared with the signer, with no other way to check it
  for:
  - evidence-1
  - justification
  - what
- id: nodirect
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  line: 166
  has: revert("Not implemented");
  says: the unsigned deposit function always reverts
  for:
  - what
- id: rotate
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  line: 253
  has: function setSigner(address _newSigner) external onlyOwner returns (bool success_) {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  slot: '0x4'
  is: '0x000000000000000000000000a72a5cf6547ea4a45e0cad73fd6f0b5cc4799ca2'
  says: the stored signer is 0xa72a5cf6547ea4a45e0cad73fd6f0b5cc4799ca2
  for:
  - action
  - what
- id: owner
  call: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  fn: owner()(address)
  is: '0xa72a5cf6547ea4a45e0cad73fd6f0b5cc4799ca2'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xa72a5cf6547ea4a45e0cad73fd6f0b5cc4799ca2'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - evidence-2
- id: withdraw
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  lines:
  - 241
  - 244
  has: buyToken.safeTransfer(treasury, balance);
  says: the owner sends the collected USDC to the treasury
  for:
  - evidence-3
  - whose
- id: sweep
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  lines:
  - 299
  - 300
  has: IERC20(_token).safeTransfer(treasury, _amount);
  says: the owner can send any token the contract holds to the treasury
  for:
  - evidence-3
  - whose
- id: stake
  source: '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  file: src/Sale.sol
  line: 144
  has: stakingAdapter.deposit(amountOut, msg.sender);
  says: what a buyer buys is deposited for the buyer elsewhere, not kept here
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  is: '14330000'
  says: the contract holds 14.33 USDC
  for:
  - evidence-3
- id: paitvl
  call: '0x056a1a547138b99050a2b3f6936d30b91b2d39fb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x755468ecca8288699a1419f2acb7286bfd0d7175'
  is: '99999964175000000000000000'
  says: the contract holds about 99,999,964 PAITVL (18 decimals), the sale token
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-755468ec, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A token Sale that takes a deposit only with data signed by one stored key (slot 4) through OZ
    ECDSA.recover; the unsigned deposit always reverts and there is no ERC-1271 path. At the block that key is the
    owner''s own account, which has no code; the owner replaces it with setSigner and can sweep the USDC proceeds
    and the unpriced sale token to the treasury, so whose is operator. The sale has no end time or pause, so the
    path is live though unused in 90 days; ownership is mid-handover to a Safe-style pending owner. Re-rated LOW
    to INFORMATIONAL (PQ-17): nothing breaks unless the signer''s account takes real code. Author and refuter agree;
    no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositAndStake reverts unless ECDSA.recover equals the stored signer (Sale.sol:209,233-234), deposit() always reverts, owner-only setSigner (253); slot 4 and owner() read as stated"
  claims: "2ed9bd6149c31a860abdd1d78c58b8cfa22e96515f50616ccf9f1e87f95aeea5"
related: []
---

## What happens

This token sale accepts a deposit only with data signed by one stored key, which at the block is the owner's own account. If that account takes real code, every deposit reverts; an EIP-7702 delegation keeps working.

## Evidence

- [depositAndStake](https://etherscan.io/address/0x755468ecca8288699a1419f2acb7286bfd0d7175#code) recovers the signed data with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x755468ecca8288699a1419f2acb7286bfd0d7175#code) lets the owner replace the signer; the owner is an account without code.
- [The contract](https://etherscan.io/address/0x755468ecca8288699a1419f2acb7286bfd0d7175) holds 14.33 USDC and about 100 million PAITVL; the owner can send both to its treasury.

## Reviewer notes

### Mechanism

depositAndStake (Sale.sol line 126) passes the caller's data to _validateDataAndGetPayload, which splits off a 65-byte signature, and line 209 reverts InvalidSignature unless _verifySignature returns true; line 233 recovers with OpenZeppelin ECDSA.recover and compares with the private signer (storage slot 4). The signed message carries buyer (must be msg.sender), a nonce and the price. On success the contract keeps the USDC and deposits the sale token to the staking adapter for the buyer (lines 143-144). setSigner (line 253, onlyOwner) replaces the signer. At the block the signer and the owner are the same address 0xa72a5cf6547ea4a45e0cad73fd6f0b5cc4799ca2, which has no code (nonce 6). withdraw (line 241) and emergencyWithdraw (lines 299-300) let the owner send the USDC and any token to the treasury.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only compares the ECDSA-recovered address (line 233-234).
- Ruled out: a deposit without a signature: deposit() always reverts 'Not implemented' (line 166).
- Ruled out: a pending ownership transfer: pendingOwner is 0x996c5ade82bd2c3e0e0c47bfa38bcc68463abe0a, a Safe-style proxy that is also the treasury; if it accepts, the owner becomes a contract, which can still call setSigner.
- Ruled out: a rated issue: no fixed gas amount (OpenZeppelin ECDSA uses the precompile with all gas) and the dossier lists no replays; nobody called the contract in the 90 days before the block, and its recoveries (5 in February 2026, e.g. tx 0xcfde19024f59eeea1aeba0a1d75e83b7cf654d1e233ffb85f5185b2e69135c42 via the ERC-4337 EntryPoint) all returned the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
