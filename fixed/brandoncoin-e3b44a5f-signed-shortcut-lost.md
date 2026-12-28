---
id: brandoncoin-e3b44a5f-signed-shortcut-lost
format: 2
title: BDC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  name: BrandonCoin
  code: verified
  code_url: https://etherscan.io/address/0xe3b44a5fff8df74cda421a76f6a705381461ce42#code
  copies: 2
  family: 5e3aab8a6024b3bc1c82a3354fb804bb
  upgradeable: 'no'
  admin: '0x37a65066ffe39dc8cddd2d1440134c298b3e5935'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.4.0/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  fn: symbol()(string)
  is: BDC
  says: the token's symbol is BDC
  for:
  - what
- id: owner-bal
  call: '0xe3b44a5fff8df74cda421a76f6a705381461ce42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x37a65066ffe39dc8cddd2d1440134c298b3e5935'
  is: 9990000000000000000000000
  says: the owner holds 9,990,000 BDC
  for:
  - notes
- id: owner-7702
  code: '0x37a65066ffe39dc8cddd2d1440134c298b3e5935'
  is: delegation
  says: the owner's account holds an EIP-7702 delegation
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
- who: r-e3b44a5f, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit is ECDSA-only; approve sets the same allowance by a direct call: PQ-19, INFORMATIONAL."
  claims: "1bf04c034ceca4bc90ab0a72a1a5563f5a728b5f60607ffd0c42026fac73452b"
related: []
---

## What happens

The BDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe3b44a5fff8df74cda421a76f6a705381461ce42#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe3b44a5fff8df74cda421a76f6a705381461ce42#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

BrandonCoin is OpenZeppelin 5.4.0 ERC20, ERC20Permit and Ownable with an owner-only mint. permit (ERC20Permit.sol, line 42) checks the deadline (line 51), builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover on line 59, which calls the ecrecover precompile (ECDSA.sol, line 148), and reverts unless the recovered address is the holder (line 60) before setting the allowance. approve (ERC20.sol, line 120) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Under the amended text a holder whose account vouches in the same transaction can use permit again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: the source declares only permit as a function that recovers a signature; mint is owner-only and takes no signature.
- Ruled out: an unused copy or implementation: the address is not a proxy, totalSupply() is 10,000,000 BDC, and the owner holds 9,990,000 BDC at the block; the study's table lists no proxy, delegate or EIP-7702 account running this code and no other copy by the same deployer.
- Ruled out: a rated issue that breaks with nobody migrating: permit forwards all gas to the recovery through Solidity's ecrecover, so no fixed gas amount; the deadline check is the only other guard on the path.
- Ruled out: the owner's own key: the owner account holds an EIP-7702 delegation at the block, which still recovers under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
