---
id: solumdollar-b11aba4e-signed-shortcut-lost
format: 2
title: Solum Dollar holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  name: SolumDollar
  code: verified
  code_url: https://etherscan.io/address/0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353#code
  proxy_of: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  copies: 2
  family: 879576803623f3ba70ddb41e1c194f74
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sgUSD holders to set any allowance they need with approve before moving their account to real code.
evidence_level: source
checks:
- id: inherits
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: contracts/new_chain_reforge_steps/3.tokens/bridge_v2_Solum/sgUSD/sgUSD.sol
  lines:
  - 30
  - 39
  has: contract SolumDollar is Initializable, ERC20Upgradeable, ERC20BurnableUpgradeable, PausableUpgradeable, AccessControlUpgradeable,
    UUPSUpgradeable, WhitelistUpgradeable, ERC20PermitUpgradeable
  says: the token contract includes the EIP-2612 permit extension
  for:
  - what
- id: name
  call: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  fn: name()(string)
  is: Solum Dollar
  says: the token's name is Solum Dollar
  for:
  - what
- id: symbol
  call: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  fn: symbol()(string)
  is: sgUSD
  says: the token's symbol is sgUSD
  for:
  - what
- id: supply
  call: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  fn: totalSupply()(uint256)
  is: '3000636284429084073252'
  says: the token has a supply of 3,000.636284429084073252 sgUSD at 18 decimals
  for:
  - what
- id: self-balance
  call: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  is: '0'
  says: the contract holds none of its own token
  for:
  - what
- id: permit-fn
  selector: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: permit sets the allowance of the holder named in the call
  for:
  - what
- id: ecrecover
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas limit
  for:
  - what
- id: approve-body
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 156
  - 158
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-slot
  storage: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  says: the EIP-1967 implementation slot points to the SolumDollar code at 0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353
  for:
  - notes
- id: paused
  call: '0xb11aba4e4df5f9f06b12907ea57a2ad3d052b346'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: pause-gate
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: contracts/new_chain_reforge_steps/3.tokens/bridge_v2_Solum/sgUSD/sgUSD.sol
  line: 171
  has: function _update(address from, address to, uint256 amount) internal override whenNotPaused {
  says: the pause check gates transfers only, not approve or permit
  for:
  - notes
- id: init-disabled
  source: '0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353'
  file: contracts/new_chain_reforge_steps/3.tokens/bridge_v2_Solum/sgUSD/sgUSD.sol
  line: 49
  has: _disableInitializers();
  says: the implementation's constructor disables its own initializers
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
- who: r-b11aba4e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SolumDollar (sgUSD) is an ERC-1967 proxy running implementation 0xffb9330a... (verified; initializers
    disabled in its constructor) and initialized with a supply of 3,000.636284429084073252 sgUSD, not paused: OpenZeppelin
    ERC20PermitUpgradeable permit recovers the holder with ECDSA and reverts unless it equals the holder, while
    approve sets the caller''s own allowance directly; under EIP-8151 permit stops for holders whose accounts take
    real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19, INFORMATIONAL: nothing is locked,
    the proxy holds $0 and none of its own token. Neither ERC-1271 selector is in the code. Reader correction after
    the refuter agreed: the supply check''s text said 3,000,636.284... instead of 3,000.636284429084073252 (the
    raw value 3000636284429084073252 at 18 decimals); fixed the text, re-submitted to ACCEPTED and verified the
    card.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solum Dollar's proxy runs an initialized ERC20PermitUpgradeable token: permit recovers the holder with ECDSA and direct approve sets the caller's allowance; no ERC-1271 branch."
  claims: "44bc2464f3a5948dec75ecc960b3d308e52f81433ad631d315d9e83d5204257a"
related: []
---

## What happens

Solum Dollar is an ERC-20 token whose whole supply sits at other accounts; a holder sets an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

SolumDollar (sgUSD) is an upgradeable ERC-20 behind an ERC-1967 proxy; the proxy's implementation slot points to 0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353, whose sgUSD.sol (lines 30-39) declares it with ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, builds the EIP-712 digest over owner, spender, value, nonce and deadline, recovers the signer with ECDSA.recover (line 66), requires it to equal owner (lines 67-69) and calls _approve(owner, spender, value) (line 71). ECDSA.recover calls tryRecover, which calls the ecrecover precompile with no gas limit (ECDSA.sol, line 142); under EIP-8151 ecrecover returns empty when the recovered address holds real code, so recover reverts and permit fails, while an EIP-7702 delegation still recovers. The code has no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 156-160) sets the caller's own allowance from _msgSender() with no signature. SolumDollar overrides neither permit nor approve; its _update only adds whenNotPaused to transfers (sgUSD.sol, line 171), and paused() is false at the block. The token has a supply of 3,000.636284429084073252 sgUSD at 18 decimals and holds none of it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-check path for a holder with real code: neither isValidSignature selector is in the runtime code, and permit has no such branch.
- Ruled out: another signed function left out: the only signature recovery in the verified source is permit's (ERC20PermitUpgradeable.sol, line 66); the contract adds no meta-transaction, signed order or relay, and its other functions are role-gated or take no signature.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): the source calls the ecrecover builtin with no gas limit (ECDSA.sol, line 142), and the dossier holds no replay of a transaction at this address.
- Ruled out: a signature another party holds and the contract checks later: permit recovers the signer and sets the allowance in the same call, so no other party relies on it.
- Ruled out: an unused address or implementation only: this address is an ERC-1967 proxy initialized as Solum Dollar with a supply of 3,000.636284429084073252 sgUSD; it holds none of its own token and is not paused. The implementation at 0xffb9330a2bec43a23c46c83d4f4c0a6bb449f353 disables its initializers in its constructor (sgUSD.sol, line 49), so this proxy is the address in use.
- Ruled out: the pause state closing approve or permit: pause gates only _update (transfers, sgUSD.sol, line 171), and paused() is false at the block.
- Ruled out: other copies of the code: the header counts 2 addresses running this code; this card is this proxy's own state and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
