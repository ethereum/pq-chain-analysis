---
id: griffintoken-21e19121-signed-shortcut-lost
format: 2
title: GriffinToken holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation shortcut is lost, and only by moving the account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  name: GriffinToken
  code: verified
  code_url: https://etherscan.io/address/0x21e19121e1360e09aa1f810280c97a87b85d1069#code
  copies: 4
  family: 1906c055197424f6fc842d93e3016706
  upgradeable: 'no'
  admin: '0x420a7e31d1177f4f7e0ae9d5e45101d5785f4d21'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell GFIN holders to call delegate directly, or use delegateBySig before moving to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: deployed
  code: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  is: contract
  bytes: 11936
  says: the address holds 11,936 bytes of contract code
  for:
  - notes
- id: name
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: name()(string)
  is: GriffinToken
  says: the token names itself GriffinToken
  for:
  - what
- id: symbol
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: symbol()(string)
  is: GFIN
  says: the token's symbol is GFIN
  for:
  - action
  - evidence-3
- id: total-supply
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: totalSupply()(uint256)
  is: 11000000000000000001
  says: the total supply is 11.000000000000000001 GFIN
  for:
  - evidence-3
- id: owner
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: owner()(address)
  is: '0x420a7e31d1177f4f7e0ae9d5e45101d5785f4d21'
  says: the owner at the block is 0x420a7e31d1177f4f7e0ae9d5e45101d5785f4d21
  for:
  - evidence-3
- id: owner-balance
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: balanceOf(address)(uint256)
  args:
  - '0x420a7e31d1177f4f7e0ae9d5e45101d5785f4d21'
  is: 9094297805228220745
  says: the owner holds 9.094297805228220745 GFIN
  for:
  - evidence-3
- id: owner-code
  code: '0x420a7e31d1177f4f7e0ae9d5e45101d5785f4d21'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: bysig-fn
  selector: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the delegateBySig function
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  line: 909
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the ECDSA precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  line: 910
  has: 'require(signatory != address(0), "Griffin::delegateBySig: invalid signature");'
  says: a recovery that returns no address makes delegateBySig revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  line: 913
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-1
  - what
- id: bysig-runs
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  data: '0xc3cda5200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001cfc4323fd4d942b024ec79ef36e61404f1dabc6c1b64cbd223e348ea8e81c41fb437ba3e376117ab21f314f71fceeeadc54976d33bd6d1aaff013e472f0be71c3'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a valid ECDSA signature is accepted by delegateBySig at the block
  for:
  - what
- id: bysig-revert
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Griffin::delegateBySig: invalid signature'
  says: a signature that recovers no address is refused
  for:
  - notes
- id: delegate-fn
  selector: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: delegate(address)
  says: the deployed code has the delegate function
  for:
  - action
  - evidence-2
  - what
- id: delegate-body
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  lines:
  - 860
  - 861
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-impl
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  lines:
  - 975
  - 980
  has: _delegates[delegator] = delegatee;
  says: both paths set the delegator's delegate in the same function
  for:
  - evidence-2
  - what
- id: delegate-votes
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  line: 984
  has: _moveDelegates(currentDelegate, delegatee, delegatorBalance);
  says: both paths move the delegator's voting power
  for:
  - what
- id: delegate-call
  call: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  data: '0x5c19a95c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: delegate succeeds for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-permit
  selector: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code holds no ERC-20 permit selector
  for:
  - notes
- id: no-proxy
  storage: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: mint-fn
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  line: 803
  has: function mint(address _to, uint256 _amount) public onlyOwner
  says: mint is an owner-only function
  for:
  - notes
