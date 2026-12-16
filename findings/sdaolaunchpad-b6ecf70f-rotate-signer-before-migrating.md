---
id: sdaolaunchpad-b6ecf70f-rotate-signer-before-migrating
format: 2
title: Launchpad deposits stop if the whitelist signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the key holder's account takes real code; the owner can install a fresh key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  name: SDAOLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0xb6ecf70f4555627ec8fc615b17a1ef624140793f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Call setSigner with a fresh key before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: contracts/WhitelistedPoolVerifier.sol
  lines:
  - 17
  - 22
  has: .recover(_signature) == _signer;
  says: the whitelist check recovers each signature with ECDSA and compares the address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: whitelist-gate
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: contracts/SDAOLaunchpad.sol
  line: 259
  has: require(isValidSignature(_salt, _pid, _to, _signature), "ERR_WHITELIST");
  says: a deposit only proceeds when the whitelist signature matches the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-write
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: contracts/WhitelistedPoolVerifier.sol
  lines:
  - 24
  - 27
  has: _signer = _newSigner;
  says: the internal setter that writes the stored signer; neither contract's source holds another write to it
  for:
  - what
- id: set-signer
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 162
  - 165
  has: function setSigner(address signer) external onlyOwner{
  says: the owner can replace the stored signer with any non-zero address
  for:
  - action
  - justification
  - what
- id: get-signer
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: getSigner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the stored whitelist signer at the block
  for:
  - action
- id: owner
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: owner()(address)
  is: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  says: the owner that can call setSigner is the same address as the stored signer
  for:
  - action
  - justification
  - what
- id: owner-check
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: Ownable.sol
  lines:
  - 50
  - 52
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: ownership is a check on the caller's address, not on its code or a signature
  for:
  - notes
- id: signer-account
  code: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - notes
- id: signer-live
  nonce: '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  is: 4568
  says: the signer's account has sent 4,568 transactions; a live key
  for:
  - notes
- id: nropools
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: nrOfPools()(uint256)
  is: 11
  says: the launchpad holds eleven pools
  for:
  - what
- id: pool-0
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 0
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 0 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-1
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 1
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 1 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-2
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 2
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 2 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-3
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 3
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 3 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-4
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 4
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 4 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-5
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 5
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 5 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-6
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 6
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 6 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-7
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 7
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 7 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-8
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 8
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 8 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-9
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 9
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 9 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: pool-10
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: depositFor(uint256,uint256,address,string,bytes)
  args:
  - 10
  - 1
  - '0xcd231d4ba7b15a4722ac057419d9cd7689e7b8db'
  - x
  - '0x00'
  reverts_with: ERR_AFTER_DEPOSITS_END
  says: 'deposits into pool 10 revert at the block: its deposit window is closed'
  for:
  - evidence-2
  - what
- id: newest-pool
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: poolInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256,uint256,uint256)
  args:
  - 10
  is:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 210018803728
  - 0
  - 5000000000
  - 1678881600
  - 1678967999
  - 15000
  - 1678968000
  - 1686916800
  - 1742126400
  - true
  - 210019520428
  - 2000
  - 12827957776765
  says: 'the newest pool at the block: its deposit window ended on 2023-03-16 and its deposits are marked collected'
  for:
  - what
- id: claim-nosig
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: contracts/SDAOLaunchpad.sol
  lines:
  - 276
  - 291
  has: IERC20(launchToken).safeTransfer(_to, claimable);
  says: a claim pays launch tokens from the caller's entitlement with no signature on the path
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: reserved
  call: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  fn: reservedLaunchTokens()(uint256)
  is: 7782285442135
  says: launch tokens still reserved for users' unclaimed claims at the block
  for:
  - evidence-3
  - whose
- id: launch-bal
  call: '0x02c3296c6eb50249f290ae596f2be9454bffadab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  is: 7782333222191
  says: the launch token balance of the launchpad at the block
  for:
  - evidence-3
  - whose
- id: token-symbol
  call: '0x02c3296c6eb50249f290ae596f2be9454bffadab'
  fn: symbol()(string)
  is: RJV
  says: the symbol of the token the launchpad distributes
  for:
  - evidence-3
- id: tx-deposit
  tx: '0x88dfb565a6f703a34565363ebec33630950a50a342b467113143a2c32bcd075c'
  to: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  ok: true
  says: a real deposit went through the whitelist check while the pools were open
  for:
  - evidence-2
