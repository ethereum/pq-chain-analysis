---
id: erc20mintburnproxied-42ce2f6c-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder's account takes real code; permit then fails for it and approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  name: ERC20MintBurnProxied
  code: verified
  code_url: https://etherscan.io/address/0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Publish that permit stops working once an account takes real code and that approve still sets allowances.
evidence_level: source
checks:
- id: code-shape
  code: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  is: contract
  bytes: 18490
  says: the runtime code at the address is 18,490 bytes of contract code
  for:
  - evidence-1
- id: permit-entry
  selector: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code holds the permit entry point
  for:
  - what
- id: permit-recover
  source: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 47
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signature with ecrecover
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  file: contracts/token/ERC20/libraries/ERC20PermitStorage.sol
  line: 48
  has: require(signer == owner
  says: permit requires the recovered signer to equal the holder argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-erc1271
  selector: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 signature-check entry point is absent from the runtime code
  for:
  - justification
  - what
- id: approve-direct
  source: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  file: contracts/token/ERC20/base/ERC20Base.sol
  lines:
  - 16
  - 17
  has: approve(_msgSender(), spender, value)
  says: approve sets the allowance for the message sender directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-entry
  selector: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  fn: approve(address,uint256)
  says: the runtime code holds the approve entry point
  for:
  - evidence-2
  - what
- id: init-fn
  source: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  file: contracts/token/ERC20/preset/proxied/ERC20MintBurnProxied.sol
  lines:
  - 47
  - 48
  has: proxyInit(_msgSender())
  says: 'init is the token''s setter: it names its caller the contract owner'
  for:
  - what
- id: phase-read
  storage: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  slot: '0x5b388d90dc1312ba799f321972f13311234fa1163bcabec7cf66101c4876eb83'
  is: 0
  says: 'the token is not active at the block: its start phase holds its initial value'
  for:
  - what
- id: name-read
  call: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  fn: name()(string)
  is: ''
  says: the token name holds no value at the block
  for:
  - what
- id: supply-read
  call: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  fn: totalSupply()(uint256)
  is: 0
  says: no supply exists at the block
  for:
  - what
- id: owner-read
  call: '0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the contract has no owner at the block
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
- who: r-42ce2f6c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-152, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: a check cannot settle it.'
- who: "reader-152"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers a plain ECDSA signature matched to the holder with no ERC-1271 branch, approve acts for the caller, and the token-state checks re-ran ok at the block"
  claims: "3a0a6a4ae0acda3cbe522c23f6c1ac9a2939f706fb86c5ad24afafcf0418bb10"
related: []
---

## What happens

A holder can set an allowance with one permit signature; it must recover that holder. An account that takes real code loses permit and keeps approve; an EIP-7702 delegation still works. The token is not active at the block; its init names its caller the owner, who can grant minting.

## Evidence

- [Permit](https://eth.blockscout.com/address/0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a?tab=contract) recovers each signature with ECDSA and requires the recovered signer to equal the holder named in the call.
- [Approve](https://eth.blockscout.com/address/0x42ce2f6c856d6ed9826a35e02d510cdb3664bf3a?tab=contract) sets the allowance for the message sender directly, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitBase.sol, line 16) calls ERC20PermitStorage.permit (lines 41-51). It requires the holder argument to be non-zero and the deadline not passed, builds the EIP-712 digest from the token name, version '1', the chain id and this address, bumps the holder's nonce, recovers the signature with ecrecover (line 47) and requires the recovered address to equal the holder argument (line 48). There is no ERC-1271 branch and no other acceptance path. On a match it writes the allowance in storage. Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so the require fails with 'ERC20: invalid permit'; an EIP-7702 delegation still recovers. approve (ERC20Base.sol, lines 16-19) sets the same allowance for the caller with no signature. The start function init (ERC20MintBurnProxied.sol, lines 47-57) is external with no access check and makes its caller the contract owner; the owner can grant the minter role (AccessControlBase.sol, lines 32-36) and mint (ERC20MintableBase.sol, lines 21-24), and mint. At block 26,438,999 the token is not active: its start phase holds its initial value, the name and supply hold no values, and the contract has no owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit's check block (ERC20PermitStorage.sol lines 41-51) holds only the ecrecover match, and the ERC-1271 selector is absent from the runtime code.
- Ruled out: a second recovery site: the verified source holds one ecrecover, inside permit.
- Ruled out: the ERC-2771 metatx context: it reads the sender from calldata behind a forwarder registry (ForwarderRegistryContextBase.sol lines 18-33) and adds no signature check.
- Ruled out: proxies or clones running this code elsewhere: this address is not a proxy itself (the scaffold read no DELEGATECALL and empty EIP-1967 slots), and the study's tables list no other copy of this code (a family of one address) and no dependents.
- Ruled out: a replay or trace of this address: the study's tables hold none (its scan and use sections are empty).
- Ruled out: a fixed gas amount for the precompile: permit gives ecrecover no fixed gas; nothing here fails with nobody migrating.
- Ruled out: an owner path that moves funds out: the recovery functions need the contract owner, which the token does not have at the block (TokenRecoveryBase.sol lines 29-38 and 52-60).
- Ruled out: a permit call simulated on the archive node reverts with empty data for every input tried, a fresh valid signature included, while approve and the other functions return their revert messages; the reason is not established, and no sentence on the card relies on permit executing today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
