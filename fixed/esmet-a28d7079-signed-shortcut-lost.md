---
id: esmet-a28d7079-signed-shortcut-lost
format: 2
title: MET escrow holders lose the signed way to set their delegate
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to set its delegate, and only by taking real code; the direct
  call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  name: ESMET
  code: verified
  code_url: https://etherscan.io/address/0x01fc4c09a67ce412faa316d03505d67aa27e2698#code
  proxy_of: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd23b6f36c959e272270ba8179f8bea18474bff2b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to set their delegate by calling delegate directly before their account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  says: the proxy's EIP-1967 implementation slot names the ESMET escrow code
  for:
  - what
- id: governor
  call: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  fn: governor()(address)
  is: '0xd1de3f9cd4ae2f23da941a67ca4c739f8dd9af33'
  says: 'the proxy is initialized: a governor is set'
  for:
  - evidence-3
- id: supply
  call: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  fn: totalSupply()(uint256)
  is: '13521615474296718139838245'
  says: '13,521,615.47 of locked and boosted MET is recorded: the escrow is in use'
  for:
  - evidence-3
  - what
- id: supply-def
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/ESMET.sol
  line: 149
  has: return totalBoosted + totalLocked;
  says: totalSupply is the sum of the locked and the boosted amounts
  for:
  - evidence-3
  - what
- id: power
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/ESMET.sol
  line: 73
  has: return locked[account_] + boosted[account_];
  says: a holder's voting power is its locked plus boosted MET
  for:
  - evidence-3
  - what
- id: held
  call: '0x2ebd53d035150f328bd754d6dc66b99b0edb89aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa28d70795a61dc925d4c220762a4344803876bb8'
  is: '2720938573638230431808946'
  says: the proxy holds 2,720,938.57 MET at the block
  for:
  - evidence-3
- id: locked
  call: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  fn: totalLocked()(uint256)
  is: '2720938573638230431808946'
  says: the MET the proxy holds is exactly its locked total
  for:
  - evidence-3
- id: sig
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/GovernanceToken.sol
  line: 133
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/GovernanceToken.sol
  line: 134
  has: 'require(signatory != address(0), "ESMET::delegateBySig: invalid signature");'
  says: a signature that recovers no address is refused
  for:
  - evidence-1
  - justification
  - what
- id: delegator
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/GovernanceToken.sol
  lines:
  - 133
  - 137
  has: return _delegate(signatory, delegatee);
  says: the recovered address is the delegator whose delegate is set
  for:
  - what
- id: direct
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/GovernanceToken.sol
  lines:
  - 111
  - 112
  has: _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/ESMET.sol
  lines:
  - 247
  - 249
  has: _delegates[delegator_] = delegatee_;
  says: setting a delegate writes only the delegate; no MET moves
  for:
  - evidence-2
  - what
- id: votes
  source: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  file: contracts/ESMET.sol
  line: 252
  has: _moveVotingPower(currentDelegate, delegatee_, balanceOf(delegator_));
  says: the delegator's voting power moves to the new delegate
  for:
  - what
- id: no-1271
  selector: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 check
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - evidence-1
- id: fn-sig
  selector: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the signed delegate function
  for:
  - what
- id: fn-direct
  selector: '0x01fc4c09a67ce412faa316d03505d67aa27e2698'
  fn: delegate(address)
  says: the runtime code has the direct delegate function
  for:
  - what
- id: live
  call: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  data: '0xc3cda520000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cf1a3f90e9b35f0615d1a8330fbae0941514ba2d40c59d744e9618c68ff2cdde7479a7207c3b65b75ebcbe15ecb8760eaecbcd770adb1cb16e9356286f3392e4b'
  is: 0x
  says: a valid delegateBySig signature for a fresh account is accepted at the block
  for:
  - evidence-1
  - what
- id: direct-call
  call: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  data: '0x5c19a95c000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed28'
  is: 0x
  says: a direct delegate call goes through at the block
  for:
  - action
  - evidence-2
  - what
