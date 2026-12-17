---
id: brc-erc20-6df49a27-signed-shortcut-lost
format: 2
title: CBRL holders whose accounts take real code lose permit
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
  address: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  name: BRC_ERC20
  code: verified
  code_url: https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code
  proxy_of: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  copies: 2
  family: b2476b2807a8b3893e0e3fad26dd52d1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aacf1e66b727554dfab4622902f0ad7e82d6db18'
  says: the proxy runs the BRC_ERC20 implementation 0xaacf1e66b727554dfab4622902f0ad7e82d6db18
  for:
  - evidence-3
  - proxy_of
  - what
- id: symbol
  call: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  fn: symbol()(string)
  is: CBRL
  says: the token's symbol is CBRL
  for:
  - evidence-3
  - what
- id: supply
  call: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  fn: totalSupply()(uint256)
  is: 27109543000000000000
  says: 'the token has a supply of 27.109543 CBRL at 18 decimals: it is in use here'
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  fn: decimals()(uint8)
  is: 18
  says: the token reports 18 decimals
  for:
  - evidence-3
  - what
- id: zero-bal
  call: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address holds none of the supply
  for:
  - notes
- id: permit-fn
  selector: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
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
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - notes
- id: ecrecover
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: ecdsa-throw
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: a zero recovery makes the call revert
  for:
  - action
  - justification
  - what
- id: approve-body
  source: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  has: 630b135d3f60e11b
  absent: true
  says: the code holds no compiled ERC-1271 selector check
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: permit is reachable and rejects a signature that does not recover the holder
  for:
  - notes
- id: approve-live
  call: '0x6df49a278d899e71a811a97bdeafd07890cafc57'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a direct approve call succeeds without a signature
  for:
  - evidence-2
- id: impl-supply
  call: '0xaacf1e66b727554dfab4622902f0ad7e82d6db18'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation address holds no token supply of its own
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
- who: r-6df49a27, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CBRL at 0x6df49a27 is an ERC-1967 proxy running BRC_ERC20 implementation 0xaacf1e66: permit recovers
    the signer with ECDSA/ecrecover and requires it to equal the owner argument, with no ERC-1271 selector, beside
    direct approve that sets the caller''s own allowance; there is no pause. A holder whose account takes real code
    loses permit only; approve stays and an EIP-7702 delegation keeps permit. At the block supply is 27.109543 CBRL,
    18 decimals, and the token is in use. Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1967 proxy running BRC_ERC20: permit recovers with ECDSA/ecrecover and requires it to equal the owner, no ERC-1271, beside direct approve; supply 27.109543 CBRL at the block."
  claims: "1286630284324f20b10fcfc32af17469fd33c5cd8ebd560d6c46cc6beea824c9"
related: []
---

## What happens

The CBRL token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use at the block, with a supply of 27.109543 CBRL.

## Evidence

- [permit](https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xaacf1e66b727554dfab4622902f0ad7e82d6db18#code) sets the caller's own allowance without a signature.
- [The token](https://etherscan.io/address/0x6df49a278d899e71a811a97bdeafd07890cafc57#code) is in use at the block: symbol CBRL, totalSupply 27.109543, and its implementation slot holds the verified BRC_ERC20 code.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy: the implementation slot holds 0xaacf1e66b727554dfab4622902f0ad7e82d6db18 (BRC_ERC20, verified), and calls delegate to it. permit (ERC20PermitUpgradeable.sol, line 49) checks the deadline, hashes the Permit struct with the holder's nonce, recovers the signer with ECDSA.recover (line 66; ECDSA.sol line 142 calls the ecrecover precompile), requires the recovered address to equal the holder named in the call (line 67), then sets the allowance (line 71). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so the recovery is zero and ECDSA.recover reverts (ECDSA.sol lines 166-167); an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 155-159) sets the caller's own allowance with no signature, so the same act stays open. Nothing in the code asks the holder's account: neither ERC-1271 selector is present. The token is in use at the block: symbol CBRL, totalSupply 27.109543 (18 decimals), and a permit call with a wrong signature reaches the signer check and reverts ERC2612InvalidSigner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) nor the compiled selector check appears in the implementation's runtime code, and permit's source has no such branch.
- Ruled out: another signed function left out of this card: no function in the verified source recovers a signature except permit and the ECDSA library it calls.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a gate on permit at the block: the token has no pause or blacklist, and a permit call with a wrong signature reaches the signer check and reverts ERC2612InvalidSigner, so the path is live.
- Ruled out: an unused or retired token: the proxy holds a supply of 27.109543 CBRL (18 decimals) at the block, the zero address holds none of it, and symbol and name are set; the implementation 0xaacf1e66b727554dfab4622902f0ad7e82d6db18 is not used on its own.
- Ruled out: a card for the implementation rather than the proxy: this row's address is the ERC-1967 proxy that runs the implementation and holds the token state, so the card is this proxy's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
