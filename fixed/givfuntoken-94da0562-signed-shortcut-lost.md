---
id: givfuntoken-94da0562-signed-shortcut-lost
format: 2
title: ANDY holders whose accounts take real code lose permit and signed delegation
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
  address: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  name: GivFunToken
  code: verified
  code_url: https://etherscan.io/address/0x94da05627f79c7b391d6a97a924cdf53d77c23c6#code
  copies: 9
  family: 13f7ca84d327e0ea51b8fff03dda63e2
  upgradeable: 'no'
  admin: '0x55f2365f8b6f950dd2f64923859903725f411af0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - what
- id: permit-body
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance
  for:
  - what
- id: approve-body
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - what
- id: bysig-body
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 143
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 135
  - 138
  has: function delegate(address delegatee) public virtual { address account = _msgSender(); _delegate(account,
    delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: symbol()(string)
  is: ANDY
  says: the token's symbol is ANDY
  for:
  - what
- id: admin-holds
  call: '0x94da05627f79c7b391d6a97a924cdf53d77c23c6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55f2365f8b6f950dd2f64923859903725f411af0'
  is: 492327173955214604583995304
  says: the admin account holds tokens of this token at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-94da0562, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This ANDY/GivFun token is in use at the block (totalSupply 1e29, a holder account holds 492,327,173,955,214,604,583,995,304
    base units). A holder acts by ECDSA permit or delegateBySig, both of which recover with ECDSA and require the
    holder named in the call, with no ERC-1271 path; a holder whose account takes real code loses those signed paths,
    while direct approve and delegate act for msg.sender. Migration notice, PQ-19, INFORMATIONAL (the study''s LOW
    is replaced). The fix is a notice: use approve or delegate directly once the account takes real code. Corrections
    to the author''s draft: none; the refuter agreed without objection. Ruled out: not an idle copy or implementation
    (supply and a holder exist at this address), no fixed gas, no signature checked later, permit and delegateBySig
    are the only recovery sites.'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA and require the named holder (ERC20Permit.sol 59), no ERC-1271 selector is in the code, approve and delegate act for msg.sender, and the token has 1e29 supply at the block."
  claims: "2b738940b682388240f26721feb25c0bdb13f9563496499631f527a9e6d72ad3"
related: []
---

## What happens

The ANDY token has a supply on this chain and lets a holder approve a spender or delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x94da05627f79c7b391d6a97a924cdf53d77c23c6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x94da05627f79c7b391d6a97a924cdf53d77c23c6#code) recovers the signer with ECDSA and delegates its votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x94da05627f79c7b391d6a97a924cdf53d77c23c6#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol, line 42) builds the EIP-712 digest and recovers the signer with ECDSA on line 59; the recovered address must equal the holder (line 60) before the allowance is set on line 64. approve (lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance with no signature. delegateBySig (lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol, line 143) recovers the signer with ECDSA on line 154, consumes that signer's nonce and delegates that signer's votes on line 161. delegate (Votes.sol, line 135) delegates the caller's own votes with no signature. Neither ERC-1271 isValidSignature selector is present in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; an account holding an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with real code: neither isValidSignature selector is present in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: the only ECDSA recoveries in the source are permit and delegateBySig; GivFunToken adds no signature check of its own.
- Ruled out: a signature another party holds and checks later: permit and delegateBySig use the signature in the same call, setting the allowance or delegation and consuming the nonce, so this is a migration notice and not a re-checked signature.
- Ruled out: an unused copy: totalSupply() at this address is 100,000,000,000,000,000,000,000,000,000 base units and the admin account holds 492,327,173,955,214,604,583,995,304 base units of it; the address is the token itself, not implementation code behind a proxy.
- Ruled out: something failing with nobody migrating: the code forwards all gas to ecrecover (no fixed gas amount), the dossier has no replay, and the signed paths only fail for an account that takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
