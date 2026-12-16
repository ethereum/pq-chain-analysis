---
id: reusd-148d7679-signed-shortcut-lost
format: 2
title: REUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  name: REUSD
  code: verified
  code_url: https://etherscan.io/address/0x148d76797bf7f543c2fc55d66b0399bedc445f29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3636670e75ad19922cb9944b373f42a885b8ffbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/RERC20.sol
  lines:
  - 151
  - 159
  has: function permit(address _owner, address _spender, uint256 _amount, uint256 _deadline, uint8 _v, bytes32 _r,
    bytes32 _s) public
  says: permit is a public function taking the holder, spender, amount, deadline and signature
  for:
  - what
- id: permit-recover
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/RERC20.sol
  line: 156
  has: address signer = CheapSafeEC.recover(getSigningHash(keccak256(abi.encode(permitTypeHash, _owner, _spender,
    _amount, nonce, _deadline))), _v, _r, _s);
  says: permit recovers the signer from the EIP-712 permit hash
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/RERC20.sol
  line: 157
  has: if (signer != _owner || signer == address(0)) { revert InvalidPermitSignature(); }
  says: permit reverts unless the recovered address is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-write
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/RERC20.sol
  line: 158
  has: approveCore(_owner, _spender, _amount);
  says: after the check permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
- id: recover-ecrecover
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Library/CheapSafeEC.sol
  line: 18
  has: return ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  has: 60015afa
  says: the runtime code calls precompile 0x01 with GAS, all remaining gas
  for:
  - what
- id: approve-body
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/RERC20.sol
  lines:
  - 120
  - 123
  has: return approveCore(msg.sender, _spender, _amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: symbol()(string)
  is: REUSD
  says: the token's symbol is REUSD
  for:
  - notes
- id: owner
  call: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: owner()(address)
  is: '0x3636670e75ad19922cb9944b373f42a885b8ffbc'
  says: the owner at the block is 0x3636670e75ad19922cb9944b373f42a885b8ffbc
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x3636670e75ad19922cb9944b373f42a885b8ffbc'
  is: empty
  says: the owner account has no code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x3636670e75ad19922cb9944b373f42a885b8ffbc'
  is: 127
  says: the owner account has sent transactions (nonce 127)
  for:
  - evidence-3
  - what
- id: set-minter
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/Minter.sol
  lines:
  - 31
  - 37
  has: if (msg.sender != getMinterOwner()) { revert NotMinterOwner(); }
  says: setMinter is owner-only and sets or clears the minter role
  for:
  - evidence-3
  - what
- id: minter-owner
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/REUSD.sol
  line: 29
  has: function getMinterOwner() internal override view returns (address) { return owner(); }
  says: the minter owner is the contract owner
  for:
  - evidence-3
  - what
- id: mint
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/REUSD.sol
  lines:
  - 31
  - 36
  has: onlyMinter
  says: mint creates tokens and is open to the minter role only
  for:
  - notes
- id: permit-bad
  call: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xa4654144'
  says: a permit with a bad signature reverts with InvalidPermitSignature
  for:
  - notes
- id: impl-slot
  storage: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - upgradeable
- id: upgrade-reverts
  call: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  fn: upgradeTo(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x3636670e75ad19922cb9944b373f42a885b8ffbc'
  reverts_with: '0x65d33872'
  says: upgradeTo reverts with ProxyDelegateCallRequired at this address
  for:
  - upgradeable
- id: upgrade-guard
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/UUPSUpgradeable.sol
  lines:
  - 41
  - 46
  has: if (address(this) == self) { revert ProxyDelegateCallRequired(); }
  says: upgradeTo is guarded by onlyProxy, which reverts when called directly on this address
  for:
  - upgradeable
- id: bridge-path
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/Bridgeable.sol
  lines:
  - 60
  - 71
  has: if (!bridgeCanMint( CheapSafeEC.recover(
  says: bridgeIn recovers a bridge signer and requires the minter role
  for:
  - notes
- id: bridge-minter
  source: '0x148d76797bf7f543c2fc55d66b0399bedc445f29'
  file: contracts/Base/BridgeRERC20.sol
  line: 14
  has: function bridgeCanMint(address user) internal override view returns (bool) { return isMinter(user); }
  says: bridgeCanMint checks the minter role of the recovered signer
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
- who: r-148d7679, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: REUSD permit recovers only via ecrecover against _owner with no ERC-1271
    path; approve is direct; total supply 0 with live owner (nonce 127) able to set a minter; upgradeTo reverts
    and no proxy or copy runs this code'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: REUSD permit recovers with ecrecover against _owner with no ERC-1271 path, approve is direct, total supply is zero with a live owner able to set a minter, and upgradeTo reverts. All 26 checks pass."
  claims: "bef9d9134ced27be884009595ef09b49fdce07b4dd5f02d8f767ac04b8843242"
related: []
---

## What happens

A holder sets an allowance with approve or with an ECDSA-signed permit that must recover to the holder. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working. At the block total supply is zero, and the owner can still appoint a minter.

## Evidence

- [permit](https://etherscan.io/address/0x148d76797bf7f543c2fc55d66b0399bedc445f29#code) sets the allowance only when ECDSA recovers the holder named in the call; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x148d76797bf7f543c2fc55d66b0399bedc445f29#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x148d76797bf7f543c2fc55d66b0399bedc445f29#readContract) has a total supply of zero at the block, and its owner can appoint a minter.

## Reviewer notes

### Mechanism

REUSD inherits RERC20 and BridgeRERC20. permit (contracts/Base/RERC20.sol, lines 151-159) checks the deadline, reads the holder's next nonce, builds the EIP-712 permit hash over permitTypeHash, holder, spender, amount, nonce and deadline, and recovers the signer with CheapSafeEC.recover, which calls ecrecover directly (contracts/Library/CheapSafeEC.sol, line 18) with all remaining gas. It reverts with InvalidPermitSignature unless the recovered address equals the holder named in the call and is not zero, then sets that holder's allowance for the spender (approveCore, line 68). There is no ERC-1271 branch and neither isValidSignature selector is in the runtime code. approve (lines 120-123) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so its permits revert; an account holding an EIP-7702 delegation still recovers. At block 26,438,999 totalSupply() is 0. The owner (0x3636670e75ad19922cb9944b373f42a885b8ffbc) is an account with no code and nonce 127; it can set a minter with setMinter (Minter.sol lines 31-37) and that minter can mint (REUSD.sol lines 31-36).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (RERC20.sol lines 151-159) and the runtime code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery is PUSH1 0x01, GAS, STATICCALL (60015afa), so it forwards all remaining gas; the dossier lists no replay of this code.
- Ruled out: a closed path: permit reads only the deadline and the holder's nonce, and no pause, role or other stored guard gates it; the token's supply is zero at the block, but the owner can set a minter and mint again.
- Ruled out: an unused implementation or a copy: the EIP-1967 implementation slot is empty, and the study's runs table records proxies_here 0, copies_direct 0, run_by_proxy 0, run_by_delegate 0 and run_by_7702 0 for this address, so no other address runs this code and no proxy runs it.
- Ruled out: a second signed path folded into this card: bridgeIn and multiBridgeIn (Bridgeable.sol lines 55-109) recover a bridge signer with the same library and require the stored minter role (BridgeRERC20.sol line 14, Minter.sol lines 17-23), which the owner sets with setMinter; that is the key-rotation root issue, not this card.
- Ruled out: an upgrade path at this address: upgradeTo reverts with ProxyDelegateCallRequired (onlyProxy, UUPSUpgradeable.sol lines 41-46), so the owner cannot change this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