- id: name
  call: '0xa28d70795a61dc925d4c220762a4344803876bb8'
  fn: name()(string)
  is: MET Escrow
  says: the name the EIP-712 domain of delegateBySig is built from
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a28d7079, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this proxy runs the ESMET escrow, whose GovernanceToken delegateBySig (lines
    124-138) recovers the signer with ECDSA (133) and calls _delegate(signatory, delegatee) on the recovered address,
    so the signer is itself the delegator; delegate (111) is the same act without a signature, so a holder whose
    account takes real code loses only the signed path. Neither ERC-1271 selector is in the implementation''s runtime
    code, so there is no fallback. The path is live at the block: a valid signature for a fresh key is accepted,
    and the EIP-712 digest recomputes to that signer. The proxy is in use: the governor is set, 13,521,615.47 locked
    and boosted MET is recorded, and 2,720,938.57 MET is held, exactly totalLocked; the header''s 0 dollars only
    means MET is unpriced. The code is verified, so the card is confirmed on source evidence. The refuter agreed
    with no objection and re-ran the digest, the selectors, the twin and the balances itself; it noted that what-1
    says locked MET where the votes are locked plus boosted, which the evidence already states precisely. No replay
    is cited: the study''s record holds none for this row.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: delegateBySig recovers the signer with ecrecover and delegates on the recovered address, delegate does the same for msg.sender, neither ERC-1271 selector is in the runtime code, a fresh key's signature is accepted at the block, and the proxy holds 2,720,938 MET equal to its locked total."
  claims: "50703db6e5e5dc6b712f3c265f3c5992a1dceca28767f5e5564f9afc57212904"
related: []
---

## What happens

The MET escrow gives a holder's locked MET voting power. A holder sets its delegate by ECDSA signature (delegateBySig) or by calling delegate. An account that takes real code loses the signature; the direct call still works, nothing is locked, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x01fc4c09a67ce412faa316d03505d67aa27e2698#code) recovers the signer with ecrecover (line 133) and refuses a signature that recovers nothing (line 134); the code has no ERC-1271 check.
- [delegate](https://etherscan.io/address/0x01fc4c09a67ce412faa316d03505d67aa27e2698#code) at line 111 sets the caller's own delegate with no signature: the same act stays open to an account with real code.
- The [proxy](https://etherscan.io/address/0xa28d70795a61dc925d4c220762a4344803876bb8) is in use: its governor is set, 13,521,615 of locked and boosted MET is recorded, and it holds 2,720,938 MET, its whole locked total.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 implementation slot names 0x01fc4c09a67ce412faa316d03505d67aa27e2698, the ESMET escrow; every state read here is made through the proxy. delegateBySig (GovernanceToken.sol, lines 124-138) builds the EIP-712 digest from the contract's name (name() answers MET Escrow), version 1, the chain id and this address (lines 125-131), recovers the signer with ecrecover (133), refuses an empty recovery (134), checks the nonce (135) and the expiry (136), and calls _delegate(signatory, delegatee) (137). ESMET._delegate (ESMET.sol, lines 247-252) writes _delegates[delegator_] and moves the delegator's voting power, balanceOf = locked + boosted, from the old delegate to the new one; no MET moves. The direct twin, delegate (GovernanceToken.sol, lines 111-112), does the same with msg.sender. Nothing asks the signer's account: neither ERC-1271 selector is in the code. Under EIP-8151 a signer whose account has real code recovers nothing and fails the require at line 134; an EIP-7702 delegation still recovers. There is no stored signer to replace: the recovered address is the delegator itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code, and delegateBySig has no such branch.
- Ruled out: a stored signer key that a function replaces (the rotation shape): the recovered address is the delegator, and _delegate writes only _delegates[delegator_]; no signer set exists, so there is nothing to rotate.
- Ruled out: another signed function on this contract: the implementation's own source, dependencies aside, has one ecrecover, in delegateBySig.
- Ruled out: an unused implementation or an uninitialized proxy: the EIP-1967 slot names the ESMET code, governor() is set, totalSupply() is 13,521,615.47 and totalLocked() equals the MET balance, so this proxy is the live escrow.
- Ruled out: a fixed gas amount or a sender's gas limit: delegateBySig is an ordinary external call that forwards the gas it is given, and the dossier holds no replay for this row, so nothing here fails with nobody migrating.
- Ruled out: a closed signed path: a valid delegateBySig signature for a fresh account is accepted at the block.
- Ruled out: a replay or a real user: the dossier's scan, use and signers blocks are empty for this row, so no transaction is cited as executed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
