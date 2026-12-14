---
id: ticket-dd4d1177-signed-shortcut-lost
format: 2
title: Ticket permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  name: Ticket
  code: verified
  code_url: https://etherscan.io/address/0xdd4d117723c257cee402285d3acf218e9a8236e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: code-here
  code: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  is: contract
  bytes: 13944
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: permit-fn
  selector: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 40
  has: function permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - what
- id: approve-fn
  selector: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 131
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  has: 1626ba7e
  absent: true
  says: 'the code holds no ERC-1271 selector: no contract-signature path'
  for:
  - notes
- id: delegate-sig
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@pooltogether/v4-core/contracts/Ticket.sol'
  line: 211
  has: require(signer == _user, "Ticket/delegate-invalid-signature");
  says: delegateWithSignature recovers the user and requires it to equal the user argument
  for:
  - what
- id: delegate-direct
  source: '0xdd4d117723c257cee402285d3acf218e9a8236e1'
  file: '@pooltogether/v4-core/contracts/Ticket.sol'
  line: 217
  has: function delegate(address _to) external virtual override {
  says: delegate sets the caller's own delegate with no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd4d1177, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''a delegation keep working'' misleads on this contract, whose own signed delegation
    delegateWithSignature (selector 0x919974dc, Ticket.sol lines 196-214, compared with _user on line 211) also
    stops for a holder with real code while only the direct delegate() (line 217) keeps working; the card should
    say ''an EIP-7702 delegation'' and name that second signed shortcut, which no separate PQ-19 card on this contract
    could carry.; action: ''Sign permits ... before moving'' does not keep them, sinc (the card was edited after
    this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PoolTogether aUSDC Ticket carries an EIP-2612 permit: permit (draft-ERC20Permit.sol line 49)
    hashes the Permit struct with the owner nonce, recovers with ECDSA (line 64) and requires it to equal the owner
    argument (line 65) before writing the allowance (line 67); approve sets the same allowance from msg.sender.
    The contract also has delegateWithSignature (Ticket.sol line 196), which recovers the user (line 211) beside
    a direct delegate (line 217). PQ-19, INFORMATIONAL (the row was LOW): an account that takes real code loses
    permit and the signed delegation, while direct approve and delegate keep working. The refuter objected that
    ''a delegation keeps working'' misled and that a pre-signed permit does not survive the move: I named the second
    signed shortcut and its direct twin, and reworded the action to execute permits or approve before moving the
    account. Its checks stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner argument (draft-ERC20Permit.sol:55-56), approve is direct, and delegateWithSignature has its direct delegate beside it (Ticket.sol:211,217)."
  claims: "49eb0e592e1c8b65a28670688f172c93eea5dc57b1a94ff2aaa9ebd9c2ccfe5e"
related: []
---

## What happens

Ticket sets a spender allowance by signed permit or by direct approve. The permit recovers the signature, requires it to equal the owner in the call, and writes the allowance. An account that takes real code loses permit and the signed delegation; direct approve and delegate calls keep working.

## Evidence

- [permit](https://etherscan.io/address/0xdd4d117723c257cee402285d3acf218e9a8236e1#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xdd4d117723c257cee402285d3acf218e9a8236e1#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 40) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 55) and requires it to equal the owner argument (line 56), then writes the allowance (line 58). approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 131) sets the caller's own allowance with no signature. The code has no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: Another signed function: none in the source recovers a signature except this permit and the ECDSA library it calls.
- Ruled out: The second signed shortcut: delegateWithSignature (Ticket.sol line 196) recovers the user and requires it (line 211); it stops for an account with real code too, and the direct delegate (line 217) keeps working.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
