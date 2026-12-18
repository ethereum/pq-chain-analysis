---
id: xusd-11af7ef0-signed-shortcut-lost
format: 2
title: XUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; the direct
  approve call works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11af7ef06b61c774b6757f988724b235541d6bf6'
  name: XUSD
  code: verified
  code_url: https://etherscan.io/address/0x59fb745281f544aa075fb93e23c605e23f6ea03c#code
  proxy_of: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  copies: 2
  family: 8b52317fd7e3b1f82b5fbf781c6b9b67
  upgradeable: 'yes'
  admin: '0x72843ee366e9b911efdf27d7f532bc19b841ad71'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the ERC-2612 permit function
  for:
  - what
- id: recover
  source: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit requires the recovered signer to equal the holder
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 154
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x59fb745281f544aa075fb93e23c605e23f6ea03c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x11af7ef06b61c774b6757f988724b235541d6bf6'
  fn: totalSupply()(uint256)
  is: 61000000
  says: the token has a supply at this address, so it is in use here
  for:
  - what
- id: symbol
  call: '0x11af7ef06b61c774b6757f988724b235541d6bf6'
  fn: symbol()(string)
  is: XUSD
  says: the token's symbol is XUSD
  for:
  - what
- id: owner
  call: '0x11af7ef06b61c774b6757f988724b235541d6bf6'
  fn: owner()(address)
  is: '0x72843ee366e9b911efdf27d7f532bc19b841ad71'
  says: the proxy's owner is set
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
- who: r-11af7ef0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: XUSD proxy permit recovers via ECDSA and requires signer == owner
    with no ERC-1271 path; direct approve open; totalSupply 61,000,000 base units (61 XUSD) at the block'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the XUSD proxy delegates to an implementation whose permit recovers with ECDSA and compares to the holder with no ERC-1271 path, approve is direct, and supply matches. All 11 checks pass."
  claims: "dd56db6cba008aa4158b7c9fe47ac1e7036b9c2105bd6137996b252bb66a9169"
related: []
---

## What happens

The XUSD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x59fb745281f544aa075fb93e23c605e23f6ea03c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x59fb745281f544aa075fb93e23c605e23f6ea03c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

XUSD is an ERC-1967 proxy at 0x11af7ef06b61c774b6757f988724b235541d6bf6 running the verified implementation at 0x59fb745281f544aa075fb93e23c605e23f6ea03c (src/XUSD.sol), which inherits OpenZeppelin's ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 49-72) hashes the EIP-712 permit struct with the owner's nonce, recovers the signer with ECDSA.recover (line 66), reverts unless the signer equals the named owner (line 67), then sets the allowance with _approve (line 71). ECDSA.recover calls ECDSA.tryRecover, which uses the ecrecover precompile (ECDSA.sol, line 142). Nothing asks the owner's account: neither ERC-1271 selector is in the implementation bytecode. approve (ERC20Upgradeable.sol, lines 150-154) sets the caller's own allowance from _msgSender() with no signature. Under EIP-8151 ecrecover returns no address for an account with real code, so permit fails for such a holder; an EIP-7702 delegation still recovers, and the direct approve call stays open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation bytecode, and permit never calls the holder's account.
- Ruled out: another signed function: the only ecrecover call in the verified source is ECDSA.tryRecover, reached only from permit; no other function recovers a signature.
- Ruled out: an unused address: totalSupply() at this address is 61,000,000 base units (61 XUSD) and owner() is set, so the proxy is initialized and in use here.
- Ruled out: a signature relied on earlier: permit is checked in the same call that sets the allowance, so this is not a re-checked signature issue; the holder loses only the signed shortcut.
- Ruled out: a fixed-gas recovery: the code forwards all remaining gas to ECDSA.recover and fixes no gas amount.
- Ruled out: a replay: the study's tables hold no replay or trace window for this contract; the finding rests on the verified source read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
