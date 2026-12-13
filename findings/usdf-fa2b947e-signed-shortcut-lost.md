---
id: usdf-fa2b947e-signed-shortcut-lost
format: 2
title: USDf holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  name: USDf
  code: verified
  code_url: https://etherscan.io/address/0x3adf34c09dac24e4baefb1b1df4c2992edc2b789#code
  proxy_of: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3ef1127fdf81b553066dae0faea58785a2aa6e14'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: name()(string)
  is: Falcon USD
  says: the token at this address is Falcon USD
  for:
  - what
- id: symbol
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: symbol()(string)
  is: USDf
  says: the token's symbol is USDf
  for:
  - what
- id: supply
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: totalSupply()(uint256)
  is: '1487557267789178151924217127'
  says: the token is in use, with a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: the recovered signer must equal the holder before the allowance is set
  for:
  - evidence-1
- id: approve-body
  source: '0x3adf34c09dac24e4baefb1b1df4c2992edc2b789'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fa2b947e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Falcon USD (USDf) proxy, implementation 0x3adf34c0 read from the EIP-1967 slot: OpenZeppelin
    permit accepts only an ECDSA signature from the holder, no ERC-1271; direct approve still works. Breaks only
    if a holder moves to real code. LOW to INFORMATIONAL, PQ-19 migration notice. Project and whose left empty:
    no check names the team or whose money is at stake. Refuter agrees after correcting a misread slot.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and reverts unless signer==owner (ERC20PermitUpgradeable.sol:66-67); approve sets the caller's allowance with no signature; all node checks ok"
  claims: "6a3cf5230b31dcbde8143b632c652937541231d2c3b41aed35f066372db92b90"
related: []
---

## What happens

The Falcon USD (USDf) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3adf34c09dac24e4baefb1b1df4c2992edc2b789#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3adf34c09dac24e4baefb1b1df4c2992edc2b789#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy running USDf. permit (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 66 and reverts unless it equals the owner (line 67) before setting the allowance on line 71. approve (ERC20Upgradeable.sol, lines 150-152) sets the caller's own allowance. No code path calls the holder's account: neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The restriction list (USDf.sol, lines 51-56) applies to transfers alike and does not change this.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector is in the implementation's code and permit has no such branch.
- Ruled out: an unused address: the proxy answers name Falcon USD and a total supply of about 1.49 billion USDf at the block, while the implementation itself has supply 0.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards the available gas, so nothing here breaks with nobody migrating.
- Ruled out: another signed function: permit is the only caller of ECDSA.recover in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
