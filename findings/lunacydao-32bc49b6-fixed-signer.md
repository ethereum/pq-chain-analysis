---
id: lunacydao-32bc49b6-fixed-signer
format: 2
title: LunacyDAO claims stop if its fixed minter key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the minter migrates; claimants then cannot claim, cannot make it vouch, and no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  name: LunacyDAO
  code: verified
  code_url: https://etherscan.io/address/0x32bc49b6c3183437d3e2eaac357415d067e42051#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the minter key''s account free of real code while claims are open: no function can replace that key.'
evidence_level: source
checks:
- id: compare
  source: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  file: src/LunacyDAO.sol
  lines:
  - 52
  - 55
  has: if (recoveredAddress != minter) revert InvalidAddress();
  says: claim recovers the voucher's signer with ecrecover and reverts unless it is the minter
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  file: src/LunacyDAO.sol
  line: 50
  has: sha256(abi.encodePacked(msg.sender, amount, terraAddress))
  says: the signed voucher names the caller
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  file: src/LunacyDAO.sol
  line: 61
  has: _mint(msg.sender, mintAmount);
  says: the claimed tokens go to the caller
  for:
  - whose
- id: immutable
  source: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  file: src/LunacyDAO.sol
  line: 9
  has: address immutable minter;
  says: the minter is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  file: src/LunacyDAO.sol
  line: 28
  has: minter = _minter;
  says: the minter is set in the constructor
  for:
  - action
  - justification
  - what
- id: initial
  source: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  file: src/LunacyDAO.sol
  line: 30
  has: _mint(msg.sender, 420_000_000_000e18);
  says: the constructor minted 420,000,000,000 LUNAC
  for:
  - what
- id: minterconst
  bytecode: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  has: 7f000000000000000000000000d547834953695511c96d8e26376895ba8adae8be
  says: the immutable minter in the runtime code is 0xd547834953695511c96d8e26376895ba8adae8be
  for:
  - evidence-2
  - what
- id: mintercode
  code: '0xd547834953695511c96d8e26376895ba8adae8be'
  is: empty
  says: the minter's account has no code at the block
  for:
  - action
  - evidence-2
- id: noowner
  selector: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: claiming
  call: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  fn: claiming()(bool)
  is: 'true'
  says: claiming is on at the block
  for:
  - what
- id: supply
  call: '0x32bc49b6c3183437d3e2eaac357415d067e42051'
  fn: totalSupply()(uint256)
  is: '420000095348264158620000000000'
  says: the supply exceeds the constructor's mint, so claims have minted tokens
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32bc49b6, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LunacyDAO mints LUNAC to claimants on a voucher the immutable minter signed; nothing replaces that
    key. Claimants send the call and cannot make the minter vouch: third-party, INFORMATIONAL, since only new claims
    stop and claims already started finish without a signature. The refuter agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares ecrecover with the immutable minter; the digest names the caller; claiming is on and supply exceeds the constructor's mint"
  claims: "278700756ad7467cfccc13648e551b4dab943998e6d8130f21b499e0fc828a9f"
related: []
---

## What happens

LunacyDAO mints LUNAC to a claimant who sends a voucher signed by one minter key fixed at deployment. Claiming is open and has minted tokens. If that key's account takes real code, claims revert: claimants send them and cannot make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x32bc49b6c3183437d3e2eaac357415d067e42051#code) reverts unless the voucher, which names the caller, recovers to the immutable minter.
- The [minter](https://etherscan.io/address/0xd547834953695511c96d8e26376895ba8adae8be) has no code at the block.

## Reviewer notes

### Mechanism

claim (LunacyDAO.sol, lines 38-64) requires claiming to be on, checks the claimant's own Terra key through canClaim, hashes msg.sender, the amount and the Terra address (line 50), recovers the signer with the ecrecover builtin (line 52) and requires it to equal the immutable minter (line 55); it then mints a third of the amount to msg.sender and records the rest for claimRemainder. minter is set only in the constructor (line 28) and is embedded in the runtime code as 0xd547834953695511c96d8e26376895ba8adae8be, an account with no code. The contract has no owner and no setter. The claimant sends the claim, so it cannot make the minter's account vouch: third-party. claiming is true at the block, and totalSupply exceeds the constructor's 420,000,000,000 LUNAC, so claims have minted tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or second key: claim compares the recovered address with minter alone (line 55).
- Ruled out: a setter or upgrade: minter is immutable (line 9), set only in the constructor (line 28); owner() is absent and the address is not a proxy.
- Ruled out: a fixed gas amount: ecrecover is Solidity's builtin, which forwards all gas.
- Ruled out: the Terra key check in canClaim: it recovers the claimant's own key in the claimant's own transaction, so it is covered by a vouch.
- Ruled out: a path closed for good: claiming is true at the block and no function turns it off.
- Ruled out: claimRemainder: it needs no signature, so claims already started finish without the minter.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
