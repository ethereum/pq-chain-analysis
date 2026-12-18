---
id: ushtokenpremainnet-347efab9-signed-shortcut-lost
format: 2
title: Test USH token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x347efab93dec0af9b333b8fbbf543c1674cb9c05'
  name: USHTokenPremainnet
  project: manifest-finance
  code: verified
  code_url: https://etherscan.io/address/0x8ae1c35adbd7272e86487f69360158b163459e32#code
  proxy_of: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  copies: 2
  family: 6948b00e8cd5998ffd55250e48c8ce90
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x347efab93dec0af9b333b8fbbf543c1674cb9c05'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008ae1c35adbd7272e86487f69360158b163459e32'
  says: the address is a proxy whose implementation is the USHTokenPremainnet code
  for:
  - notes
- id: symbol
  call: '0x347efab93dec0af9b333b8fbbf543c1674cb9c05'
  fn: symbol()(string)
  is: tXYH
  says: the token's symbol at this address is tXYH
  for:
  - what
- id: supply
  call: '0x347efab93dec0af9b333b8fbbf543c1674cb9c05'
  fn: totalSupply()(uint256)
  is: '1000000011976207961'
  says: the token has a supply at this address, so it is initialized and in use here
  for:
  - what
- id: testnote
  source: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  file: contracts/ush/premainnet/USHTokenPremainnet.sol
  line: 10
  has: Pre-mainnet test version of USH Token
  says: the source calls this code a pre-mainnet test version of the USH token
  for:
  - what
- id: team
  source: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  file: contracts/ush/premainnet/USHTokenPremainnet.sol
  line: 9
  has: '@author Manifest Finance'
  says: the verified source names Manifest Finance as its author
  for:
  - project
- id: permit-fn
  selector: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 175
  has: function permit(
  says: permit is defined here and takes a v, r, s signature
  for:
  - evidence-1
- id: recover
  source: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 206
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  line: 207
  has: recoveredAddress != owner) revert InvalidPermitSignature();
  says: the recovered address must be the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x8ae1c35adbd7272e86487f69360158b163459e32'
  file: contracts/solmate-erc20-upgradeable/SolmateERC20Upgradeable.sol
  lines:
  - 91
  - 93
  has: $.allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: not-paused
  call: '0x347efab93dec0af9b333b8fbbf543c1674cb9c05'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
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
- who: r-347efab91, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Manifest Finance pre-mainnet test token tXYH (proxy): permit is ecrecover only, approve stays open:
    PQ-19 INFORMATIONAL notice; a test-key permit passes at the block. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (SolmateERC20Upgradeable.sol:206-207) needs ecrecover to equal owner, no 1271 selector; approve (91-93) grants the same allowance; no pause guard on either, paused false"
  claims: "34fce72890d2715a260ee1c0d7f059651e3c2370537da5bc6cdc0227ca1c5939"
related: []
---

## What happens

This pre-mainnet test token (tXYH) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8ae1c35adbd7272e86487f69360158b163459e32#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x8ae1c35adbd7272e86487f69360158b163459e32#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to USHTokenPremainnet. permit (SolmateERC20Upgradeable.sol, line 175) checks the deadline, builds the EIP-712 digest with the holder's nonce, rejects high s, recovers the signer with ecrecover (line 206) and requires a nonzero match with the holder (line 207) before setting the allowance. approve (line 91) sets the caller's allowance directly. Neither permit nor approve carries the pause guard, and neither is overridden in the token's own contracts, and paused() is false at the block. No isValidSignature selector is in the implementation code, so an account with real code is never asked. Under EIP-8151 its signature recovers nothing and permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation code.
- Ruled out: unused implementation: this address is the initialized proxy (name Test XYH Token, supply about 1 token); no other proxy of this code was found in the copies table.
- Ruled out: pause closing the path: permit has no whenNotPaused, and paused() is false at the block.
- Ruled out: a fixed gas amount: permit calls ecrecover as a Solidity builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
