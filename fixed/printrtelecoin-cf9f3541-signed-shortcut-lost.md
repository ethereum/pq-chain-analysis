---
id: printrtelecoin-cf9f3541-signed-shortcut-lost
format: 2
title: PrintrTelecoin holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code, and that holder keeps approve and transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  name: PrintrTelecoin
  code: verified
  code_url: https://etherscan.io/address/0xcf9f3541d34d30c360c925803a63db927fc7a5a9#code
  copies: 38
  family: d590a8179d6d171abb91888b9cfde95a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer by direct call once their account has real code; their permit signatures
  stop counting.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  file: src/telecoin/ERC20.sol
  lines:
  - 178
  - 184
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner and sets that owner's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: witness-ecdsa
  source: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  file: src/telecoin/ERC20Witness.sol
  lines:
  - 328
  - 331
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: the witness permits accept a signature only when ECDSA recovers the owner
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  file: src/telecoin/ERC20.sol
  line: 91
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  file: src/telecoin/ERC20.sol
  line: 109
  has: _update(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: curve-state
  call: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  fn: completionStatus()(address,uint8)
  is:
  - '0x7E4dcc31a7960521e302bDa6767b648db8309585'
  - 1
  says: the bonding curve is in the Restricted state with this pool
  for:
  - notes
- id: supply
  call: '0xcf9f3541d34d30c360c925803a63db927fc7a5a9'
  fn: totalSupply()(uint256)
  is: '200000000000000000000000000'
  says: the token has 200,000,000 tokens in supply
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf9f3541, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PrintrTelecoin: permit and the witness permits accept only the holder''s ECDSA signature; approve
    and transfer stay open; INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and the witness permits accept only an ECDSA-recovered owner, no ERC-1271; approve and transfer act for the caller with no signature (ERC20.sol 91, 109)"
  claims: "dddbe8ce9ae14fa0b184e7531b41520feaaa3d9c11816614ffcce9dce4f51555"
related: []
---

## What happens

This token lets a holder approve a spender or send tokens with an ECDSA-signed permit, or by calling approve or transfer directly. A holder whose account takes real code can no longer sign permits; the direct calls keep working, and an EIP-7702 delegation still signs.

## Evidence

- [permit and permitWitness](https://etherscan.io/address/0xcf9f3541d34d30c360c925803a63db927fc7a5a9#code) accept a signature only if ECDSA recovers the owner; there is no ERC-1271 path.
- approve and transfer in the [verified source](https://etherscan.io/address/0xcf9f3541d34d30c360c925803a63db927fc7a5a9#code) act for the caller and need no signature.

## Reviewer notes

### Mechanism

permit (ERC20.sol, lines 157-188) recovers the EIP-712 digest with ecrecover and requires the result to equal owner, then sets the allowance. permitWitness, permitTransferFrom and permitWitnessCall (ERC20Witness.sol) all go through _validatePermitWitnessSignature (lines 303-333), which does the same check; permitTransferFrom then moves the owner's tokens to the spender, and permitWitnessCall sets the allowance and calls a target whose first argument is the owner. The direct equivalents are approve (line 91, msg.sender's allowance) and transfer (line 109, msg.sender's balance); transferFrom spends an allowance set either way. Under EIP-8151 ecrecover returns nothing for an owner with real code, so all signed paths revert for it; an EIP-7702 delegation still recovers. At block 26,438,999 completionStatus is Restricted with pool 0x7e4dcc31a7960521e302bda6767b648db8309585: until the Printr contract that created the token calls markCurveComplete, a transfer into that pool reverts on either path, so it changes nothing here. The token holds no ETH; its supply is 200,000,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither validation function has one, and the isValidSignature selector is absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: both recoveries are plain ecrecover calls in Solidity, which forward all gas.
- Ruled out: a signature another party holds and acts on later: a permit takes effect in the same call, and the owner can cancel pending ones with invalidateNonce (ERC20.sol, line 199) without migrating.
- Ruled out: the row's other 37 addresses with the same code are not judged here; each has its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
