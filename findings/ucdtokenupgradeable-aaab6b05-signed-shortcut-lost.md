---
id: ucdtokenupgradeable-aaab6b05-signed-shortcut-lost
format: 2
title: UCD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  name: UCDTokenUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code
  proxy_of: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell UCD holders that permit stops once their account takes real code, and that a direct approve call still
  sets the same allowance.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  says: the proxy's implementation slot names 0x5f09c660036021d7e916df47234c24a2536c3a72, the code read here
  for:
  - notes
- id: initialized
  storage: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x02'
  says: the proxy's initializable slot reads 2, so the token was initialized at this address
  for:
  - notes
- id: name
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  fn: name()(string)
  is: Ultimate Collateral Dollar
  says: the token's name at this address is Ultimate Collateral Dollar
  for:
  - what
- id: symbol
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  fn: symbol()(string)
  is: UCD
  says: the token's symbol is UCD
  for:
  - what
- id: supply
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  fn: totalSupply()(uint256)
  is: '5222736589773723927016'
  says: the token has 5,222.7 UCD outstanding at this address
  for:
  - what
- id: self-balance
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  is: '0'
  says: this address holds none of its own token
  for:
  - notes
- id: permit-fn
  selector: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation dispatches permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - what
- id: approve-fn
  selector: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  fn: approve(address,uint256)
  says: the implementation dispatches a direct approve(address,uint256)
  for:
  - evidence-2
  - what
- id: permit-recover
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 67
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value);
  says: permit sets the allowance through the same internal call that approve uses
  for:
  - action
  - evidence-2
  - justification
- id: approve-body
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance and needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: gas
  bytecode: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  has: 60015afa15612ffc57600051
  says: the recovery calls the precompile with GAS, not a fixed amount
  for:
  - notes
- id: no-1271
  bytecode: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  data: '0xd505accf000000000000000000000000dcf76869edd500147438dff0dc6dfcade8980853000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001c58fc5b5e5043603396d3c1a957d7a5c959e305f0458c18c977d228a044761b95455a914bf95e2b504bc4452c7b194a093791fb5b04de382096d1ed20a6636ace'
  is: 0x
  says: a valid permit signed by a plain account executes at this address at the block
  for:
  - what
- id: permit-none
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a permit whose recovery gives no address reverts with ECDSAInvalidSignature
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md?plain=1
  says: the change returns no address for an account with real code and still returns an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-gate
  source: '0x5f09c660036021d7e916df47234c24a2536c3a72'
  file: src/ucd/UCDToken.sol
  lines:
  - 324
  - 327
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdminModule
  says: an upgrade of the proxy must come from the admin module
  for:
  - notes
- id: admin-module
  call: '0xaaab6b05e5eecb015898483d4e6703d7f218850b'
  fn: adminModule()(address)
  is: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  says: the admin module the upgrade gate names is set to 0x0023b71b586795ee5fa4e83e384345c1ec8bb946
  for:
  - notes
- id: admin-module-code
  code: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  is: contract
  says: the admin module holds contract code at the block
  for:
  - notes
- id: eip8151-vouch
  ref: https://github.com/ethereum/EIPs/blob/78597b809ff30dec636687e60885710b3d227972/EIPS/eip-8151.md?plain=1
  says: the current draft lets an account with code vouch for one signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-aaab6b05-3, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: three refuters: first two flagged the EIP link and the current draft''s vouching; card now names
    the vouch exception and keeps the pinned text; third agrees'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the initialized proxy runs UCDTokenUpgradeable, permit is ECDSA-only with no ERC-1271 branch, and approve sets the same allowance directly, so a holder with real code loses only the signed approval."
  claims: "7cca964261875020a16a3ccd5f2141c8bebb664eb1391afed5d874f0a66be556"
related: []
---

## What happens

The UCD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit unless its own code vouches for that signature; an EIP-7702 delegation keeps working. The token has 5,222.7 UCD outstanding.

## Evidence

- [permit](https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code) recovers the signer with ECDSA and reverts unless it is the holder; the token never asks the holder's account.
- [approve](https://etherscan.io/address/0x5f09c660036021d7e916df47234c24a2536c3a72#code) sets the caller's own allowance without a signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ca3b09a/EIPS/eip-8151.md) returns no address for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

UCD runs behind an ERC-1967 proxy whose implementation slot names 0x5f09c660036021d7e916df47234c24a2536c3a72 (UCDTokenUpgradeable). permit comes from OpenZeppelin ERC20PermitUpgradeable: it hashes the EIP-2612 Permit struct with the holder's nonce (line 60), recovers the signer with ECDSA.recover (line 64) and reverts unless the recovered address is the owner named in the call (lines 65-67), then sets the allowance with _approve (line 69). The recovery is the ecrecover precompile (ECDSA.sol line 148), called with GAS, not a fixed amount; a zero answer is an invalid signature (lines 149-150). approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance and returns true, with no signature, through the same _approve. Nothing asks the owner's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 the precompile returns no address for an account with real code, so a holder that takes real code cannot permit; an EIP-7702 delegation still recovers. The proxy is initialized (initializable slot 2) and holds none of its own token. An upgrade must come from the admin module, set to 0x0023b71b586795ee5fa4e83e384345c1ec8bb946, a contract (UCDToken.sol lines 324-327); whether that module can call the upgrade is in its own code, which this card does not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's runtime code, and permit has no branch that asks the owner's account.
- Ruled out: another signed path left out: permit is the only function in the verified source that recovers a signature; every other state change is role-gated or plain ERC-20.
- Ruled out: an unused or uninitialized proxy: the implementation slot names the token code, the initializable slot reads 2, and name, symbol and the 5,222.7 UCD supply answer here.
- Ruled out: a permit that is dead here: a valid EIP-2612 signature from key 1 executes at this address at the block.
- Ruled out: a fixed gas amount: the recovery calls the precompile with GAS (bytecode 60015afa), so the price change alone does not make it fail for a plain account.
- Ruled out: a signature another party holds and the token checks later: the permit is checked in the same call that sets the allowance, so this is a notice, not a voucher.
- Ruled out: the proxy's upgrade path as a fix: an upgrade must come from the admin module 0x0023b71b, whose code decides.
- Ruled out: a holder named on the card: this address holds none of its own token, so no holder's balance was asserted.
- Ruled out: a dead evidence link: the pinned EIP link resolves at its commit (blob and raw both 200 here); a later draft adds vouching, and the card names that exception.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
