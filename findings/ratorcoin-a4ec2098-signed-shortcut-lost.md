---
id: ratorcoin-a4ec2098-signed-shortcut-lost
format: 2
title: Rator Coin (GMT) holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  name: RatorCoin
  code: verified
  code_url: https://etherscan.io/address/0xa4ec2098e0dcef9f623b704990b4b026be4a5b94#code
  copies: 3
  family: d76499091151bdbaff482ff60fcd28ee
  upgradeable: 'no'
  admin: '0x49ba20fe2e3961fad532f18042d43a65546842a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance after the signature check, with no guard on stored state before the recovery
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 167
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns the zero address makes ECDSA.recover revert
  for:
  - what
- id: approve-body
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: symbol()(string)
  is: GMT
  says: the token's symbol is GMT
  for:
  - what
- id: not-paused
  call: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: pause-guard
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause guard sits on _update, which moves balances
  for:
  - notes
- id: own-source
  source: '0xa4ec2098e0dcef9f623b704990b4b026be4a5b94'
  file: contracts/RatorCoin.sol
  lines:
  - 11
  - 36
  has: contract RatorCoin is ERC20, ERC20Burnable, ERC20Pausable, Ownable, ERC20Permit {
  says: the contract's own code adds only pause, unpause and the _update override to the OpenZeppelin parts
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
- who: r-a4ec2098, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RatorCoin (GMT) at 0xa4ec2098 is a standalone OpenZeppelin 5 ERC20 token with Permit, Pausable,
    Burnable and Ownable. permit recovers the signer with ECDSA.recover (ERC20Permit.sol line 61) and requires it
    to equal the holder (line 62). A zero recovery makes ECDSA.recover revert, so under EIP-8151 a holder whose
    account takes real code loses permit. A direct approve (ERC20.sol lines 132-136) does the same act without a
    signature. The code has no ERC-1271 selector, no DELEGATECALL and no upgrade path. owner() is 0x49ba20fe. At
    block 26438999 totalSupply is 1e27 base units (1,000,000,000 GMT) and paused() is false; the pause guard is
    on _update, which permit does not reach. Live. INFORMATIONAL migration notice, PQ-19 signed-shortcut-lost, whose
    null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm live ECDSA-only permit beside direct approve, matching PQ-19 under EIP-8151; no duplicate is listed."
  claims: "9806f09dbf44787f1483162c616e37d5dad96c27b9097995445bf055f31f3d11"
related: []
---

## What happens

The Rator Coin (GMT) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa4ec2098e0dcef9f623b704990b4b026be4a5b94#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa4ec2098e0dcef9f623b704990b4b026be4a5b94#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 digest with the holder's nonce and recovers the signer with ECDSA.recover on line 61; the recovered address must equal the holder (line 62) before _approve sets the allowance. ECDSA.recover reverts with ECDSAInvalidSignature when the recovery returns the zero address (ECDSA.sol, lines 143-144 and 166-167), so under EIP-8151 a permit signed for a holder whose account has real code reverts; an EIP-7702 delegated account still recovers. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, lines 132-136) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. The pause switch guards only transfers (_update), not permit or approve, and the token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: the contract's own source (RatorCoin.sol) adds only pause, unpause and the _update override; permit is the only function that recovers a signature.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units (1,000,000,000 GMT with 18 decimals).
- Ruled out: a closed path: paused() is false at the block, and the pause guard in ERC20Pausable sits on _update, which permit does not reach.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and no upgrade selector, so the permit logic cannot be replaced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
