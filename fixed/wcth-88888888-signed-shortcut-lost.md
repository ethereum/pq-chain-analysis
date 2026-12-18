---
id: wcth-88888888-signed-shortcut-lost
format: 2
title: WCTH holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving to real code loses the signed approval; the direct approve call stays open and
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  name: WCTH
  code: verified
  code_url: https://etherscan.io/address/0x8888888809b788cd6e40a2d27e67425d5d0b5d3b#code
  copies: 3
  family: abd03e4b8dbaeab438fc2c0e1109b535
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit's own guard is the signed deadline
  for:
  - what
- id: approve
  source: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: supply
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: minter
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x2D49b31631f74FcADD9f9c0464db4D3Db30Cb11f'
  says: the minter role is held by 0x2d49...b11f
  for:
  - what
- id: mint
  source: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  file: contracts/Token.sol
  line: 43
  has: function mintTo(address to, uint256 amount) public onlyMinter {
  says: a minter can mint to any address
  for:
  - what
- id: admin-live
  nonce: '0x2d49b31631f74fcadd9f9c0464db4d3db30cb11f'
  min: 148
  says: the minter key has sent transactions, so it is live
  for:
  - what
- id: role-admin
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2d49b31631f74fcadd9f9c0464db4d3db30cb11f'
  is: true
  says: 0x2d49...b11f also holds the admin role
  for:
  - notes
- id: role-pauser
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x2d49b31631f74fcadd9f9c0464db4d3db30cb11f'
  is: true
  says: 0x2d49...b11f also holds the pauser role
  for:
  - notes
- id: role-burner
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3c11d16cbaffd01df69ce1c404f6340ee057498f5f00246190ea54220576a848'
  - '0x2d49b31631f74fcadd9f9c0464db4d3db30cb11f'
  is: true
  says: 0x2d49...b11f also holds the burner role
  for:
  - notes
- id: holder-eoa
  code: '0x2d49b31631f74fcadd9f9c0464db4d3db30cb11f'
  is: empty
  says: 0x2d49...b11f is an account with no code
  for:
  - notes
- id: minted
  call: '0x8888888809b788cd6e40a2d27e67425d5d0b5d3b'
  fn: totalMintAmount()(uint256)
  is: '0'
  says: nothing has ever been minted
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88888888, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WCTH permit checks only ECDSA, no ERC-1271; a holder whose account takes real code loses permit and
    keeps approve, which pause and freeze do not block. INFORMATIONAL PQ-19. Permit is open but the token has no
    supply and nothing was ever minted; one live key with no code holds the admin, minter, pauser and burner roles.
    Refuter agreed. After verify_card I added checks for that key''s four roles, its code and totalMintAmount.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit checks only ECDSA.recover (ERC20Permit.sol:61-66), no 1626ba7e; approve (ERC20.sol:132-136) stays; path open, supply 0, unpaused, live minter all read at block"
  claims: "79768e861716a6043a538d9ae9a130acf9cd7c1a6f30fb2f6280d9c201373dd2"
related: []
---

## What happens

WCTH lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is open, but the token has no supply and is not paused; one live key can mint.

## Evidence

- [permit](https://etherscan.io/address/0x8888888809b788cd6e40a2d27e67425d5d0b5d3b#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- The [token](https://etherscan.io/token/0x8888888809b788cd6e40a2d27e67425d5d0b5d3b) has a total supply of zero.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 44-67) reverts past the deadline, hashes the request with the owner's next nonce, recovers the signer with ECDSA.recover (line 61), requires it to equal owner (line 62) and calls _approve. approve (ERC20.sol lines 132-136) sets the caller's allowance directly. Neither passes through _update, so pause and freeze (Token.sol lines 110-112) do not gate approvals. No ERC-1271 branch: the code has no 0x1626ba7e. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for it; approve from the account itself still works. One address, 0x2d49...b11f (an EOA, nonce 148), holds the admin, minter, pauser and burner roles and can mint with mintTo (Token.sol line 43).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code has no 0x1626ba7e and permit calls only ECDSA.recover (line 61).
- Ruled out: a closed path: permit's guards are a deadline and a per-owner nonce; the token is not paused (and pause does not gate approvals), but it has never been minted: totalSupply and totalMintAmount are 0.
- Ruled out: a rated issue: no fixed gas amount and no signature another party holds is checked later; the dossier lists no replay and no recovery for this address.
- Ruled out: use: Etherscan lists only the deployment transaction (Jan 2025) to block 26,438,999 and no token, NFT or ERC-1155 transfers to the address; leads only, so the card says nothing about holdings beyond its zero ETH and zero supply.
- Ruled out: two more addresses run the same code (family abd03e4b); they are not named in the dossier and are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
