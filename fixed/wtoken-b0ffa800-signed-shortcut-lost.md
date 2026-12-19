---
id: wtoken-b0ffa800-signed-shortcut-lost
format: 2
title: W token holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code; approve and delegate still work by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  name: WToken
  project: wormhole
  code: verified
  code_url: https://etherscan.io/address/0x344518934533ec82b49ea533b196dce5cfa64411#code
  proxy_of: '0x344518934533ec82b49ea533b196dce5cfa64411'
  copies: 1
  upgradeable: 'yes'
  admin: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
value:
  usd: 5
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly; permit and delegateBySig
  refuse them.
evidence_level: source
checks:
- id: token-name
  call: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  fn: name()(string)
  is: Wormhole Token
  says: the token at this address is named Wormhole Token on chain
  for:
  - project
  - what
- id: supply
  call: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  fn: totalSupply()(uint256)
  is: '1067437278798166310000000000'
  says: 'the token is in use: about 1.067 billion W exist'
  for:
  - notes
- id: permit-recover
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: permit approves only if the recovered signer is the owner
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-5/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: deleg-recover
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deleg-apply
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
- id: approve
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x344518934533ec82b49ea533b196dce5cfa64411'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: address account = _msgSender();
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b0ffa800, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The Wormhole W token proxy runs WToken 0x3445...:
    permit and delegateBySig go through OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero, with
    no ERC-1271 path, while approve and delegate act for the caller directly. It breaks only if a holder moves its
    own account to code, so the old LOW becomes an INFORMATIONAL migration notice. project wormhole rests on the
    on-chain name() call; whose stays empty. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit and delegateBySig recover via ECDSA.recover\u2192ecrecover (ERC20PermitUpgradeable.sol:66, VotesUpgradeable.sol:176) while approve/delegate act for msg.sender; all checks ok"
  claims: "9c833fa61816e1d0b9000f4634e4c21b02f0e4b242ef139f5e87dc9409adce99"
related: []
---

## What happens

The Wormhole token lets a holder approve a spender by a signed permit and delegate votes by signature, both checked with ECDSA. A holder whose account takes real code loses both; direct approve and delegate calls still work, and an EIP-7702 delegation keeps signing.

## Evidence

- [permit](https://etherscan.io/address/0x344518934533ec82b49ea533b196dce5cfa64411#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- [delegateBySig](https://etherscan.io/address/0x344518934533ec82b49ea533b196dce5cfa64411#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to WToken (OpenZeppelin 5 upgradeable ERC20Permit, ERC20Votes). permit (ERC20PermitUpgradeable lines 49-72) recovers the EIP-712 signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 142) and reverts on a zero result, and requires signer == owner before _approve. delegateBySig (VotesUpgradeable lines 165-184) recovers the signer, consumes its nonce and delegates its votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert for such a holder. approve (ERC20Upgradeable line 155) and delegate (VotesUpgradeable line 157) act for msg.sender with no signature. Total supply at the block is about 1.067 billion W.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature call anywhere in the implementation's source; only ECDSA.recover.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover, which forwards the gas available; nothing breaks with nobody migrating.
- Ruled out: unused implementation: this address is the proxy users call; it is initialized (name Wormhole Token, total supply 1.067e27) and its implementation slot points at 0x3445...4411.
- Ruled out: rechecked later: a permit or delegation signature is used once, when submitted; no other party holds it for a later on-chain check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
