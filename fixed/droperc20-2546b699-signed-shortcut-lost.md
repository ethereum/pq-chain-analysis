---
id: droperc20-2546b699-signed-shortcut-lost
format: 2
title: GPT Protocol holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses a signed way only by moving its account to real code; approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  name: DropERC20
  code: verified
  code_url: https://etherscan.io/address/0x50ed9f2041ec31e324e8a17ee29f306d456b0d07#code
  proxy_of: '0x50ed9f2041ec31e324e8a17ee29f306d456b0d07'
  copies: 3
  family: a856c6c9254b26076c3ac81119b9aaa9
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: clone
  code: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  is: contract
  bytes: 45
  says: the address is a 45-byte clone
  for:
  - notes
- id: no-1271
  bytecode: '0x50ed9f2041ec31e324e8a17ee29f306d456b0d07'
  has: 1626ba7e
  absent: true
  says: the code the clone runs holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x50ed9f2041ec31e324e8a17ee29f306d456b0d07'
  has: 20c13b0b
  absent: true
  says: the code the clone runs holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: deleg-recover
  source: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 181
  - 188
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 168
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  fn: totalSupply()(uint256)
  is: '49999665000000000000000000'
  says: the token has a supply at this address, so it is in use here
  for:
  - what
- id: symbol
  call: '0x2546b69958144f6cd1a60ddbddde1d599f20940d'
  fn: name()(string)
  is: GPT Protocol
  says: the token's name is GPT Protocol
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
- who: r-2546b699, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GPT Protocol token, a thirdweb DropERC20 EIP-1167 clone of 0x50ed…0d07 with 49,999,665 tokens in
    supply: permit and delegateBySig verify ECDSA only (no ERC-1271), while approve and delegate stay open to a
    direct caller, so a holder whose account takes code loses only the signed shortcut: PQ-19 INFORMATIONAL notice.
    Refuter agreed with no objection. Proxy search: no other address delegate-calls this clone. No correction by
    the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:71-72) and delegateBySig (ERC20VotesUpgradeable.sol:181-188) recover with ECDSA; approve and delegate act for the caller; supply 49,999,665 tokens, so in use"
  claims: "7415c433883ab8b2548a3de20d6dc21161d5a3837b41f54c0a657b39f0e65c6d"
related: []
---

## What happens

The GPT Protocol token lets a holder approve a spender with an ECDSA-signed permit, and delegate votes with delegateBySig, or do both by direct call. A holder whose account takes real code can no longer use the signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x2546b69958144f6cd1a60ddbddde1d599f20940d#code) recover the signer with ECDSA; the code never asks the holder's account.
- [approve and delegate](https://etherscan.io/address/0x2546b69958144f6cd1a60ddbddde1d599f20940d#code) act for the caller without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the DropERC20 code at 0x50ed9f20. permit (ERC20PermitUpgradeable.sol, lines 56-75) recovers the signer with ECDSA on line 71 and requires it to equal the holder on line 72 before setting the allowance. delegateBySig (ERC20VotesUpgradeable.sol, lines 173-191) recovers the signer on line 182 and moves that signer's votes. approve (ERC20Upgradeable.sol, line 141) and delegate (ERC20VotesUpgradeable.sol, line 166) act for the caller. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: an unused clone: totalSupply() at this address is 49,999,665 tokens (18 decimals) and its name is GPT Protocol.
- Ruled out: other addresses running this code: this card covers this address alone; the clone's 45-byte code fixes 0x50ed9f20 as its target.
- Ruled out: relayed calls through a trusted forwarder: any signature check there belongs to the forwarder's own code, not this token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
