---
id: batchtransferv3-387c4a0a-signed-shortcut-lost
format: 2
title: Batch transfers stop for token owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The operator sends the call; an owner with real code needs that call to run its wallet first, and
  direct transfer works.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x387c4a0a956e8bc5763126e62419047630801222'
  name: BatchTransferV3
  code: verified
  code_url: https://etherscan.io/address/0x387c4a0a956e8bc5763126e62419047630801222#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell owners to finish operator-relayed transfers, or transfer their tokens directly, before their account
  takes real code.
evidence_level: source
checks:
- id: op
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  lines:
  - 18
  - 21
  has: require(_isOperator[msg.sender], "Only Operator Can Do This.");
  says: onlyOperator rejects any sender not on the operator list
  for:
  - action
  - evidence-1
  - justification
  - what
- id: opfn
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  line: 46
  has: ) external onlyOperator {
  says: multiOwnersTransfer carries the onlyOperator modifier
  for:
  - evidence-1
  - what
- id: sig
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  line: 51
  has: require(verifySig(receiver, signatures[i], owners[i]), "Signature Wrong.");
  says: each signature must verify against the owner named for it
  for:
  - evidence-1
  - what
- id: verify
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  lines:
  - 67
  - 71
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered address is compared with the named owner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  line: 84
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: recovery is a plain ecrecover call with all remaining gas
  for:
  - evidence-1
  - what
- id: pull
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  line: 55
  has: token.transferFrom(owners[i], receiver, amounts[i]);
  says: a passing signature pulls the owner's approved tokens from its wallet to the receiver
  for:
  - action
  - evidence-1
  - justification
  - what
- id: balance
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  line: 53
  has: require(token.balanceOf(owners[i]) >= amounts[i], "Not Enough Balance.");
  says: the tokens are in the owner's wallet before the transfer
  for:
  - what
- id: allowance
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  line: 54
  has: require(token.allowance(owners[i], address(this)) >= amounts[i], "Not Enough Permit.");
  says: the transfer uses the owner's allowance to this contract
  for:
  - what
- id: no1271
  selector: '0x387c4a0a956e8bc5763126e62419047630801222'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature function
  for:
  - evidence-2
  - what
- id: no1271-legacy
  selector: '0x387c4a0a956e8bc5763126e62419047630801222'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature function
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip20
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-20.md
  says: an ERC-20 token's transfer moves the caller's own tokens
  for:
  - action
  - justification
  - what
- id: isop1
  call: '0x387c4a0a956e8bc5763126e62419047630801222'
  fn: isOperator(address)(bool)
  args:
  - '0x77a3f9205a0b47be45379c9c9968867379be1561'
  is: true
  says: 0x77a3f9205a0b47be45379c9c9968867379be1561 is on the operator list at the block
  for:
  - evidence-2
- id: isop2
  call: '0x387c4a0a956e8bc5763126e62419047630801222'
  fn: isOperator(address)(bool)
  args:
  - '0x9e2cfd785771af9780d9df1bcf5fe4cee7e54ae0'
  is: true
  says: 0x9e2cfd785771af9780d9df1bcf5fe4cee7e54ae0 is on the operator list at the block
  for:
  - evidence-2
- id: opcall
  call: '0x387c4a0a956e8bc5763126e62419047630801222'
  data: '0x5e91700b00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only Operator Can Do This.
  says: a caller not on the operator list is rejected by multiOwnersTransfer
  for:
  - justification
  - what
- id: opcall-ok
  call: '0x387c4a0a956e8bc5763126e62419047630801222'
  data: '0x5e91700b00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x77a3f9205a0b47be45379c9c9968867379be1561'
  is: 0x
  says: an operator's call with empty arrays succeeds at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x387c4a0a956e8bc5763126e62419047630801222'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: code
  code: '0x387c4a0a956e8bc5763126e62419047630801222'
  is: contract
  bytes: 2699
  says: the address runs 2,699 bytes of contract code, not a proxy
  for:
  - notes
- id: ctor
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  lines:
  - 23
  - 27
  has: _isOperator[operators[i]] = true;
  says: the constructor sets the operators from its argument list
  for:
  - notes
- id: change
  source: '0x387c4a0a956e8bc5763126e62419047630801222'
  file: BatchTransferV3.sol
  lines:
  - 33
  - 38
  has: function changeOperator(address newOperator) external onlyOperator {
  says: an operator can hand its slot to another address, keeping the list non-empty
  for:
  - notes
- id: op1code
  code: '0x77a3f9205a0b47be45379c9c9968867379be1561'
  is: empty
  says: operator 0x77a3f9205a0b47be45379c9c9968867379be1561 is an account without code at the block
  for:
  - notes
- id: op2code
  code: '0x9e2cfd785771af9780d9df1bcf5fe4cee7e54ae0'
  is: empty
  says: operator 0x9e2cfd785771af9780d9df1bcf5fe4cee7e54ae0 is an account without code at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 1 caller and 8 recoveries on this code, the last at block 19,388,672
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-387c4a0a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: BatchTransferV3: multiOwnersTransfer is onlyOperator and requires ecrecover to recover the owner
    named; a match pulls that owner''s approved tokens from its wallet to the receiver with transferFrom. The owner
    can still transfer its tokens directly, so the signed path is a shortcut beside a direct one: moved to root
    issue signed-shortcut-lost, PQ-19, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the
    lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party (an operator) sends the checking
    call, which the card''s check names; until the owner rules, such rows do not move to fixed/. The refuter agreed
    with no objection. Corrected by the reader after the refuter: one check''s says text was reworded (wording only);
    verify_card re-accepted the card.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BatchTransferV3: multiOwnersTransfer is onlyOperator (two operators on the list at the block), requires ecrecover to recover the owner named and pulls that owner's approved tokens with transferFrom; no ERC-1271 selector; the owner keeps a direct transfer path, so PQ-19 INFORMATIONAL liveness; unfixed no-vouch per the 2026-12-21 ruling (operator sends, owner cannot vouch)."
  claims: "b8bec0ffd1ac6885965e13901d1947cae46ca98eceb95d07cab947dfe08695a9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An operator sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "8b2f88b24d393f41bffef6a5e8ee6e0dc6b4fb8b1c166101294f8d7bd4eda472"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: op and opfn show only an operator sends multiOwnersTransfer and nothing on the path pays it: a set party, no-vouch holds"
  claims: "8b2f88b24d393f41bffef6a5e8ee6e0dc6b4fb8b1c166101294f8d7bd4eda472"
related: []
---

## What happens

An operator sends multiOwnersTransfer; ecrecover must recover the owner named. A match pulls that owner's approved tokens from its wallet to the receiver. An owner whose account has real code is served only if the operator's call runs its wallet first; it can still transfer its tokens directly.

## Evidence

- [multiOwnersTransfer](https://etherscan.io/address/0x387c4a0a956e8bc5763126e62419047630801222#code) is onlyOperator, requires ecrecover to recover the owner named, and pulls that owner's approved tokens from its wallet to the receiver with transferFrom.
- [The contract](https://etherscan.io/address/0x387c4a0a956e8bc5763126e62419047630801222#code) has no ERC-1271 function, and two operators are still on its list at the block.
- [The EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

BatchTransferV3.sol: multiOwnersTransfer (lines 40-57) carries onlyOperator (lines 18-21: require(_isOperator[msg.sender], "Only Operator Can Do This.")). For each owner i it requires verifySig(receiver, signatures[i], owners[i]) (line 51). verifySig (67-71) hashes abi.encodePacked(receiver) (60), wraps it with the signed-message prefix (64), and compares recoverSigner(...) == signer (70). recoverSigner (79-85) calls ecrecover(ethSignedMessageHash, v, r, s) with all remaining gas (84). Passing checks balanceOf and allowance(owners[i], address(this)) (53-54) and calls token.transferFrom(owners[i], receiver, amounts[i]) (55), pulling the owner's approved tokens from its wallet to the receiver; the contract never holds them. There is no ERC-1271 branch. The constructor (23-27) sets operators from its argument; 0x77a3f9205a0b47be45379c9c9968867379be1561 and 0x9e2cfd785771af9780d9df1bcf5fe4cee7e54ae0 are operators at the block (isOperator true), both accounts without code. changeOperator (33-38) lets an operator hand its slot to another address, so the list stays non-empty. Only a listed operator can send multiOwnersTransfer, which moves the tokens to the receiver and pays the operator nothing, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. An EIP-7702 delegation keeps recovering.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the verified source has no isValidSignature branch, and neither isValidSignature selector is in the runtime code (no1271, no1271-legacy).
- Ruled out: Fixed gas: recoverSigner calls ecrecover with all remaining gas (line 84), so nothing fails on activation day (recover).
- Ruled out: Signature re-checked later: the signature is checked in the same call that pulls the tokens, so this is not a rated signature-rechecked finding.
- Ruled out: Direct call on this contract: multiOwnersTransfer is onlyOperator and no other function moves an owner's tokens; the same transfer stays open to the owner by calling the token's transfer directly (eip20).
- Ruled out: Funds locked: the tokens stay in the owner's wallet under its own allowance; the contract holds 0 ETH at the block (eth).
- Ruled out: Path closed or dormant: the two operators are still on the list at the block (isop1, isop2) and changeOperator keeps the list non-empty (change); the contract is not a proxy (code) and has no pause.
- Ruled out: Copies: the dossier lists this address alone, one copy, no dependents.
- Ruled out: Use: the census records 1 caller and 8 recoveries on this code, the last at block 19,388,672 (census).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's sender ruling of 2026-12-23: an operator sends the call and is paid nothing, so it stays no-vouch.
