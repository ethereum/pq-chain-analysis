---
id: anonyaerc20-26b9b7cf-signed-shortcut-lost
format: 2
title: Anonya (NYA) permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  name: AnonyaERC20
  code: verified
  code_url: https://etherscan.io/address/0x26b9b7cf99b0773f0926fba89ef51d6634d01d32#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell NYA holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  file: src/AnonyaERC20.sol
  lines:
  - 542
  - 551
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature, which recover turns into a revert
  for:
  - justification
  - what
- id: approve
  source: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  file: src/AnonyaERC20.sol
  lines:
  - 424
  - 431
  has: _setAllowance(_msgSender(), spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-deployer
  source: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  file: src/AnonyaERC20.sol
  line: 291
  has: _mint(_msgSender(), initialSupply);
  says: the constructor mints the initial supply to the deployer
  for:
  - what
  - whose
- id: mint-log
  logs: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000090172ae669d4f65080942cb33aa630a8e8f94465'
  from: 23431306
  to: 23431306
  count: 1
  says: the initial mint went to 0x9017...4465 at block 23,431,306
  for:
  - what
  - whose
- id: name
  call: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  fn: name()(string)
  is: Anonya
  says: the token's name is Anonya
  for:
  - what
- id: symbol
  call: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  fn: symbol()(string)
  is: NYA
  says: the token's symbol is NYA
  for:
  - what
- id: supply
  call: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: 1,000,000 NYA exist
  for:
  - what
  - whose
- id: holder-balance
  call: '0x26b9b7cf99b0773f0926fba89ef51d6634d01d32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x90172ae669d4f65080942cb33aa630a8e8f94465'
  is: '1000000000000000000000000'
  says: 0x9017...4465 holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-26b9b7cf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AnonyaERC20 (Anonya, NYA) at 0x26b9b7cf. permit recovers the owner with OpenZeppelin ECDSA.recover,
    which reverts when ecrecover returns zero, and requires the result to equal owner before it sets an allowance.
    approve and temporaryApprove set an allowance by a direct call with no signature. Nobody can change this: there
    is no owner and no upgrade path, and the only guard on permit is the deadline. The path is live. totalSupply
    is 1,000,000 NYA (cap 2,000,000). All of it is held by 0x90172ae6, which received the constructor mint at block
    23,431,306. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost: a holder whose account takes real code loses permit
    but keeps approve. An EIP-7702 delegation keeps working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms deadline-gated ECDSA permit and surviving direct approve; pinned checks confirm mint and whole-supply holder, and no duplicate is listed."
  claims: "faa7634826d9b4527add2b85ab527e90a17b0569c383a18f6b02ea3097beb422"
related: []
---

## What happens

Anonya (NYA) is an ERC-20 whose holders can approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The account that received the initial mint holds all 1,000,000 NYA.

## Evidence

- [permit](https://etherscan.io/address/0x26b9b7cf99b0773f0926fba89ef51d6634d01d32#code) sets an allowance only when ECDSA recovers the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

permit (AnonyaERC20, lines 514-552) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal owner before it sets the allowance. ECDSA.recover calls ecrecover with all gas and reverts with ECDSAInvalidSignature when the result is zero (ECDSA.sol, lines 148-150 and 160-173). Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 424-431) sets the same allowance for msg.sender without a signature, and temporaryApprove (lines 502-509) sets a one-transaction allowance the same way. Nothing gates permit except the deadline: there is no pause, owner or upgrade path. At the block totalSupply is 1,000,000 NYA, and 0x90172ae669d4f65080942cb33aa630a8e8f94465, which received the constructor mint at block 23,431,306, holds all of it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 514-552).
- Ruled out: a rated issue: the recovery forwards all gas and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: flash loans: flashLoan (lines 585-650) takes repayment through the receiver's allowance from approve or temporaryApprove, not through a signature.
- Ruled out: an upgrade or admin path: the scaffold read no proxy slots and no owner, and the source has no owner or setter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
