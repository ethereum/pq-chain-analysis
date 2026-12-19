---
id: wsgeth-31aa0353-signed-shortcut-lost
format: 2
title: wsgETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct approve call sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  name: WSGETH
  code: verified
  code_url: https://etherscan.io/address/0x31aa035313b1d2109e61ee0e3662a86a8615ff1d#code
  copies: 4
  family: c1bcde896b4272ea9b190836e3402abf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell wsgETH holders whose accounts will take real code to set allowances with approve before migrating;
  permit stops working for them.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  file: solmate/src/tokens/ERC20.sol
  line: 116
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  file: solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  file: solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the recovered address to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  file: solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the holder's allowance when the signer matches
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  file: solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: function approve(address spender, uint256 amount) public virtual returns (bool) { allowance[msg.sender][spender]
    = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: totalSupply()(uint256)
  is: '29374375000000000000'
  says: 29.374375 wsgETH are in supply at this address, so the token is in use here
  for:
  - evidence-3
  - what
- id: asset
  call: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: asset()(address)
  is: '0x9e52dB44d62A8c9762FA847Bd2eBa9d0585782d1'
  says: the vault's underlying token is 0x9e52dB44d62A8c9762FA847Bd2eBa9d0585782d1
  for:
  - evidence-3
  - what
- id: asset-balance
  call: '0x9e52db44d62a8c9762fa847bd2eba9d0585782d1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  is: '29374375000000000000'
  says: the vault holds 29.374375 sgETH
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  fn: symbol()(string)
  is: wsgETH
  says: the token's symbol is wsgETH
  for:
  - evidence-3
  - what
- id: asset-symbol
  call: '0x9e52db44d62a8c9762fa847bd2eba9d0585782d1'
  fn: symbol()(string)
  is: sgETH
  says: the underlying token's symbol is sgETH
  for:
  - evidence-3
  - what
- id: deposit-sig
  source: '0x31aa035313b1d2109e61ee0e3662a86a8615ff1d'
  file: contracts/v2/core/WSGEth.sol
  line: 43
  has: asset.permit(msg.sender, address(this), amount, deadline, v, r, s);
  says: depositWithSignature forwards the signature to the underlying token's permit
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
- who: r-31aa0353, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: wsgETH at 0x31aa035313b1d2109e61ee0e3662a86a8615ff1d has an ECDSA-only permit requiring recoveredAddress
    == owner, with no ERC-1271 selector, beside a direct approve call that sets the caller''s own allowance. A holder
    whose account takes real code loses only the signed path, so this is INFORMATIONAL PQ-19 (liveness). The token
    is in use: 29.374375 wsgETH supply and 29.374375 sgETH held; depositWithSignature forwards to the underlying
    token''s permit, not this contract''s. The contract is not a proxy and has no upgrade path. Refuter agreed with
    no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ecrecover and requires recoveredAddress == owner, approve is the direct path, no ERC-1271 selector exists, and the token has 29.374375 wsgETH supply with 29.374375 sgETH held; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "a340bb70fc5c30325e1cba5eeefc8e90eac7369c2c7971f4f44f61c8005eb9d0"
related: []
---

## What happens

The wsgETH token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. It has 29.374375 wsgETH in supply and holds 29.374375 sgETH.

## Evidence

- [permit](https://etherscan.io/address/0x31aa035313b1d2109e61ee0e3662a86a8615ff1d#code) recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x31aa035313b1d2109e61ee0e3662a86a8615ff1d#code) sets the caller's own allowance directly, with no signature.
- [The vault](https://etherscan.io/address/0x31aa035313b1d2109e61ee0e3662a86a8615ff1d#readContract) has 29.374375 wsgETH in supply and holds 29.374375 sgETH.

## Reviewer notes

### Mechanism

WSGETH inherits solmate's ERC20. permit (solmate/src/tokens/ERC20.sol, lines 116-160) checks the deadline, hashes the EIP-712 Permit with the holder's next nonce, recovers the signer with ecrecover on line 130, requires the recovered address to be non-zero and equal to the owner named in the call on line 154, and sets allowance[recoveredAddress][spender] = value on line 156. There is no ERC-1271 branch. approve (ERC20.sol, lines 68-74) sets allowance[msg.sender][spender] = amount with no signature. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a holder with real code cannot use permit; a 7702 delegation still recovers. depositWithSignature (contracts/v2/core/WSGEth.sol line 43) calls asset.permit for msg.sender; that signature is checked by the underlying token, not this contract. State at the block: totalSupply 29.374375 wsgETH, asset 0x9e52dB44d62A8c9762FA847Bd2eBa9d0585782d1 (sgETH) balance 29.374375; value is 0 USD because sgETH is unpriced.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has no such branch (ERC20.sol lines 116-160) and the runtime code holds neither isValidSignature selector.
- Ruled out: a break with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount, and permit fails only for an owner whose account has real code.
- Ruled out: a second recovery in this contract's code: the only ecrecover is in permit; depositWithSignature (WSGEth.sol line 43) forwards to the underlying token's permit, whose signature is checked by that token. A direct approve on the underlying token, then deposit, remains; any notice for the underlying token's permit belongs to that token.
- Ruled out: an unused address: totalSupply() here is 29.374375 wsgETH and the vault holds 29.374375 sgETH at the block, so this address's code is in use.
- Ruled out: upgradeability: the scaffold read no proxy slots, no DELEGATECALL and no owner(); nothing to update, and nothing needs it because approve stays open.
- Ruled out: a missing direct path: approve sets the caller's own allowance with no signature (ERC20.sol lines 68-69), so the same act stays open.
- Ruled out: a stored key or key setter: permit compares the recovered address with the owner named in the call, not a stored key; no key is set here.
- Ruled out: a later re-check by another party: permit is checked and used in the same call; no signature is held for a later check.
- Ruled out: other copies: 4 addresses run this code; this card is about this address alone, whose own state is read above.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
