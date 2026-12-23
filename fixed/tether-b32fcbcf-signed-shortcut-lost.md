---
id: tether-b32fcbcf-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed shortcuts; the direct calls
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  name: Tether
  code: verified
  code_url: https://etherscan.io/address/0xb32fcbcfb65b9208c5030311fe5f88e2e2408294#code
  copies: 1
  upgradeable: 'no'
  admin: '0x18abae9d12be5c8fdc976962f32aa09e92684ec9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve and delegate directly instead of using permit
  and delegateBySig.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: permit-match
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-3
  - what
- id: deadline
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 51
  has: if (block.timestamp > deadline) {
  says: the only time guard is the deadline inside each signed permit
  for:
  - notes
- id: delegate-recover
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer of the delegation with ECDSA
  for:
  - action
  - evidence-2
  - what
- id: delegate-use
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 162
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated to the chosen delegatee
  for:
  - evidence-2
  - what
- id: delegate-expiry
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 152
  has: if (block.timestamp > expiry) {
  says: a signed delegation expires at its expiry time
  for:
  - notes
- id: delegate-direct
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 136
  - 139
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate sets the caller's delegation directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-twin
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's allowance with the same _approve call and no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecrecover
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with all gas, which EIP-8151 changes
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature selector
  for:
  - what
- id: permit-sel
  selector: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - notes
- id: delegatebysig-sel
  selector: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the delegateBySig function
  for:
  - notes
- id: approve-sel
  selector: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - notes
- id: delegate-sel
  selector: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  fn: delegate(address)
  says: the deployed code has a direct delegate function
  for:
  - notes
- id: decl
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: USDT.sol
  line: 14
  has: contract Tether is ERC20, ERC20Bridgeable, Ownable, ERC20Permit, ERC20Votes, ERC20FlashMint {
  says: the contract inherits permit, votes, bridgeable, flash mint and owner modules
  for:
  - notes
- id: ctor-mint
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: USDT.sol
  lines:
  - 25
  - 27
  has: if (block.chainid == 137) { _mint(recipient, 200000000000 * 10 ** decimals()); }
  says: the constructor mints only on chain 137, not on mainnet
  for:
  - notes
- id: mint-owner
  source: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  file: USDT.sol
  lines:
  - 39
  - 41
  has: function mint(address to, uint256 amount) public onlyOwner { _mint(to, amount); }
  says: the owner can mint tokens
  for:
  - what
- id: owner
  call: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  fn: owner()(address)
  args: []
  is: '0x18abae9d12be5c8fdc976962f32aa09e92684ec9'
  says: the contract's owner is this account
  for:
  - what
- id: owner-nonce
  nonce: '0x18abae9d12be5c8fdc976962f32aa09e92684ec9'
  min: 1
  says: the owner account has sent a transaction
  for:
  - what
- id: supply
  call: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no token of this contract exists at the block
  for:
  - what
- id: code
  code: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: no-proxy
  storage: '0xb32fcbcfb65b9208c5030311fe5f88e2e2408294'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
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
- who: r-b32fcbcf, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tether token (verified source, USDT.sol): ERC20Permit permit recovers the signer with ECDSA and requires
    it to equal the owner, and ERC20Votes delegateBySig recovers the signer with ECDSA and delegates its votes,
    while approve and delegate act for the caller directly; under EIP-8151 both signed paths stop for holders whose
    accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19, INFORMATIONAL: nothing
    is locked, the contract holds $0. At the block supply is 0 and the owner is a live EOA with an onlyOwner mint,
    so the token is dormant, not closed; neither ERC-1271 selector is in the code and the contract is not a proxy.
    Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The Tether token's permit and delegateBySig recover ECDSA signers with no ERC-1271 branch, with direct approve and delegate beside them; supply is 0 and the owner can mint."
  claims: "6243286a4230dc604911a88d270dbf36d160aeadaaeff3e0ae76950181d00c7c"
related: []
---

## What happens

This token sets allowances by a signed permit or direct approve, and delegates votes by a signed message or direct call. A holder whose account takes real code loses the signed paths; direct calls work, and an EIP-7702 delegation still works. Supply is zero at the block; the owner can mint.

## Evidence

- [permit](https://etherscan.io/address/0xb32fcbcfb65b9208c5030311fe5f88e2e2408294#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's code.
- [delegateBySig](https://etherscan.io/address/0xb32fcbcfb65b9208c5030311fe5f88e2e2408294#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller directly.
- [approve](https://etherscan.io/address/0xb32fcbcfb65b9208c5030311fe5f88e2e2408294#code) sets the caller's allowance with no signature, the same state change as a valid permit.

## Reviewer notes

### Mechanism

USDT.sol line 14 declares Tether as ERC20, ERC20Bridgeable, Ownable, ERC20Permit, ERC20Votes and ERC20FlashMint. permit (ERC20Permit.sol 42-65) checks the deadline (51), uses the owner's nonce (55), recovers the signer with ECDSA.recover (59, which calls ecrecover at ECDSA.sol 190), requires signer == owner (60) and calls _approve (64). delegateBySig (Votes.sol 144-163) checks expiry (152), recovers the signer with ECDSA.recover (155-160), uses a checked nonce (161) and calls _delegate(signer, delegatee) (162). Neither path asks the signer's code, and the runtime code holds no ERC-1271 selector. approve (ERC20.sol 120-124) calls _approve for _msgSender() and delegate (Votes.sol 136-139) calls _delegate for _msgSender(), with no signature. Guards on the signed paths: the per-signature deadline or expiry and the owner's nonce only; the contract has no pause or block on these functions. The constructor mints only when block.chainid is 137 (USDT.sol 25-27), so totalSupply() is zero on mainnet at the block; mint is onlyOwner (39-41) and owner() is an account that has sent a transaction, so the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with real code: neither permit nor delegateBySig asks the signer's code, and the runtime code holds neither ERC-1271 selector.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the source declares no upgrade function.
- Ruled out: PQ-16 or PQ-21: approve and delegate do the same acts by a direct call, so a holder loses only the signed shortcuts.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol 190).
- Ruled out: a closed path: supply is zero at the block but the owner can mint later, so the token is dormant, not closed.
- Ruled out: another copy or dependent: the dossier lists no copies and no dependents; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
