---
id: ondostrategy-4c3deed7-signed-shortcut-lost
format: 2
title: Strategy receipt holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  name: OndoStrategy
  code: verified
  code_url: https://etherscan.io/address/0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc692d583567cda0fde14cd3d6136c2623202ed68'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell receipt holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: pragma
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 2
  has: pragma solidity 0.8.10;
  says: compiled with Solidity 0.8.10
  for:
  - notes
- id: recover
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 504
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 499
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's only check before the recovery is the signer's own deadline; no pause or phase
  for:
  - what
- id: match
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 528
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 530
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  lines:
  - 442
  - 443
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-owner
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 828
  has: function transfer(address to, uint256 amount) public override onlyOwner returns (bool) {
  says: transfer is restricted to the owner
  for:
  - notes
- id: transferfrom-owner
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 846
  has: ) public override onlyOwner returns (bool) {
  says: transferFrom, the only use of an allowance, is restricted to the owner
  for:
  - notes
- id: deposit-owner
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 1060
  has: function deposit(IERC20 token, uint256 amount) external nonReentrant onlyOwner {
  says: only the owner deposits
  for:
  - what
- id: code
  code: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  is: contract
  says: the address holds this contract's own runtime code, not a proxy
  for:
  - what
- id: no1271
  bytecode: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
- id: owner
  call: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  fn: owner()(address)
  is: '0xc692d583567cda0fde14cd3d6136c2623202ed68'
  says: the owner, which alone can call deposit, transfer and transferFrom
  for:
  - what
- id: supply
  call: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  fn: totalSupply()(uint256)
  is: 0
  says: no receipt tokens exist at the block
  for:
  - what
- id: mint-caller
  source: '0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f'
  file: OndoStrategy.sol
  line: 880
  has: _mint(msg.sender, amount);
  says: a deposit mints receipt tokens to the caller, the owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4c3deed7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): OndoStrategy''s receipt-token permit checks
    ECDSA only against the holder; approve does the same directly. Live (only the signer''s deadline and nonce),
    though no receipt tokens exist yet and only the owner mints them. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the named holder, no ERC-1271 (lines 504, 528; no 1626ba7e); approve (442) sets the same allowance; _mint only via onlyOwner deposit (880, 1060)"
  claims: "d324d3120367f8f228c597c96cf89fe5ec1e31046f72a78cda35ef581a7b1a5b"
related: []
---

## What happens

Its receipt token sets an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit has no pause, but no receipt tokens exist; only the owner mints them, by deposit.

## Evidence

- [permit](https://etherscan.io/address/0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0x4c3deed7e5a3e97ab4950bed28bb1ecb0528d66f#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (OndoStrategy.sol, lines 490-534, a solmate-style ERC20) checks the deadline, builds the EIP-712 Permit digest with the holder's nonce, recovers it with ecrecover (line 504) and requires the result to be non-zero and equal to the named holder (line 528), then sets the allowance (line 530). There is no ERC-1271 branch and no pause, phase or flag on the path; the only guards are the deadline argument, the per-holder nonce (nonces(address)) and the chain id fixed at deployment. approve (line 442) sets the same allowance for msg.sender. FractBaseTokenizedStrategy overrides transfer and transferFrom as onlyOwner (lines 828, 846), so an allowance can be spent only by the owner. Receipt tokens are minted only by deposit (onlyOwner, line 1060) to the caller (line 880). At the block totalSupply is 0, so no holder has an allowance worth signing; permit itself has no guard that state could close, so the path is live and the owner can mint again at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature, and the runtime code has no 1626ba7e.
- Ruled out: a proxy or implementation: the contract sets its state in its constructor and has no delegatecall fallback; its own address is the one in use.
- Ruled out: a stored signer (PQ-17): the recovered address is compared with the holder named in the call, and approve does the same act directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
