---
id: afritoken-784001b8-signed-shortcut-lost
format: 2
title: AFRI holders whose accounts take real code lose signed permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's own signed shortcut is lost; approve and delegate stay open as direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  name: AFRIToken
  code: verified
  code_url: https://etherscan.io/address/0x784001b8a5112bc4b201b76707759205bf41ca5a#code
  copies: 3
  family: 5e3eafdaa28a89391883fa87c91129a2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use direct approve and delegate calls once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 65
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the recovered address is the owner
  for:
  - evidence-1
  - what
- id: dbs-ecdsa
  source: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - what
- id: ecrecover
  source: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and has no ERC-1271 branch
  for:
  - what
- id: approve
  source: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 162
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  fn: name()(string)
  is: AFRI Coin
  says: the token's name is AFRI Coin
  for:
  - what
- id: not-paused
  call: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: no-upgrade
  selector: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-proxy
  storage: '0x784001b8a5112bc4b201b76707759205bf41ca5a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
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
- who: r-784001b8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: AFRI Coin permit and delegateBySig ECDSA-only, approve and delegate open; not paused,
    not upgradeable. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: afritoken-784001b8-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "c25b50cbe1932d6ec4500f82e9d2b32b87431be57007340ee25482015cff2c41"
related: []
---

## What happens

AFRI Coin lets a holder approve a spender or delegate votes with an ECDSA signature checked against the holder's address. The token is not paused and cannot be upgraded. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate stay open.

## Evidence

- [permit](https://etherscan.io/address/0x784001b8a5112bc4b201b76707759205bf41ca5a#code) recovers the signer with ECDSA and reverts unless it equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x784001b8a5112bc4b201b76707759205bf41ca5a#code) sets the caller's allowance with no signature; delegate does the same for votes.

## Reviewer notes

### Mechanism

AFRIToken (OpenZeppelin 4.9 ERC20Permit and ERC20Votes) has two signed paths. permit (ERC20Permit.sol lines 49-68) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers with ECDSA.recover (Solidity ecrecover with all remaining gas, ECDSA.sol line 139) and requires the result to equal owner, then calls _approve. delegateBySig (ERC20Votes.sol lines 167-184) checks the expiry, recovers the signer and delegates the signer's votes. Neither has an ERC-1271 branch. Guards on the path: the deadline or expiry, and the nonce; approve and permit do not pass through whenNotPaused or the blacklist, which sit only in _beforeTokenTransfer (AFRIToken.sol lines 308-316). paused() is false at the block. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits and signed delegations revert; approve (ERC20.sol lines 136-140) and delegate (ERC20Votes.sol lines 160-162) do the same act by direct call. The token is not a proxy and has no upgrade function. Its ETH balance and its own AFRI balance are zero; total supply is 1e13 AFRI. Who holds that supply and DEFAULT_ADMIN_ROLE needs logs, so whose is left empty.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: permit and delegateBySig compare the recovered address only (ERC20Permit.sol line 65, ERC20Votes.sol lines 176-183).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all remaining gas (ECDSA.sol line 139).
- Ruled out: a rechecked signature: permit and delegateBySig consume the signature at once and bump the nonce; nothing checks it later.
- Ruled out: a closed path: paused() is false, and pause does not reach approve or permit anyway.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
