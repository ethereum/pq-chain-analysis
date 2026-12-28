---
id: peertokenwithnamechange-677b0bbf-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop, for holders who move to real code; direct calls stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  name: PeerTokenWithNameChange
  code: verified
  code_url: https://etherscan.io/address/0x677b0bbff327833f1e44f1b5338f60f98abbc569#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce178188095c35676407b43208a05e9d5c4a8bc9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve and delegate directly, not sign permits, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  fn: name()(string)
  is: Wrapped CTC on Eth v0
  says: the token's name at the block
  for:
  - what
- id: permit
  source: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permitcmp
  source: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 64
  has: if (signer != owner) {
  says: permit approves only when the recovered signer is the owner
  for:
  - evidence-1
- id: dbs
  source: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: delegate
  source: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: minter
  call: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  fn: minter()(address)
  is: '0x7116676aabfBD111F9047d63b19aC87CB94f1283'
  says: the minter at the block
  for:
  - what
- id: mintercode
  code: '0x7116676aabfbd111f9047d63b19ac87cb94f1283'
  is: contract
  says: the minter is a contract
  for:
  - what
- id: mintfn
  source: '0x677b0bbff327833f1e44f1b5338f60f98abbc569'
  file: contracts/PeerToken.sol
  lines:
  - 31
  - 33
  has: _mint(_account, _amount);
  says: the minter can mint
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
- who: r-677b0bbf, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PeerTokenWithNameChange (Wrapped CTC on Eth v0). permit and delegateBySig take only the holder''s
    ECDSA signature; approve and delegate stay open. PQ-19, INFORMATIONAL. No supply at the block, but its minter
    can still mint. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate are direct; supply 0 read at the block, the minter can still mint."
  claims: "b8314251214767031b32ae5404988b849707ed7e5719148570f6f1a9db46f7cd"
related: []
---

## What happens

This token lets holders approve spenders and delegate votes by an ECDSA signature or by a direct call. A holder whose account takes real code loses the signed paths and keeps the direct calls; an EIP-7702 delegation keeps working. No tokens exist at this block; its minter can still mint.

## Evidence

- [permit](https://etherscan.io/address/0x677b0bbff327833f1e44f1b5338f60f98abbc569#code) recovers the signer with ECDSA and requires it to be the owner.
- [delegateBySig](https://etherscan.io/address/0x677b0bbff327833f1e44f1b5338f60f98abbc569#code) delegates the votes of whichever address the signature recovers.
- [approve and delegate](https://etherscan.io/address/0x677b0bbff327833f1e44f1b5338f60f98abbc569#code) do the same acts for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 59) and reverts unless it equals owner (line 60), then approves. delegateBySig (Votes.sol, lines 143-162) recovers the signer and delegates that signer's votes. Under EIP-8151 the recovery returns nothing for an account with real code, so both signed paths fail for such a holder. approve (ERC20.sol, lines 120-124) and delegate (Votes.sol, lines 135-138) act for msg.sender with no signature, so the holder keeps both acts. Under the amended text a holder's wallet can vouch for its own signature in the transaction that uses it. At the block totalSupply is 0; minter is a contract (an EIP-1967 proxy) that can mint, and the owner, an account with no code, can replace it with setMinter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit and delegateBySig have none, and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through the compiler's ecrecover, which forwards all gas.
- Ruled out: a rechecked signature: a permit or delegation acts at once; nobody holds a signature that the contract checks later.
- Ruled out: a locked balance: the token holds no ETH and no listed token, and its supply is zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
