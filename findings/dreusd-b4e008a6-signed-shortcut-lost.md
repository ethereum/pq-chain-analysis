---
id: dreusd-b4e008a6-signed-shortcut-lost
format: 2
title: dreUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4e008a61b5a7a7d0e1aebd639f704d24821bb2f'
  name: dreUSD
  code: verified
  code_url: https://etherscan.io/address/0x8738078a507337effef348d3077e8032e0374336#code
  proxy_of: '0x8738078a507337effef348d3077e8032e0374336'
  copies: 1
  upgradeable: 'yes'
  admin: '0x73e8248b4b0d8354bac647b6c2dc4b4777258605'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb4e008a61b5a7a7d0e1aebd639f704d24821bb2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008738078a507337effef348d3077e8032e0374336'
  says: the proxy's EIP-1967 slot names the dreUSD implementation
  for:
  - what
- id: symbol
  call: '0xb4e008a61b5a7a7d0e1aebd639f704d24821bb2f'
  fn: symbol()(string)
  is: dreUSD
  says: the token's symbol is dreUSD
  for:
  - what
- id: supply
  call: '0xb4e008a61b5a7a7d0e1aebd639f704d24821bb2f'
  fn: totalSupply()(uint256)
  is: '2002508000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x8738078a507337effef348d3077e8032e0374336'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8738078a507337effef348d3077e8032e0374336'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x8738078a507337effef348d3077e8032e0374336'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8738078a507337effef348d3077e8032e0374336'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x8738078a507337effef348d3077e8032e0374336'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x8738078a507337effef348d3077e8032e0374336'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8738078a507337effef348d3077e8032e0374336'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8738078a507337effef348d3077e8032e0374336'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b4e008a6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: dreUSD proxy (implementation 0x8738078a): permit uses ECDSA.recover only, no ERC-1271;
    approve stays open; freeze and sanctions checks sit in _update, not on approvals. PQ-19 INFORMATIONAL. Refuter
    agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA (line 64-65) and requires the holder; no ERC-1271 selector; approve is direct; freeze checks sit in _update"
  claims: "8da5cc33b63af89feff5567f087ccaae9b267f2bcf9b85f78c7d943f012ea879"
related: []
---

## What happens

The dreUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8738078a507337effef348d3077e8032e0374336#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8738078a507337effef348d3077e8032e0374336#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to the dreUSD implementation 0x8738078a (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks only the deadline (line 56), builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA (line 64) and requires it to equal the holder (line 65), then calls _approve. _approve (ERC20Upgradeable.sol, line 297) checks only for zero addresses; the freeze and sanctions checks of dreUSD sit in _update, which permit does not reach, and the contract has no pause. approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. No other function in the source recovers a signature; the LayerZero OFT receive path uses no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit's source has no such branch.
- Ruled out: another signed function: no function in the dreUSD sources recovers a signature except permit through the ECDSA library.
- Ruled out: an unused address: totalSupply() at this proxy is 2,002,508,000,000,000,000 base units at the block, and its EIP-1967 slot names the dreUSD implementation.
- Ruled out: a guard that closes permit: only the per-signature deadline and nonce sit on the path; freeze and sanctions checks are in _update, which _approve does not call.
- Ruled out: something that breaks with nobody migrating: permit forwards all gas to the recovery through the ECDSA library; no fixed gas amount is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
