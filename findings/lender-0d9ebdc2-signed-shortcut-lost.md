---
id: lender-0d9ebdc2-signed-shortcut-lost
format: 2
title: Aloe USDC+ holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d9ebdc2b815c21b33a237a8c8f5a594a221a502'
  name: Lender
  project: aloe
  code: bytecode
  code_url: https://etherscan.io/address/0x0d9ebdc2b815c21b33a237a8c8f5a594a221a502#code
  copies: 27
  family: 03667b03940c8ab56dbe8b1922b9fe43
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0d9ebdc2b815c21b33a237a8c8f5a594a221a502'
  has: 7329ad9ff7c67041af3f99e34f0fa9aeb3122b83095af4
  says: the address delegate-calls the constant implementation 0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309
  for:
  - upgradeable
  - what
- id: name
  source: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  file: src/Lender.sol
  line: 18
  has: contract Lender is Ledger {
  says: the implementation is the Lender contract
  for:
  - name
- id: team
  source: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  file: src/Lender.sol
  line: 16
  has: /// @author Aloe Labs, Inc.
  says: the verified source names Aloe Labs as its author
  for:
  - project
- id: permit-fn
  selector: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  file: src/Lender.sol
  line: 372
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, "Aloe: permit invalid");'
  says: permit requires the ECDSA-recovered address to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  file: src/Lender.sol
  line: 374
  has: allowance[recoveredAddress][spender] = value;
  says: a valid permit sets the holder's allowance over its own shares
  for:
  - what
  - whose
- id: approve-body
  source: '0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309'
  file: src/Lender.sol
  lines:
  - 305
  - 306
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: symbol
  call: '0x0d9ebdc2b815c21b33a237a8c8f5a594a221a502'
  fn: symbol()(string)
  is: USDC+
  says: the market's share symbol is USDC+
  for:
  - what
- id: supply
  call: '0x0d9ebdc2b815c21b33a237a8c8f5a594a221a502'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d9ebdc2b815c21b33a237a8c8f5a594a221a502'
  is: '0'
  says: the market holds no USDC at the block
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
- who: r-0d9ebdc2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aloe USDC+ Lender clone: share permit by ECDSA only; approve works directly. INFORMATIONAL PQ-19
    notice, not LOW; team aloe from the source''s @author line. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires it to equal owner (src/Lender.sol:348,372), no ERC-1271 selector; approve (305-306) sets the caller's allowance; supply and USDC balance read 0"
  claims: "ad5b8bf6d4e5162a6ba7920ba3af3a734044f811f3ac009f1111ce25b4438f30"
related: []
---

## What happens

This Aloe USDC+ lending market lets a holder approve a spender of its shares with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block it has no shares and holds no USDC.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://repo.sourcify.dev/1/0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a 75-byte clone with immutable arguments: it delegate-calls the fixed Lender implementation 0x29ad9ff7c67041af3f99e34f0fa9aeb3122b8309 and appends USDC as its asset. permit (src/Lender.sol, lines 334-378) builds the EIP-712 digest, recovers the signer with ecrecover on line 348, requires it to be non-zero and equal to owner on line 372, then sets allowance[owner][spender] on line 374. approve (line 305) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The market is initialized (stats() returns borrowIndex 1e12) but has zero shares and holds no USDC at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 27 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: ecrecover appears in the Lender source only in permit (line 348); the solmate ERC20 permit in the sources is not Lender's base.
- Ruled out: an upgrade path: the clone's implementation address is a constant in its code, and the Lender source has no delegatecall or selfdestruct.
- Ruled out: an unused copy: the clone is initialized (stats() borrowIndex 1e12) and its factory peer is 0xa92b266ddca90346a97a9aa89cec2b223700c300; it has no shares at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
