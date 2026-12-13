---
id: tokenerc20-b961b90c-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by taking real code; approve and delegate by direct
  call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  name: TokenERC20
  code: verified
  code_url: https://etherscan.io/address/0xb4196f787cc021ee1a481337eb5ecbc24dc936c4#code
  proxy_of: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  copies: 179
  family: 2324a018f31c7edb0f88fbda09bf6355
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  directly.
evidence_level: source
checks:
- id: permit-guard
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit checks a deadline and consumes the owner's nonce
  for:
  - what
- id: permit-recover
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of its EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the allowance's owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: after the check, permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 169
  - 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile and an empty answer is refused
  for:
  - evidence-1
  - what
- id: bysig-guard
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 147
  - 154
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig checks an expiry and then the signer's nonce
  for:
  - what
- id: bysig-recover
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 153
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer of its EIP-712 digest with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-delegate
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 155
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-direct
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 133
  has: _delegate(_msgSender(), delegatee);
  says: delegate is a direct call that needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-inner
  source: '0xb4196f787cc021ee1a481337eb5ecbc24dc936c4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 320
  - 323
  has: _allowances[owner][spender] = amount;
  says: _approve checks only non-zero addresses and runs no pause or transfer hook
  for:
  - what
- id: symbol
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: symbol()(string)
  is: DOMAIN
  says: the clone was initialized and answers with its own symbol DOMAIN
  for:
  - what
- id: supply
  call: '0xb961b90c4e1f3717eecc04625efd2136f6c62adf'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: the token has a supply above zero at this address, so holders exist
  for:
  - what
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b961b90c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A thirdweb TokenERC20 clone with a supply: permit and delegateBySig use ecrecover only, beside
    approve and delegate for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig use ecrecover only (permit-recover, permit-match, bysig-recover); approve and delegate act for the caller (approve-direct, delegate-direct)"
  claims: "bc4cb121d7f0e17182bf0f58fa352d1ab2e0e392f1143ed8cfba31d7f7c610fc"
related: []
---

## What happens

This token lets a holder approve a spender or delegate votes with an ECDSA signature, or by direct calls. The signed ways check only a deadline and a nonce, and the token has a supply at the block. A holder whose account takes real code loses them; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xb4196f787cc021ee1a481337eb5ecbc24dc936c4#code) recovers the signer with ecrecover and requires it to equal the owner; nothing asks the owner's account.
- [delegateBySig](https://etherscan.io/address/0xb4196f787cc021ee1a481337eb5ecbc24dc936c4#code) recovers the signer and delegates that signer's votes; delegate does the same for the caller.
- [approve](https://etherscan.io/address/0xb4196f787cc021ee1a481337eb5ecbc24dc936c4#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20PermitUpgradeable.sol, lines 47-66) checks the deadline (line 56), hashes the EIP-2612 struct with the owner's nonce (line 58), recovers the signer with ECDSAUpgradeable.recover (line 62), requires it to equal the owner (line 63) and sets the allowance (line 65). recover calls the ecrecover precompile (ECDSAUpgradeable.sol, line 169) and refuses a zero answer. delegateBySig (ERC20VotesUpgradeable.sol, lines 139-156) checks the expiry (line 147), recovers the signer (lines 148-153), consumes its nonce (line 154) and delegates its votes (line 155); delegate (lines 132-133) does the same for the caller. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's allowance through _approve (lines 315-325), which checks only non-zero addresses. This address is a 45-byte EIP-1167 clone of the thirdweb TokenERC20 implementation 0xb4196f787cc021ee1a481337eb5ecbc24dc936c4. Under EIP-8151 the recovery returns nothing for an account with real code; an account with an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 179 addresses run this code.
- Ruled out: an ERC-1271 or account-code path for holders with real code: permit and delegateBySig go straight from the ECDSA recovery to the comparison or the delegation (permit lines 62-63, delegateBySig lines 148-155), with no branch on the signer's code.
- Ruled out: a pause on the signed ways: the pause sits in _beforeTokenTransfer (ERC20PausableUpgradeable.sol, line 38), which token transfers run; _approve (lines 315-325) and _delegate (ERC20VotesUpgradeable.sol, lines 204-212) do not call it, so permit's only guards are its deadline and nonce, delegateBySig's its expiry and nonce.
- Ruled out: the ERC2771 meta-transaction path: _msgSender trusts forwarders set at initialization (ERC2771ContextUpgradeable.sol, lines 26-34) and recovers no signature in this contract.
- Ruled out: mintWithSignature recovers a minter's signed mint request and checks MINTER_ROLE (TokenERC20.sol, lines 162-165); that is a separate issue on this address with its own row, not a holder acting for itself, and is left out of this card.
- Ruled out: a replay: the dossier holds none for this code family, so the card rests on source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
