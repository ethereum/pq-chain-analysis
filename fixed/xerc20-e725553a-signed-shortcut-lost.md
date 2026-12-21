---
id: xerc20-e725553a-signed-shortcut-lost
format: 2
title: XAUt XERC20 token has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds this token today; if minting starts, holders who move to real code lose only permit
  and keep approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  name: XERC20
  code: verified
  code_url: https://etherscan.io/address/0xe725553a1b46ed2307934acd1dbe429f59e6ab54#code
  copies: 8
  family: fe08185dca092322f4d89c20fe0d3e01
  upgradeable: 'no'
  admin: '0x723e7694dc346e5a15fb6f6a0144479ac624c66f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If minting starts, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is treated as an invalid signature and recover reverts
  for:
  - evidence-1
  - what
- id: approve
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-limits
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: solidity/contracts/XERC20.sol
  line: 85
  has: function setLimits(address _bridge, uint256 _mintingLimit, uint256 _burningLimit) external onlyOwner {
  says: setLimits sets a bridge's minting and burning limits and is open to the owner only
  for:
  - evidence-2
  - what
- id: mint-fn
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: solidity/contracts/XERC20.sol
  lines:
  - 48
  - 50
  has: _mintWithCaller(msg.sender, _user, _amount);
  says: mint is open to any caller and mints against the caller's limit
  for:
  - what
- id: mint-limit
  source: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  file: solidity/contracts/XERC20.sol
  lines:
  - 275
  - 281
  has: if (_currentLimit < _amount) revert IXERC20_NotHighEnoughLimits();
  says: a mint above the caller's current limit reverts unless the caller is the lockbox
  for:
  - what
- id: token-symbol
  call: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  fn: symbol()(string)
  is: XAUt
  says: the token's symbol is XAUt
  for:
  - what
- id: supply
  call: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  fn: owner()(address)
  is: '0x723e7694dc346e5a15fB6F6A0144479aC624C66F'
  says: the owner is 0x723e...c66f
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x723e7694dc346e5a15fb6f6a0144479ac624c66f'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
  - what
- id: set-limits-sim
  call: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  from: '0x723e7694dc346e5a15fb6f6a0144479ac624c66f'
  data: '0xa08d5654000000000000000000000000723e7694dc346e5a15fb6f6a0144479ac624c66f00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000003e8'
  is: 0x
  says: a setLimits call from the owner succeeds at the block
  for:
  - evidence-2
  - what
- id: mint-sim
  call: '0xe725553a1b46ed2307934acd1dbe429f59e6ab54'
  from: '0x723e7694dc346e5a15fb6f6a0144479ac624c66f'
  data: '0x40c10f19000000000000000000000000723e7694dc346e5a15fb6f6a0144479ac624c66f0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x0b6842aa'
  says: 'a mint from the owner reverts with IXERC20_NotHighEnoughLimits: it has no limit yet'
  for:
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
- who: r-e725553a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XERC20 (symbol XAUt) at 0xe725553a. It inherits OpenZeppelin 4 ERC20Permit: permit recovers the
    signer with ECDSA.recover and requires it to equal the owner. There is no ERC-1271 branch. A zero result from
    ecrecover reverts as an invalid signature. approve sets the caller''s allowance with no signature. At block
    26438999 totalSupply is 0, so nobody holds the token. owner() 0x723e...c66f is an account with no code. A simulated
    setLimits from the owner succeeds, and a mint from the owner reverts with IXERC20_NotHighEnoughLimits because
    it has no limit yet. So the token is dormant, and its live owner could start minting by giving a bridge a limit.
    Rating: INFORMATIONAL, PQ-19 signed-shortcut-lost (permit lost, approve kept). whose is null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit/approve code establishes PQ-19; pinned checks confirm zero supply and a live owner able to enable minting, supporting the stated dormant status; no duplicate exists."
  claims: "925a7008652c9ff06b14abf3a326bb58d55bc090fc9b941b91c37b62791dbf9c"
related: []
---

## What happens

This XERC20 token (symbol XAUt) has no supply at the block, so nobody holds it; its owner can start minting by giving a bridge a limit. Holders whose accounts then take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xe725553a1b46ed2307934acd1dbe429f59e6ab54#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [setLimits](https://etherscan.io/address/0xe725553a1b46ed2307934acd1dbe429f59e6ab54#code) is open to the owner, an account with no code; totalSupply is 0.

## Reviewer notes

### Mechanism

XERC20 inherits OpenZeppelin 4 ERC20Permit (line 9). permit (ERC20Permit lines 49-68) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 64) and requires it to equal owner (line 65). ECDSA.tryRecover returns InvalidSignature when ecrecover gives zero (lines 139-141), so under EIP-8151 a permit for an owner with real code reverts. There is no ERC-1271 branch. approve (ERC20 lines 136-140) sets the caller's allowance with no signature. State at the block: totalSupply is 0. mint (lines 48-50) goes through _mintWithCaller (lines 275-281), which spends the caller's minting limit unless the caller is the lockbox; the owner has no limit and a mint from it reverts with IXERC20_NotHighEnoughLimits. setLimits (line 85) is onlyOwner; owner() is 0x723e...c66f, an account with no code, and a setLimits call from it succeeds at the block. So a live owner can start minting, and the token stays dormant until then.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20Permit lines 49-68).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a closed path: the owner can set a bridge limit with setLimits, and that bridge can then mint.
- Ruled out: an unused implementation: the contract is not a proxy target; it has its own owner and state, read at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
