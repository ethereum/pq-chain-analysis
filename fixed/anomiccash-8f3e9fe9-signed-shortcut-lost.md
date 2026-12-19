---
id: anomiccash-8f3e9fe9-signed-shortcut-lost
format: 2
title: Anomic Cash holders lose permit once their account takes real code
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
  address: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  name: AnomicCash
  project: anomic-protocol
  code: verified
  code_url: https://etherscan.io/address/0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433#code
  copies: 2
  family: 0c4a506e6112a2b39d7fb6119d9da001
  admin: '0x4a15350ee705049c8957e1915531c95da7e8a34c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell ANC holders to set any allowance they need with approve before moving their account to real code.
evidence_level: source
checks:
- id: inherits
  source: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  file: contracts/AnomicCash.sol
  line: 37
  has: contract AnomicCash is ERC20, ERC20Permit, Ownable, ReentrancyGuard {
  says: this contract is an ERC-20 token that includes the permit extension
  for:
  - what
- id: supply
  call: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: totalSupply()(uint256)
  is: '3000000000000000000000000'
  says: the token has a supply of 3,000,000 ANC at 18 decimals
  for:
  - what
- id: self-balance
  call: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  is: '0'
  says: the contract holds none of its own token, so the whole supply sits elsewhere
  for:
  - what
- id: token-name
  call: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: name()(string)
  is: Anomic Cash
  says: the token's name is Anomic Cash
  for:
  - what
- id: impl-slot
  storage: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: permit-fn
  selector: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: recover
  source: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the permit
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery goes through the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 121
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mixer
  call: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: mixer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the mixer is unset at the block, so the mining claim path is closed
  for:
  - notes
- id: verifier
  call: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  fn: miningVerifier()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the mining proof verifier is unset at the block
  for:
  - notes
- id: project
  source: '0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433'
  file: contracts/AnomicCash.sol
  line: 27
  has: '@author Anomic Protocol'
  says: the verified source names Anomic Protocol as the team behind this token
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8f3e9fe9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Anomic Cash is an ERC-20 token with a 3,000,000 ANC supply that its own address does not hold;
    a holder sets an allowance with an ERC-2612 permit or a direct approve. The permit recovers the signer with
    ECDSA and requires it to equal the holder named in the call, with no ERC-1271 fallback, so a holder whose account
    takes real code loses permit while approve still works: a migration notice, PQ-19, INFORMATIONAL, which replaces
    the study''s LOW because the holder acts first and nothing is locked. The fix is a notice: set allowances with
    approve before moving the account to real code. Corrections I made to the author''s draft: none to its claims;
    the refuter agreed without objection, and I kept its re-run checks as they stand. Ruled out: not a proxy (EIP-1967
    slots empty), not an implementation others run, no other signature recovery in the source (claimMiningReward
    checks a ZK proof and reverts because mixer is unset), no fixed gas on the recovery (STATICCALL 0x01 with GAS).'
- who: "reader-121"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires signer == owner (ERC20Permit.sol 59-60), no ERC-1271 selector is in the code, and approve (ERC20.sol 120) sets the caller's own allowance, so the signed shortcut is lost only by migrating."
  claims: "f0faddfd957017d81659fc9a3a804a6fee8bffc8cb3ebb4f7ebf4b35dc7d069f"
related: []
---

## What happens

Anomic Cash is an ERC-20 token whose whole supply sits at other accounts; a holder sets an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8f3e9fe901ac29c3dca871c4b7c295f71a12c433#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 digest over owner, spender, value, nonce and deadline and recovers the signer with ECDSA.recover (line 59); the recovered address must equal the owner argument (line 60) before _approve sets the allowance. ECDSA.recover calls the ecrecover precompile (ECDSA.sol, line 148) and reverts when that returns nothing, so a permit signed by an account whose address holds real code fails under EIP-8151, while an EIP-7702 delegation still recovers. The code has no ERC-1271 branch. approve (ERC20.sol, line 120) sets the caller's own allowance from msg.sender, with no signature. AnomicCash overrides only nonces; it adds no other signature check. The contract holds no ETH and none of its own ANC: totalSupply is 3,000,000 ANC and every token sits at other accounts. mixer and miningVerifier are unset at the block, so claimMiningReward reverts MixerNotSet (AnomicCash.sol, line 190); it checks a ZK proof, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code, and permit has no code check.
- Ruled out: another signed function left out: the only signature recovery in the verified source is permit's; claimMiningReward takes a ZK proof and reverts MixerNotSet at the block because mixer is unset.
- Ruled out: an unused address: it is not a proxy (the EIP-1967 slots are empty), it is the token itself with a 3,000,000 ANC supply, and the contract holds none of that supply.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): the source calls the ecrecover builtin, which is given all the gas the call forwards, and the dossier holds no replay of a transaction at this address to show a failing one.
- Ruled out: a signature another party holds and the contract checks later: permit is checked in the same call that uses it, so the signer is the only party involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
