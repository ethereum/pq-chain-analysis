---
id: brontoken-d6ff705d-signed-shortcut-lost
format: 2
title: Bron token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  name: BronToken
  code: verified
  code_url: https://etherscan.io/address/0xd6ff705dcc6100c6785adb4e93c824be308fb21a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, if the token launches, that permit stops once their account takes real code; approve keeps
  working.
evidence_level: source
checks:
- id: permit-src
  source: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 47
  - 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and approves for the owner it must equal, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 66
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function the source names
  for:
  - notes
- id: approve-src
  source: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve is a direct call that sets the allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sel
  selector: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  fn: approve(address,uint256)
  says: the deployed code has the direct approve
  for:
  - notes
- id: supply0
  call: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - evidence-2
  - what
- id: name0
  call: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  fn: name()(string)
  is: ''
  says: the name is empty, so the token was never initialized
  for:
  - what
- id: multisig0
  call: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  fn: multisig()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no administrator address is set
  for:
  - what
- id: init-open
  source: '0xd6ff705dcc6100c6785adb4e93c824be308fb21a'
  file: contracts/BronToken.sol
  lines:
  - 36
  - 36
  has: function initialize(address _bronTreasury, address _multisig, address _bronDao) external initializer {
  says: the token initializer is a plain external function that has not run at the block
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
- who: r-d6ff705d-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-139, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BronToken, an upgradeable-style ERC20Permit token never initialized at the block: name empty, supply
    0, administrator unset, no holders, holds nothing. Kept as PQ-19 INFORMATIONAL migration notice with the dormancy
    stated neutrally: permit recovers with ECDSA and reverts unless the signer equals the owner (ERC20PermitUpgradeable.sol
    65-66), with no ERC-1271 branch in the deployed code, so a holder whose account takes real code loses permit,
    while direct approve (ERC20Upgradeable.sol 143-145) stays open — impact liveness, value.usd 0. The token has
    not gone live, so the holder the notice speaks of can only arise later; the reader-visible card states only
    the neutral facts, per the basedtoken precedent. Fix: tell holders, if the token launches, that permit stops
    once their account takes real code. No corrections: author and both refuters agreed on every field (strict bar
    met), and verify_card (another model, from --prepare) accepted. One sensitive observation was reported privately
    to the lane''s owner and appears nowhere public; the card''s Reviewer notes hold only the mechanism.'
- who: "reader-139"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signer check is ECDSA.recover against the named owner (lines 47-70) with no isValidSignature in the verified tree, approve is direct, and the token was never initialized (name empty, supply 0, multisig unset)"
  claims: "36f78d8d11cd67d955a1704a7170401d8027340b9c0e52b5b0d483a16bd60b61"
related: []
---

## What happens

The token sets a spender's allowance by a signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At the block nobody holds the token: it was never initialized and the supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xd6ff705dcc6100c6785adb4e93c824be308fb21a#code) accepts only a signature that ECDSA-recovers to the owner.
- [approve](https://etherscan.io/address/0xd6ff705dcc6100c6785adb4e93c824be308fb21a#code) sets the same allowance by a direct call; the supply is zero at the block, so nobody holds any yet.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, hashes the typed data with the token's EIP-712 domain, recovers the signer with ECDSA.recover (ecrecover) and reverts unless the signer equals the owner argument; it never asks an owner that has code through ERC-1271. Under EIP-8151, ecrecover returns nothing when the recovered account holds real code, so an owner whose account takes real code cannot pass permit; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol, line 143) takes the owner from the caller, so only the signed path is lost; the token's own functions take no signature, and the inherited permit is the only signature check in the verified source. State at block 26,438,999: initialize (BronToken.sol, line 36) takes one external call with no access check and was never called - the name is empty, the supply is zero and the administrator address is unset - so no holder and no allowance exists yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: permit has none (lines 47-70).
- Ruled out: A loss of funds: approve, transfer and the lock functions need no signature, and the contract holds nothing at the block.
- Ruled out: The signed path is closed for good: it is not - the initializer is callable and permit is live code; only holders are missing.
- Ruled out: An implementation or clone: the code has no delegatecall and no proxies point here, so no other address would serve holders.
- Ruled out: Use today: the study's tables show no transaction called the token in the 90 days to the block, and the supply is zero, so the notice waits for holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
