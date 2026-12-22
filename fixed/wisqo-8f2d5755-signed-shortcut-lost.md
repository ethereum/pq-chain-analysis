---
id: wisqo-8f2d5755-signed-shortcut-lost
format: 2
title: WISQO holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: approve and delegate by direct call still work, and no WSQ exists
  at the block.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  name: WISQO
  code: verified
  code_url: https://etherscan.io/address/0x8f2d57550be166ba2583d0d81d99b47463687fb5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6159dc10cfbe1abbf9ad4df1b8797fe434a510e9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct call, not by signature, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 143
  - 160
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates the signer's votes
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 123
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes with no signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token's code does not carry the ERC-1271 selector
  for:
  - what
- id: supply
  call: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  fn: totalSupply()(uint256)
  is: 0
  says: no WSQ exists at the block
  for:
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  file: WISQO.sol
  lines:
  - 63
  - 75
  has: require(msg.sender == address(lzEndpoint), "Invalid Endpoint");
  says: lzReceive mints only when the stored endpoint calls it
  for:
  - notes
- id: endpoint
  call: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  fn: lzEndpoint()(address)
  is: '0x1a44076050125825900e5868E93A7e5Dee472428'
  says: the stored endpoint address
  for:
  - notes
- id: endpoint-code
  code: '0x1a44076050125825900e5868e93a7e5dee472428'
  is: empty
  says: the stored endpoint address holds no code at the block
  for:
  - notes
- id: owner
  call: '0x8f2d57550be166ba2583d0d81d99b47463687fb5'
  fn: owner()(address)
  is: '0x6159DC10cFBe1abbF9ad4DF1B8797Fe434A510e9'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x6159dc10cfbe1abbf9ad4df1b8797fe434a510e9'
  is: 8
  says: the owner account has sent 8 transactions
  for:
  - notes
- id: endpoint-nonce
  nonce: '0x1a44076050125825900e5868e93a7e5dee472428'
  is: 0
  says: the stored endpoint address has sent nothing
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
- who: r-8f2d5755, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WISQO (WSQ): permit and delegateBySig accept only the holder''s ECDSA signature (no ERC-1271);
    approve and delegate stay open. Supply 0, but lzReceive from the stored endpoint (no code, presumed live) can
    mint again, so dormant, not closed. LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "f724fe3195b42b1038d69df63707e2eadb5adef7f987227e466e441661d80e24"
related: []
---

## What happens

WISQO lets a holder approve a spender or delegate votes by an ECDSA signature, or by calling approve or delegate itself. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. No WSQ exists at the block: its supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x8f2d57550be166ba2583d0d81d99b47463687fb5#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- [totalSupply](https://etherscan.io/address/0x8f2d57550be166ba2583d0d81d99b47463687fb5#readContract) returns 0 at the block.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-64) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals the owner, then sets the allowance. delegateBySig (Votes.sol, lines 143-161) recovers the signer the same way, consumes its nonce and delegates the signer's votes. approve (ERC20.sol, line 120) and delegate (Votes.sol, line 135) do the same acts for msg.sender with no signature. There is no pause, role or other guard on either signed path. At the block totalSupply is 0. New tokens come only from lzReceive (WISQO.sol, lines 63-77), which mints only when called by the stored lzEndpoint; lzEndpoint is set in the constructor with no setter, and that address holds no code and has nonce 0 at the block. The owner is an account with nonce 8 and no code; it can set trusted remotes and sweep other tokens, nothing that changes the signature check. No proxy and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and permit and delegateBySig call ECDSA.recover only.
- Ruled out: a fixed gas amount: the recovery uses the ecrecover precompile through Solidity's built-in, which forwards the available gas; no constant gas appears on the path.
- Ruled out: a signature another party holds and acts on later: permit and delegateBySig act at once, and the holder can change the allowance or delegate by direct call, so this is a notice.
- Ruled out: path closed for good: the signed paths still run; supply is zero, but lzReceive could mint if the stored endpoint address ever calls it, which the chain cannot rule out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
