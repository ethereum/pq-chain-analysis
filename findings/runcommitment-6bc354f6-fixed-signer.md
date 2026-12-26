---
id: runcommitment-6bc354f6-fixed-signer
format: 2
title: RunCommitment claims fail if its fixed attestor's account takes real code
status: candidate
severity: CRITICAL
justification: Breaks only if the fixed attestor's account takes real code; athletes send the claim and cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  name: RunCommitment
  code: verified
  code_url: https://etherscan.io/address/0x6bc354f6a5d7f957da1709d74ef49b501640ff1b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Deploy a new contract with a new attestor before the attestor key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  line: 198
  has: if (recover(digest, signature) != attestor) revert InvalidSignature();
  says: claim requires the recovered signer to equal the attestor
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  lines:
  - 231
  - 242
  has: return ecrecover(digest, v, r, s);
  says: recover calls ecrecover only, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: immut
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  line: 52
  has: address public immutable attestor;
  says: the attestor is immutable, part of the deployed code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  lines:
  - 100
  - 102
  has: attestor = _attestor;
  says: the attestor is set once, in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  line: 177
  has: if (msg.sender != c.athlete) revert NotAthlete();
  says: only the athlete can send the claim
  for:
  - justification
  - what
- id: pay
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  line: 205
  has: '(bool ok,) = c.athlete.call{value: c.amount}("");'
  says: a successful claim pays the stake to the athlete
  for:
  - evidence-1
  - what
- id: forfeit
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  lines:
  - 213
  - 225
  has: '(bool ok,) = c.forfeitTo.call{value: c.amount}("");'
  says: forfeit sends an unclaimed stake to its forfeit address
  for:
  - evidence-2
  - what
- id: deadline
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  line: 217
  has: if (block.timestamp <= c.deadline) revert DeadlineNotPassed();
  says: forfeit is allowed only after the deadline
  for:
  - evidence-2
  - what
- id: commit
  source: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  file: src/RunCommitment.sol
  lines:
  - 118
  - 147
  has: commitments[id] = Commitment({
  says: commit is an external payable entry that records a new commitment
  for:
  - what
- id: attestor
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: attestor()(address)
  is: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  says: the attestor key the contract trusts
  for:
  - evidence-3
- id: attcode
  code: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  is: empty
  says: the attestor's account has no code at the block
  for:
  - evidence-3
- id: attnonce
  nonce: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  is: 0
  says: the attestor has never sent a transaction
  for:
  - evidence-3
- id: next
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: nextCommitmentId()(uint256)
  is: 5
  says: five commitments exist, ids 0 to 4
  for:
  - evidence-2
  - what
- id: c0
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,uint32,address,bool)
  args:
  - 0
  is:
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  - 1524370000000000
  - 1786924800
  - 1788220799
  - 1788307199
  - 1000
  - 600
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - true
  says: commitment 0 is settled
  for:
  - evidence-2
  - what
- id: c1
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,uint32,address,bool)
  args:
  - 1
  is:
  - '0x53958981f04597ef5402e95d8c5919749824a18d'
  - 817240000000000
  - 1787184000
  - 1787875199
  - 1787961599
  - 5000
  - 360
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - false
  says: commitment 1 is unsettled and holds 0.00081724 ETH
  for:
  - evidence-2
  - what
- id: c2
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,uint32,address,bool)
  args:
  - 2
  is:
  - '0x53958981f04597ef5402e95d8c5919749824a18d'
  - 415960000000000
  - 1787270400
  - 1787961599
  - 1788047999
  - 10000
  - 300
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - false
  says: commitment 2 is unsettled and holds 0.00041596 ETH
  for:
  - evidence-2
  - what
- id: c3
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,uint32,address,bool)
  args:
  - 3
  is:
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  - 417830000000000
  - 1787270400
  - 1787961599
  - 1788047999
  - 10000
  - 300
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - false
  says: commitment 3 is unsettled and holds 0.00041783 ETH
  for:
  - evidence-2
  - what
- id: c4
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: commitments(uint256)(address,uint96,uint64,uint64,uint64,uint32,uint32,address,bool)
  args:
  - 4
  is:
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  - 833130000000000
  - 1788393600
  - 1789689599
  - 1789775999
  - 5000
  - 360
  - '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  - false
  says: commitment 4 is unsettled and holds 0.00083313 ETH
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  is: 2484160000000000
  says: the contract holds exactly the four unsettled stakes
  for:
  - evidence-2
- id: late1
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: forfeit(uint256)()
  args:
  - 1
  is: ''
  says: forfeit(1) runs at the block, so commitment 1's deadline has passed
  for:
  - evidence-2
  - what
- id: late4
  call: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: forfeit(uint256)()
  args:
  - 4
  is: ''
  says: forfeit(4) runs at the block, so the latest deadline has passed
  for:
  - evidence-2
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code makes recovery empty unless the account's own code vouched; 2,800 gas plus 200 warm or 3,100 cold
  for:
  - justification
  - what
- id: no1271
  selector: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: noproxy
  storage: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - action
- id: noupgrade
  selector: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: no-owner
  selector: '0x6bc354f6a5d7f957da1709d74ef49b501640ff1b'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
- id: treasury-code
  code: '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  is: empty
  says: the forfeit address has no code at the block
  for:
  - notes
