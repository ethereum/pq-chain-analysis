---
id: yearnobtccrvplus-f5d0877d-signed-shortcut-lost
format: 2
title: Holders of this Plus token whose accounts take real code lose permit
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
  address: '0xf5d0877d4f1ae13618dede84295787afa65314df'
  name: YearnOBTCCrvPlus
  code: verified
  code_url: https://etherscan.io/address/0x728b41df654670d83abcbab7d6a939e98667e06d#code
  proxy_of: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x03c7cf9a445a6fb7bd9340659f2b5f4c7c746814'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 240
  has: function permit(address _owner, address _spender, uint256 _value, uint256 _deadline, uint8 _v, bytes32 _r,
    bytes32 _s) external {
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 241
  has: require(_deadline >= block.timestamp, 'expired');
  says: the only guard before the recovery is the signer's own deadline
  for:
  - notes
- id: recover
  source: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 249
  has: address _recoveredAddress = ecrecover(_digest, _v, _r, _s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  file: /Users/shengdading/git/BTC-Plus/contracts/Plus.sol
  line: 250
  has: require(_recoveredAddress != address(0) && _recoveredAddress == _owner, 'invalid signature');
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x728b41df654670d83abcbab7d6a939e98667e06d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 135
  - 136
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: governance
  call: '0xf5d0877d4f1ae13618dede84295787afa65314df'
  fn: governance()(address)
  is: '0x2932516d9564cb799dda2c16559cad5b8357a0d6'
  says: governance is set to a non-zero address at the proxy, so it was initialized
  for:
  - what
- id: supply
  call: '0xf5d0877d4f1ae13618dede84295787afa65314df'
  fn: totalSupply()(uint256)
  is: '1'
  says: the token supply at the proxy is one base unit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f5d0877d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YearnOBTCCrvPlus proxy: permit is ECDSA only, beside approve for the caller; governance set.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result to be the holder (recover); approve direct (approve-body); governance set, supply read"
  claims: "e70b4621106076af42dc7c702fc352ec2dfcbf17a5c2da8b29c67873bbd41691"
related: []
---

## What happens

This upgradeable Plus token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. At the block its total supply is one base unit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x728b41df654670d83abcbab7d6a939e98667e06d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x728b41df654670d83abcbab7d6a939e98667e06d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation is YearnOBTCCrvPlus. permit (Plus.sol, lines 240-252) requires an unexpired deadline (line 241), builds the EIP-712 digest with the holder's nonce, recovers the signer with ecrecover (line 249) and requires it to be non-zero and equal to the holder (line 250) before _approve. approve (ERC20Upgradeable.sol, lines 135-138) sets the caller's own allowance. No isValidSignature selector is in the code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for such an account; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (Plus.sol, lines 240-252).
- Ruled out: another signed function: no other function in the verified source recovers a signature.
- Ruled out: a guard that closes permit: its only guard before the recovery is the caller-supplied deadline (line 241); there is no pause or flag on the path.
- Ruled out: an unused address: governance() at the proxy is set, so the proxy was initialized and is the address in use; the implementation at its own address is a separate, uninitialized code address.
- Ruled out: a fixed gas amount: permit calls ecrecover as a Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
