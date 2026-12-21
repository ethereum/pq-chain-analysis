---
id: wazabitoken-eb4cb9e6-signed-shortcut-lost
format: 2
title: EthDream permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  name: WazabiToken
  code: verified
  code_url: https://etherscan.io/address/0xeb4cb9e639374743eeae7e719440c4a2ad656a55#code
  copies: 5
  family: 0f9102258b6284005ad81253414dc9e9
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to approve spenders directly; permit stops working for them.
evidence_level: source
checks:
- id: token-inherits
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: project/contracts/WazabiToken.sol
  line: 14
  has: contract WazabiToken is ERC20, ERC20Permit {
  says: the token is OpenZeppelin ERC20 with ERC20Permit
  for:
  - what
- id: permit-guards
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 51
  - 55
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the recovery are the deadline and the owner's nonce
  for:
  - notes
- id: permit-recover
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: zero-recovery
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - action
  - what
- id: zero-revert
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - action
  - what
- id: approve
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed token has permit
  for:
  - what
- id: name
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: name()(string)
  is: EthDream
  says: the token is named EthDream
  for:
  - what
- id: symbol
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: symbol()(string)
  is: TESTET
  says: the token's symbol is TESTET
  for:
  - what
- id: decimals
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: decimals()(uint8)
  is: '9'
  says: the token has 9 decimals
  for:
  - notes
- id: supply
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: totalSupply()(uint256)
  is: '1000000000000000000'
  says: 1,000,000,000 tokens exist (9 decimals)
  for:
  - what
  - whose
- id: creator-fn
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: creator()(address)
  is: '0x88a74f73c98545105c0cc638551a16c20266f614'
  says: the token was deployed by the launch factory 0x88a7...f614
  for:
  - what
- id: bal-factory
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0x88a74f73c98545105c0cc638551a16c20266f614'
  is: '1000000000000000000'
  says: the factory holds the whole supply
  for:
  - what
  - whose
- id: minted
  call: '0x88a74f73c98545105c0cc638551a16c20266f614'
  fn: mintedTokens(address)(address,uint256,uint8,bool)
  args:
  - '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  is:
  - '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  - '1000000000000000000'
  - '9'
  - 'false'
  says: the factory records 0xc8df...e59f as the token's creator and its pool as not launched
  for:
  - what
  - whose
- id: factory-owner
  call: '0x88a74f73c98545105c0cc638551a16c20266f614'
  fn: owner()(address)
  is: '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  says: the token's creator also owns the factory
  for:
  - whose
- id: creator-code
  code: '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  is: empty
  says: the token's creator has no code
  for:
  - notes
- id: creator-nonce-before
  nonce: '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  is: 79
  at: 25492886
  says: the creator had sent 79 transactions before block 25,492,887
  for:
  - notes
- id: creator-nonce-at
  nonce: '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  is: 80
  at: 25492887
  says: the creator sent its 80th transaction in block 25,492,887
  for:
  - notes
- id: creator-nonce-now
  nonce: '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  is: 80
  says: the creator has sent nothing since block 25,492,887
  for:
  - notes
- id: code-before
  code: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  is: empty
  at: 24633814
  says: the token did not exist before block 24,633,815
  for:
  - notes
- id: code-at
  code: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  is: contract
  at: 24633815
  says: the token exists from block 24,633,815
  for:
  - notes
- id: mint-tx
  tx: '0x965a28f45ea56a527ecc51e4a1160fca654d58ea1ebb7cabb3d97a816dd8521c'
  to: '0x88a74f73c98545105c0cc638551a16c20266f614'
  ok: true
  says: the creator's mintToken call to the factory deployed the token
  for:
  - notes
- id: mint-log
  logs: '0x88a74f73c98545105c0cc638551a16c20266f614'
  topic: '0xb2f5b1c895b3cca4ab3e0e5f754da7a779fe951b1dbc384d47877f4ebee3d317'
  from: 24633815
  to: 24633815
  count: 1
  has: eb4cb9e639374743eeae7e719440c4a2ad656a55
  says: the factory's TokenMinted event for this token, from creator 0xc8df...e59f, is in block 24,633,815
  for:
  - notes
- id: sel-launch
  selector: '0x88a74f73c98545105c0cc638551a16c20266f614'
  fn: createAndLockLP(address,uint8,uint256)
  says: the deployed factory has createAndLockLP
  for:
  - notes
- id: sel-single-absent
  selector: '0x88a74f73c98545105c0cc638551a16c20266f614'
  fn: createSingleSidedLP(address,uint8,uint256)
  absent: true
  says: the deployed factory lacks createSingleSidedLP, so it is another build than the bundled source
  for:
  - notes
- id: launch-guard
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: project/contracts/WazabiV3LaunchFactory.sol
  lines:
  - 364
  - 367
  has: require(minted.creator == msg.sender, "Not token creator");
  says: in the bundled factory source createAndLockLP runs only for the recorded creator and only once
  for:
  - notes
- id: launch-out
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: project/contracts/WazabiV3LaunchFactory.sol
  lines:
  - 446
  - 448
  has: IERC20(token).safeTransfer(msg.sender, tokenBalance);
  says: in the bundled factory source createAndLockLP sends the leftover tokens to the creator
  for:
  - notes
- id: nonce-factory
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: nonces(address)(uint256)
  args:
  - '0x88a74f73c98545105c0cc638551a16c20266f614'
  is: '0'
  says: no permit has been accepted for the factory
  for:
  - notes
- id: nonce-creator
  call: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  fn: nonces(address)(uint256)
  args:
  - '0xc8dfe56d81aa8ea847bd5d3eed9d110dec92e59f'
  is: '0'
  says: no permit has been accepted for the creator
  for:
  - notes
- id: ecrecover-call
  source: '0xeb4cb9e639374743eeae7e719440c4a2ad656a55'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with no gas amount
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
- who: r-eb4cb9e6, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthDream (TESTET) WazabiToken: permit is OZ 5.4 ECDSA only; approve stays open. Dormant: the
    factory 0x88a7 holds the whole supply and the launch was never used, but the creator (live EOA, also the factory
    owner) can still launch with createAndLockLP and some ETH (a simulated launch succeeds; from others it reverts).
    Not a retired copy. whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified ERC20Permit and approve establish PQ-19; permit has no pause or launch gate, pinned reads support the supply and factory claims, and no duplicate is filed."
  claims: "9be8ea4f37456efa0174eeacdb4f30e086b2c4a27b202ae65259d7fd08058040"
related: []
---

## What happens

The EthDream (TESTET) token lets holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its launch factory still holds the whole supply, and its pool is not launched.

## Evidence

- [permit](https://etherscan.io/address/0xeb4cb9e639374743eeae7e719440c4a2ad656a55#code) sets an allowance only when ECDSA recovery returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

WazabiToken is a plain ERC-20 with OpenZeppelin 5.4.0 ERC20Permit. permit checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal the owner named in the call before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover reports a zero recovery as InvalidSignature and recover reverts with ECDSAInvalidSignature(). There is no ERC-1271 branch. approve sets the caller's allowance with no signature, so the act stays open by a direct call. permit has no pause; its only guards are the deadline and the nonce. At the block the factory that deployed the token (its creator()) holds all 1,000,000,000 tokens (9 decimals), and the factory's mintedTokens record names 0xc8df...e59f as the token's creator with the pool not launched (lpInitialized false). That creator also owns the factory and is an account without code; it has sent nothing since block 25,492,887. The token was deployed at block 24,633,815 by the factory's mintToken call. The factory's bytecode has createAndLockLP(address,uint8,uint256), which in this token's verified source bundle runs only for the recorded creator, once, and sends it the leftover tokens; the deployed factory is another build, since it lacks createSingleSidedLP. Nobody has had a permit accepted for the factory or the creator.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (ERC20Permit lines 59-62).
- Ruled out: a rated issue: the recovery calls ecrecover with no gas amount in the source (ECDSA line 148), and nobody holds a permit the token checks later; nothing breaks with nobody migrating.
- Ruled out: a proxy or implementation: the token is a standalone contract deployed by the factory, not behind a proxy.
- Ruled out: a closed path: permit has no pause or switch; only the deadline and the per-owner nonce guard it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
