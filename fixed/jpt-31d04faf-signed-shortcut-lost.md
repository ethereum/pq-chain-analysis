---
id: jpt-31d04faf-signed-shortcut-lost
format: 2
title: JPT holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31d04faf52fa976da878761856a4498bf8595e71'
  name: JPT
  code: verified
  code_url: https://etherscan.io/address/0x31d04faf52fa976da878761856a4498bf8595e71#code
  copies: 3
  family: 008c4e5a13b84fbac8e1fb0b347d9567
  upgradeable: 'no'
  admin: '0xe10795211588548647e9f1c0b6653a8ee77b56c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell JPT holders that signed delegation stops once their account takes real code; a direct delegate call
  keeps working.
evidence_level: source
checks:
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: contract-decl
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  line: 919
  has: contract JPT is ERC20Capped, Ownable, Pausable, Blacklist
  says: JPT is an ERC-20 token contract
  for:
  - what
- id: token-name
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  line: 966
  has: ERC20("Tranche Finance", "TRAN")
  says: the token is named Tranche Finance with symbol TRAN
  for:
  - what
- id: symbol
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: symbol()(string)
  is: TRAN
  says: the token's symbol is TRAN at the block
  for:
  - what
- id: recover
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  line: 1102
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with the ecrecover builtin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse-zero
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  lines:
  - 1103
  - 1106
  has: signatory != address(0)
  says: a zero recovery is refused, which is what an account with real code returns under the change
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  lines:
  - 1107
  - 1111
  has: nonce == nonces[signatory]++
  says: a per-signer nonce and an expiry guard the signed path
  for:
  - notes
- id: delegate-body
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  line: 1112
  has: return _delegate(signatory, delegatee);
  says: the signed path delegates the recovered signatory's votes
  for:
  - evidence-1
  - what
- id: direct
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  lines:
  - 1067
  - 1069
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: same-write
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  lines:
  - 1174
  - 1178
  has: _delegates[delegator] = delegatee;
  says: both paths write the same delegate record for the delegator
  for:
  - what
- id: no-1271
  bytecode: '0x31d04faf52fa976da878761856a4498bf8595e71'
  has: 1626ba7e
  absent: true
  says: the runtime code has no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x31d04faf52fa976da878761856a4498bf8595e71'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature selector
  for:
  - what
- id: direct-call
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xE10795211588548647e9F1c0B6653a8eE77B56c3'
  is: 0x
  says: a direct delegate call from the owner's account succeeds with no signature
  for:
  - action
  - justification
  - what
- id: zero-sig
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 9999999999
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'JPT::delegateBySig: invalid signature'
  says: a zero recovery is rejected with the invalid signature revert
  for:
  - notes
- id: supply
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: owner()(address)
  is: '0xE10795211588548647e9F1c0B6653a8eE77B56c3'
  says: the owner is set to this address at the block
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0xe10795211588548647e9f1c0b6653a8ee77b56c3'
  is: empty
  says: the owner is an externally owned account, not a contract
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0xe10795211588548647e9f1c0b6653a8ee77b56c3'
  min: 1
  says: the owner has sent transactions, so it is a live account
  for:
  - evidence-2
  - what
- id: cap
  call: '0x31d04faf52fa976da878761856a4498bf8595e71'
  fn: cap()(uint256)
  is: '20000000000000000000000000'
  says: the supply cap is 20,000,000 tokens
  for:
  - evidence-2
  - what
- id: mint-body
  source: '0x31d04faf52fa976da878761856a4498bf8595e71'
  file: browser/TRAN.sol
  lines:
  - 985
  - 993
  has: function mint(address recipient, uint256 _mintVal) public onlyOwner whenNotPaused
  says: mint is owner-only and open while the token is not paused
  for:
  - evidence-2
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
- who: r-31d04faf, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JPT at 0x31d04faf52fa976da878761856a4498bf8595e71 has delegateBySig recovering the signer with
    ecrecover and rejecting a zero recovery, beside a direct delegate call; neither ERC-1271 selector is present.
    A holder whose account takes real code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness).
    The token is dormant but not closed: totalSupply is 0, it is not paused, and the owner is a live EOA (nonce
    57) that can mint up to the 20,000,000 cap; the contract is not a proxy and has no upgrade path. Refuter agreed
    with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ecrecover and refuses zero, delegate is the direct path, no ERC-1271 selector exists, totalSupply is 0, not paused, and the live owner can mint up to cap; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "768130006726a6555621f045a0a42310b2a007067097cd553c7668c7adb0d2aa"
related: []
---

## What happens

JPT is the Tranche Finance ERC-20 token; supply is 0 at the block and its owner can still mint. A holder can delegate its votes with an ECDSA signature or a direct call. A holder whose account takes real code loses the signed path; an EIP-7702 delegation still works, and the direct call stays open.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x31d04faf52fa976da878761856a4498bf8595e71#code) recovers the delegator with ecrecover and refuses a zero recovery; delegate needs no signature.
- [The token](https://etherscan.io/address/0x31d04faf52fa976da878761856a4498bf8595e71#readContract) has no supply at the block; its owner can still mint up to the cap.

## Reviewer notes

### Mechanism

delegateBySig (browser/TRAN.sol, lines 1080-1113) builds the EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with the ecrecover builtin (line 1102), requires it non-zero (lines 1103-1106), checks the per-signer nonce (lines 1107-1110) and expiry (line 1111), then calls _delegate(signatory, delegatee) (line 1112). delegate (lines 1067-1069) calls the same _delegate with msg.sender and no signature; _delegate writes _delegates[delegator] = delegatee (lines 1174-1182). ecrecover is the Solidity builtin, given all remaining gas; the source's only recovery is line 1102. Under EIP-8151 the precompile returns no address for an account with real code, so the non-zero check fails; an account with an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the 9,855-byte runtime code. At block 26,438,999 totalSupply is 0, the token is not paused, and owner() is the live EOA 0xE10795211588548647e9F1c0B6653a8eE77B56c3, which can still call mint (lines 985-993) up to the 20,000,000-token cap: the signed path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 or code-test path: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and the source's only recovery is line 1102 (recover).
- Ruled out: No fixed gas: ecrecover is the Solidity builtin (recover), called with all remaining gas, and the dossier lists no replay.
- Ruled out: Not a stored key or fixed signer: the recovered address is the signer itself, and _delegate writes its own delegate record (delegate-body, same-write).
- Ruled out: Not a signature another party re-checks later: the signed delegation is used in the same call that recovers it (delegate-body), so this is a notice.
- Ruled out: Not closed: the owner is a live EOA (owner, owner-eoa, owner-live), the token is not paused (paused), and mint is onlyOwner while not paused with the cap above the zero supply (mint-body, cap, supply), so the owner can mint again; the card states the dormancy.
- Ruled out: The direct path is open: a simulated delegate call from the owner's account succeeds with no signature (direct-call), and delegate writes the same record (direct, same-write).
- Ruled out: A zero recovery reverts with the invalid signature reason (zero-sig), which is what an account with real code returns under the change.
- Ruled out: Not an implementation or retired copy: the verified source at this address is the JPT token contract itself, with its own owner and state (owner, supply, symbol).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
