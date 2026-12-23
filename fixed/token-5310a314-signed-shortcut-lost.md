---
id: token-5310a314-signed-shortcut-lost
format: 2
title: Token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x5310a314c5f6c16048f97b9927805e93c459f4c2#code
  copies: 2
  family: 8efa41f545fa79673200775b909c9ba8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  is: contract
  bytes: 4817
  says: 'the address runs its own code: not a proxy and not a delegation'
  for:
  - what
- id: sel-permit
  selector: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-approve
  selector: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - what
- id: no1271
  bytecode: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector, so it never asks an owner's account
  for:
  - what
- id: minted
  storage: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  slot: '0x8'
  is: '0x000000000000000000000001847660224c644e68537f7a8db2480f6c18d7f92e'
  says: slot 8 holds the creator 0x847660224c644e68537f7a8db2480f6c18d7f92e as _factory with the _minted flag set
  for:
  - notes
- id: supply
  call: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply of 10**27 was minted at this address
  for:
  - notes
- id: inherit
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: newContracts/Token.sol
  line: 19
  has: contract Token is IToken, ERC20Permit {
  says: the token inherits the permit extension
  for:
  - what
- id: listing-guard
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: newContracts/Token.sol
  line: 73
  has: beforeListed(msg.sender, to)
  says: the listing guard is applied to transfer
  for:
  - what
- id: permit-fn
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: permit sets an allowance from a signed message
  for:
  - what
- id: deadline
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 53
  has: if (block.timestamp > deadline) {
  says: permit reverts after the signed deadline
  for:
  - what
- id: nonce
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 57
  has: _useNonce(owner)
  says: permit consumes the owner's next nonce
  for:
  - what
- id: recover
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered signer must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 127
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is open to any holder with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-owner
  source: '0x5310a314c5f6c16048f97b9927805e93c459f4c2'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 128
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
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
- who: r-5310a314, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the token''s permit accepts only an ECDSA
    signer equal to the owner; approve stays; the listing guard is on transfer only. Live. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol 61-62, no 1271 selector); approve (ERC20.sol 127-129) sets the caller's allowance; Token.sol guards only transfer"
  claims: "54aec278c7e8abe9e9d70432a04cd53aa7be12eb2e7f2eebe5d09fb9fba08505"
related: []
---

## What happens

Holders approve a spender by signed permit or by calling approve. Permit needs the ECDSA signer to be the named owner and never asks the account; the listing guard is on transfer, not permit. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x5310a314c5f6c16048f97b9927805e93c459f4c2#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x5310a314c5f6c16048f97b9927805e93c459f4c2#code) sets the same allowance for the calling holder, with no signature.

## Reviewer notes

### Mechanism

Token inherits ERC20Permit (Token.sol line 19). permit (ERC20Permit.sol lines 44-67) reverts after the deadline (53), builds the struct hash with the owner's next nonce (57), recovers the signer with ECDSA.recover (61), which calls ecrecover (ECDSA.sol 148), requires it to equal the owner argument (62) and then sets the allowance (66). approve (ERC20.sol 127-131) sets the same allowance for the caller with no signature. Token overrides only nonces, permitTypeHash and transfer; its listing guard sits on transfer alone (Token.sol 73), not on permit or approve. The signed path is live at the block: its guards are the signed deadline, the owner's nonce and non-zero owner and spender, and no owner or setter can close it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: permit compares the recovered address with the owner argument (ERC20Permit.sol 62) and the runtime code has no isValidSignature selector.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call and advances the owner's nonce.
- Ruled out: A pause, phase or cap on the signed path: permit has only the deadline and the nonce; the listing guard covers transfer only (Token.sol 73).
- Ruled out: An unused implementation: this is a token deployed on its own; its minted flag is set and its supply of 10**27 was minted here (storage slot 8 and totalSupply at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
