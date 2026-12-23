---
id: fidxtokenv1-0-65b800f6-signed-shortcut-lost
format: 2
title: FireDex token holders lose permit and signed delegation if they take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder whose account takes real code; approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65b800f67d19244e705c4335f71139eb4b39ce4a'
  name: FidxTokenV1_0
  code: verified
  code_url: https://etherscan.io/address/0x7907f1fc142261fc97c0831635c279a44c394dc6#code
  proxy_of: '0x7907f1fc142261fc97c0831635c279a44c394dc6'
  copies: 2
  family: 7203b1b94fcec598c457718493015e26
  upgradeable: 'yes'
  admin: '0x6905e4f65568e877d6b1c674bbeb4a48bc91712b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate instead of permit and delegateBySig once their accounts take real
  code.
evidence_level: source
checks:
- id: name
  call: '0x65b800f67d19244e705c4335f71139eb4b39ce4a'
  fn: symbol()(string)
  is: FIDX
  says: the token's symbol is FIDX
  for:
  - what
- id: permit
  source: '0x7907f1fc142261fc97c0831635c279a44c394dc6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x7907f1fc142261fc97c0831635c279a44c394dc6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 176
  - 183
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x7907f1fc142261fc97c0831635c279a44c394dc6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x7907f1fc142261fc97c0831635c279a44c394dc6'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 159
  has: address account = _msgSender();
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x65b800f67d19244e705c4335f71139eb4b39ce4a'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000000'
  says: the total supply is 1e29 base units
  for:
  - what
- id: owner
  call: '0x65b800f67d19244e705c4335f71139eb4b39ce4a'
  fn: owner()(address)
  is: '0x6905e4f65568e877d6b1c674bbeb4a48bc91712b'
  says: the token's owner
  for:
  - what
- id: owner-balance
  call: '0x65b800f67d19244e705c4335f71139eb4b39ce4a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6905e4f65568e877d6b1c674bbeb4a48bc91712b'
  is: '100000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
- id: owner-code
  code: '0x6905e4f65568e877d6b1c674bbeb4a48bc91712b'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x6905e4f65568e877d6b1c674bbeb4a48bc91712b'
  is: 23
  says: the owner's key has sent 23 transactions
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
- who: r-65b800f6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: FIDX proxy (FidxTokenV1_0, OpenZeppelin) permit and delegateBySig ECDSA-only, approve
    and delegate open; the owner holds the whole supply. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fidxtokenv1-0-65b800f6-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "15d40aef0c4f87b86495130b4db4446a91e889987b021ed87b4447b2a1296caf"
related: []
---

## What happens

The FireDex (FIDX) token takes ECDSA-only permits and signed vote delegations. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and delegate by direct call still work. Its owner, an account without code, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x7907f1fc142261fc97c0831635c279a44c394dc6#code) requires that the ECDSA signer equals the owner; there is no ERC-1271 path.
- [delegateBySig](https://etherscan.io/address/0x7907f1fc142261fc97c0831635c279a44c394dc6#code) delegates the votes of whoever the ECDSA signature recovers.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to FidxTokenV1_0, an OpenZeppelin upgradeable ERC20 with Burnable, Permit, Votes, Ownable and UUPS. permit (ERC20PermitUpgradeable lines 49-72) checks the deadline, uses the owner's nonce, recovers the EIP-712 hash with ECDSA.recover and reverts unless the signer equals owner, then approves. delegateBySig (VotesUpgradeable lines 165-184) checks the expiry, recovers the signer with ECDSA, checks and uses its nonce and delegates its votes. No pause or role guards these paths. Under EIP-8151 recovery returns nothing for an account with real code, so both revert for such a holder. approve (ERC20Upgradeable line 155) and delegate (VotesUpgradeable line 157) act for msg.sender without a signature. At the block the owner, an account without code that has sent 23 transactions, holds the entire supply of 1e29 base units.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the verified sources contain no isValidSignature, so a holder with real code has no signed path.
- Ruled out: a break with nobody migrating: ECDSA.recover calls the precompile through Solidity's ecrecover with all remaining gas, so no fixed gas amount is involved.
- Ruled out: an unused address: the proxy is initialized (owner set, supply minted to the owner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