- id: treasury-nonce
  nonce: '0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a'
  is: 1
  says: the forfeit address has sent one transaction
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6bc354f6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: RunCommitment (verified, not a proxy): claim (RunCommitment.sol 173-207) requires msg.sender
    == c.athlete (line 177), deadline not passed (line 178), matching window, pace and threshold and an unused transcript
    hash, rebuilds the EIP-712 digest and requires recover(digest, signature) == attestor (line 198); recover (231-242)
    calls ecrecover with all gas (line 241), no ERC-1271. attestor is immutable (line 52), set in the constructor
    (line 102); no owner, setter or upgrade. Only the athlete sends claim, so the attestor''s account cannot vouch
    there: PQ-17 INFORMATIONAL migration notice, impact liveness, unfixed no-vouch under the lead''s ruling of 12-20
    on #3673. After deadline forfeit (213-225) sends an unclaimed stake to its forfeitTo address; at the block id
    0 is settled and ids 1-4 are unsettled and past deadline, holding 0.00248416 ETH; commit (118-147) opens new
    commitments. The attestor 0xb7784f012d24531441c1c0e6eb629759181e83da has no code and nonce 0. Candidate: open
    question on whose the four expired stakes are (forfeit address 0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a, no
    code, nonce 1, called the treasury in the source). Refuter r-6bc354f6 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 card holds: claim requires the athlete sender and ecrecover equal to the immutable attestor; four expired stakes forfeit to the treasury; open whose question keeps it candidate."
  claims: "e3f2e033cad0f9aa9fe34e23e71d17d93f70357f1cd30c821fadd0f67698058b"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Athletes submit the claim and lose their stakes; the attestor does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "96355e667789dbda8b44f4550aae27d9f04c9f95da15068674a865a86985325c"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "89dcde938fe23bb3dab2f853c425ca61e2c9dc4f26668adbb8f85d0d66198b03"
related: []
---

## What happens

Athletes stake ETH and reclaim it only on the attestor's signature. If that account takes real code, claims fail and stakes are forfeited: athletes lose their stakes, the attestor does not. The athlete sends the claim and cannot make it vouch. Four stakes are past deadline; commits stay open.

## Evidence

- [claim](https://etherscan.io/address/0x6bc354f6a5d7f957da1709d74ef49b501640ff1b#code) pays a stake back only when the recovered signer equals the immutable attestor.
- [forfeit](https://etherscan.io/address/0x6bc354f6a5d7f957da1709d74ef49b501640ff1b#code) sends an unclaimed stake to its forfeit address after the deadline; four unsettled stakes are past it.
- [The attestor](https://etherscan.io/address/0xb7784f012d24531441c1c0e6eb629759181e83da) has no code and has never sent a transaction at the block.

## Reviewer notes

### Mechanism

claim (lines 173-207) requires the caller to be the athlete (line 177), the deadline not passed (line 178), the matching window, pace, threshold and an unused transcript hash, rebuilds the EIP-712 digest and requires recover(digest, signature) to equal the immutable attestor (line 198). recover (lines 231-242) rejects bad lengths and high s and calls ecrecover with all gas (line 241); there is no ERC-1271 branch. On a match the stake goes to the athlete (line 205). The attestor is immutable (line 52), set in the constructor (line 102); there is no owner, setter or upgrade. After the deadline forfeit (lines 213-225) sends an unclaimed stake to its forfeitTo address. If the attestor's account takes real code, ecrecover returns nothing for it, claims revert, and stakes end at their forfeit address. Only the athlete can send claim (line 177), so the attestor's own code cannot vouch there. At the block id 0 is settled and ids 1-4 are unsettled and past deadline (forfeit(1), forfeit(4) run), holding 0.00248416 ETH; commit (lines 118-147) opens new commitments.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: recover calls ecrecover only (lines 231-242); no isValidSignature selector.
- Ruled out: a way to replace the attestor: immutable (line 52), set in the constructor (line 102); not a proxy, no upgrade function.
- Ruled out: a fixed gas amount: ecrecover is Solidity's builtin, forwarding all gas (line 241); nothing breaks with nobody migrating.
- Ruled out: a signature another party relied on: the attestation is checked in the same claim call that pays.
- Ruled out: the athlete's own signature: the recovered address is compared with the attestor (line 198), not the athlete or caller.
- Ruled out: the attestor as beneficiary: every commitment's forfeit address, 0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a, is not the attestor.
- Ruled out: a direct path for the attestor: claim requires the caller to be the athlete (line 177).
- Ruled out: the claim path closed for good: the four stakes are past deadline (forfeit(1) and forfeit(4) run), but commit (lines 118-147) opens new ones.
- Ruled out: an athlete with real code: claim pays the athlete with a call that forwards all gas (line 205).
- Ruled out: coverage by the amended text: only the athlete sends claim (line 177) and cannot make the attestor vouch; athletes lose their stakes and the attestor does not lose; third-party stands (#3442, #3437; #4368).
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- Whose are the four expired stakes it holds: claim reverts past deadline and forfeit() sends them to 0xd7c8f474c5717f2bd7acf2c3092939cd24422f1a, an account with no code the source calls the treasury; who controls it?

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: rewritten from re-run checks.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).