- id: tx-claim
  tx: '0x23681c5a58b59528db469ab5eff9e9e834594cd3bbb0fd1450b272edfc61284c'
  to: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  ok: true
  says: a user claimed launch tokens after every pool had closed
  for:
  - evidence-3
- id: recovery-call
  source: '0xb6ecf70f4555627ec8fc615b17a1ef624140793f'
  file: ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the library's plain call to the precompile, with no gas amount fixed at the call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6ecf70f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SDAOLaunchpad for Rejuve Token (verified source): each pool deposit is gated on a whitelist signature
    recovered with plain ECDSA (depositFor line 259) and compared straight against the single stored signer (slot
    0, no ERC-1271 ask), replaceable only by the owner''s setSigner — getSigner() and owner() are the same live
    codeless EOA. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant but reopenable — all eleven pools
    reject deposits at the block (ERR_AFTER_DEPOSITS_END; the newest window ended 2023-03-16, every pool collected),
    but the owner can createPool at any time, which puts the whitelist check back on the deposit path, and setSigner
    stays callable from an account already holding code since ownership is a msg.sender check; claims and the ~7.78M
    unclaimed RJV (6 decimals) need no signature, so nothing locks. The scan''s 1,262 recoveries date from the deposit
    era. No ERC-1271 selector, no fixed gas, no replay for this family. project and label left empty (the team is
    not established anywhere). Author and refuter agree (10 re-run checks; the refuter resolved the bit-shifted
    revert strings and confirmed both cited transactions'' selectors); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settled: source shows the stored-signer whitelist gate with owner-only setSigner, node re-reads confirm signer=owner live EOA, 11 closed pools, signature-free claims."
  claims: "924725cf457ff0da5b11f73c8d410615cbce80ceb83f19727bb6e335472e8e55"
related: []
---

## What happens

Deposits need a whitelist signature from one stored key, replaceable only by the owner. Its eleven pools stopped taking deposits long ago; claims pay out with no signature. If that key's account takes real code, deposits fail until the owner installs a fresh key; a 7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0xb6ecf70f4555627ec8fc615b17a1ef624140793f#code) recovers each whitelist signature with ECDSA and compares the address with the stored signer; deposits revert on a mismatch.
- [A deposit](https://etherscan.io/tx/0x88dfb565a6f703a34565363ebec33630950a50a342b467113143a2c32bcd075c) went through this check while the pools were open; at the block every pool's deposits revert as closed.
- [A claim](https://etherscan.io/tx/0x23681c5a58b59528db469ab5eff9e9e834594cd3bbb0fd1450b272edfc61284c) paid out with no signature; the launchpad still holds about 7.78 million RJV reserved for unclaimed claims.

## Reviewer notes

### Mechanism

The base contract (WhitelistedPoolVerifier, 33 lines) keeps one private signer address. The launchpad's constructor sets it to the deployer; setSigner (onlyOwner, non-zero) replaces it, and a read of both files finds no other write. Every deposit goes through depositFor, which requires isValidSignature: it hashes the salt, this address, the pool id and the beneficiary, recovers the hash with the ECDSA library (a plain call to the precompile, no gas fixed at the call) and compares the recovered address with the stored signer; a mismatch, or a recovery that returns nothing under EIP-8151 for an account with real code, reverts the deposit with ERR_WHITELIST. An account holding a 7702 delegation still recovers, so only real code on the signer's account breaks the path. Claims (claim, claimAll) pay vested launch tokens with no signature, so the tokens still reserved for users do not depend on the key. At block 26,438,999 the stored signer and the owner are the same address, an EOA with 4,568 transactions; ownership is a check on the caller's address, so this account can install a fresh key even after taking code, but the whitelist is broken until it does. All eleven pools' deposit windows closed in March 2023 (the newest ended 2023-03-16) and each pool is marked collected; the owner can create a new pool at any time, which would put the whitelist check back on the deposit path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the recovered address is compared directly with the stored signer; the signer's own contract is never asked.
- Ruled out: a fixed gas amount at the recovery: the library's recovery is a plain call to the precompile; no gas constant appears in the verified source of either contract, and the study's scan found none.
- Ruled out: the path closed for good: every pool rejects deposits at the block, but the owner (a live address) can create a new pool and install a fresh key.
- Ruled out: the key left unset or already code: the stored signer is a non-zero address whose account holds no code at the block.
- Ruled out: another user of the key: pool setup, collection and sweeps are owner-only calls and claims take none; the launchpad's latest transactions are claims.
- Ruled out: a replay of a real deposit under the change: none is listed for this family; the notice rests on the verified source, so the evidence level stays source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
