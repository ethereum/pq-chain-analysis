---
id: truthtoken-f4bb6390-signed-shortcut-lost
format: 2
title: 'Uninitialized TruthToken: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permit is lost, and only on moving to real code; approve works. Never initialized here.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  name: TruthToken
  code: verified
  code_url: https://etherscan.io/address/0xf4bb6390697995b18fa10653e6e282ef4b9bed6d#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If this address is initialized, tell holders to use approve once their account takes real code.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered signer must be the holder
  for:
  - evidence-1
- id: approve-body
  source: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-body
  source: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  file: contracts/TruthToken.sol
  line: 11
  has: function initialize(string calldata name, string calldata symbol, uint256 supply, address owner_) public
    initializer {
  says: the token is set up by initialize
  for:
  - evidence-3
- id: init-open
  call: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  fn: initialize(string,string,uint256,address)()
  args:
  - x
  - y
  - 1
  - '0x3333333333333333333333333333333333333333'
  from: '0x3333333333333333333333333333333333333333'
  is: ''
  says: 'initialize from a stranger succeeds at the block: never initialized and still open'
  for:
  - evidence-3
  - what
- id: supply
  call: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  fn: totalSupply()(uint256)
  is: '0'
  says: 'no supply at this address: never initialized'
  for:
  - justification
  - what
- id: symbol
  call: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  fn: symbol()(string)
  is: ''
  says: 'the symbol was never set: never initialized'
  for:
  - what
- id: owner
  call: '0xf4bb6390697995b18fa10653e6e282ef4b9bed6d'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-f4bb6390, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated: TruthToken, a UUPS implementation whose contract has no constructor disabling initializers:
    at this address it was never initialized (symbol empty, totalSupply 0, owner zero) and a simulated initialize
    from a stranger succeeds at block 26438999, so it stands alone, uninitialized, and can still be started; the
    runs table lists no proxy, clone or delegate running its code. permit (ERC20PermitUpgradeable.sol 47) recovers
    the signer with ECDSA.recover (64) and requires it to be the holder (65); approve (ERC20Upgradeable.sol 143)
    sets the caller''s own allowance, so a holder whose account takes real code loses only permit. No ERC-1271 selector.
    Dormant INFORMATIONAL PQ-19 notice, not LOW. Draft written by the reader from the verified source; the refuter
    agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder at ERC20PermitUpgradeable.sol 64 and checks it is the owner at 65; approve is the direct twin; uninitialized (supply 0, owner zero) with initialize still open"
  claims: "71b49cf8e308fe33cdefabae283d9425864d5bc5691de1ad8aafeacdfb4818e3"
related: []
---

## What happens

TruthToken lets a holder approve a spender with a signed permit or a direct approve call. This address is uninitialized: symbol empty, supply 0, owner zero. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Anyone can still initialize it: dormant.

## Evidence

- [permit](https://etherscan.io/address/0xf4bb6390697995b18fa10653e6e282ef4b9bed6d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf4bb6390697995b18fa10653e6e282ef4b9bed6d#code) sets the caller's own allowance without a signature.
- [initialize](https://etherscan.io/address/0xf4bb6390697995b18fa10653e6e282ef4b9bed6d#code) is still open at this address: a simulated call from a stranger succeeds at the block.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 47) recovers the signer with ECDSA.recover on line 64; the recovered address must equal the owner (line 65) before the allowance is set. approve (@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol, line 143) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. The contract is a UUPS implementation set up by initialize (contracts/TruthToken.sol, line 11); it has no constructor that disables initializers, and at this address it was never initialized (symbol empty, totalSupply 0, owner zero) while a simulated initialize from a stranger succeeds, so it stands alone, uninitialized, and can still be started. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an implementation run by a proxy: the runs table lists no proxy, clone or delegate running this code, and the EIP-1967 slot is zero.
- Ruled out: closed for good: initialize succeeds from a stranger at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