- id: owner-transfer
  source: '0x21e19121e1360e09aa1f810280c97a87b85d1069'
  file: GriffinToken.sol
  lines:
  - 781
  - 793
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can renounce or transfer ownership
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes ecrecover return nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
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
- who: r-21e19121, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GriffinToken (GFIN) at 0x21e19121e1360e09aa1f810280c97a85d1069: delegateBySig recovers the signer
    with ecrecover (line 909), rejects a zero address (line 910) and delegates that signer''s votes (line 913);
    delegate(address) does the same for msg.sender directly (lines 860-861). A holder whose account takes real code
    loses delegateBySig, while an EIP-7702 delegation keeps working and the direct delegate call still works. LOW
    -> INFORMATIONAL PQ-19, liveness. Supply is 11.000000000000000001 GFIN; the owner 0x420a7e31d1177f4f7e0ae9d5e45101d5785f4d21
    has no code and holds 9.094297805228220745 GFIN. No proxy, no upgrade, no ERC-1271 selector and no fixed-gas
    recovery. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: delegateBySig recovers with ecrecover and delegates the signer's votes, direct delegate uses msg.sender, no ERC-1271 or fixed-gas path exists, and supply/owner/balance facts match the node."
  claims: "4bc54a3cdb0ef78d441b94ac3cec1c304be5ac52e7abf6aa5beda98d98a7e13f"
related: []
---

## What happens

GriffinToken lets a holder delegate votes by an ECDSA signature in delegateBySig, or directly by calling delegate. A holder whose account takes real code loses delegateBySig; the direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x21e19121e1360e09aa1f810280c97a87b85d1069#code) recovers the signer with ecrecover and delegates that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x21e19121e1360e09aa1f810280c97a87b85d1069#code) sets the caller's own delegate without a signature.
- [The token](https://etherscan.io/address/0x21e19121e1360e09aa1f810280c97a87b85d1069#readContract) has a supply of 11.000000000000000001 GFIN, with 9.094297805228220745 GFIN held by its owner.

## Reviewer notes

### Mechanism

delegateBySig (GriffinToken.sol, lines 873-914) builds the EIP-712 digest and recovers the signer with ecrecover (line 909); it requires a non-zero address (line 910), the signer's next nonce (line 911) and an unexpired deadline (line 912), then calls _delegate(signatory, delegatee) (line 913). delegate (lines 860-861) calls _delegate(msg.sender, delegatee). _delegate (lines 975-985) sets _delegates[delegator] = delegatee and moves the delegator's voting power. Nothing in the code calls the signer's account: neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns no address for an account with real code, so delegateBySig reverts at line 910 for such a signer; an EIP-7702 delegation still recovers, and the direct delegate call works for any caller. At the block the total supply is 11.000000000000000001 GFIN, and its owner (an account without code) holds 9.094297805228220745 GFIN; a valid delegateBySig call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for signers with code: delegateBySig calls ecrecover directly, and neither isValidSignature selector is in the code (no-1271, no-1271-legacy).
- Ruled out: another signed function: the source has one ecrecover call, in delegateBySig, and no permit selector is in the code (bysig-recover, no-permit).
- Ruled out: a different direct path: delegate calls the same _delegate as delegateBySig and sets the caller's own delegate (delegate-body, delegate-impl, delegate-votes, delegate-call).
- Ruled out: a fixed gas amount on the recovery: the source calls Solidity's ecrecover built-in directly, not a low-level call with a fixed gas amount (bysig-recover).
- Ruled out: a bad signature accepted: delegateBySig with a zero signature reverts with 'Griffin::delegateBySig: invalid signature' (bysig-revert).
- Ruled out: a real transaction or replay: the dossier has no scan, use or replay leads for this row, so none is cited; evidence is the verified source.
- Ruled out: an unused implementation or copy: this address is the GriffinToken token contract itself, verified, with a supply of 11.000000000000000001 GFIN; its owner has no code and holds 9.094297805228220745 GFIN (deployed, name, total-supply, owner, owner-balance, owner-code).
- Ruled out: no upgrade path: not a proxy, no upgradeTo selector; the owner has no code and its owner-only functions are mint, renounceOwnership and transferOwnership (no-proxy, no-upgrade, owner, owner-code, mint-fn, owner-transfer).
- Ruled out: a rated issue: EIP-8151 breaks nothing at activation for accounts without code, and a signed path beside a direct call is a migration notice rated INFORMATIONAL; the study's earlier LOW is re-rated (eip, delegate-call, bysig-runs).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
