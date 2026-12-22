---
id: cloneerc20-01262785-signed-shortcut-lost
format: 2
title: Cat Purrcessing Unit holders lose permit when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, and only by moving its account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  name: CloneERC20
  code: verified
  code_url: https://etherscan.io/address/0x0126278569e7f84dbf90c1c6857c05112fbe2ec4#code
  copies: 25
  family: 9c8eb1efd83664f471efc14bdd98cfe0
  admin: '0xde3599a2ec440b296373a983c85c365da55d9dfa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to approve directly before their account takes real code; permit stops working after that.
evidence_level: source
checks:
- id: contract-name
  source: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  file: src/tokens/CloneERC20.sol
  line: 58
  has: contract CloneERC20 is ERC20, Initializable, Ownable {
  says: the verified code that runs here declares the contract CloneERC20
  for:
  - evidence-3
  - name
- id: proxy-code
  code: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  is: contract
  bytes: 44
  says: '44 bytes of code at this address: a minimal proxy, not the token logic'
  for:
  - evidence-3
- id: impl
  bytecode: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  has: 215b2ce3dd8d110394e94a868580d61a77adec4a
  says: the proxy names 0x215b2ce3dd8d110394e94a868580d61a77adec4a as the contract it runs
  for:
  - evidence-3
- id: permit-fn
  selector: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs here has an EIP-2612 permit
  for:
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  fn: approve(address,uint256)
  says: the code that runs here has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: 'no ERC-1271 function in the runtime code: a holder with code is never asked to approve'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 function either
  for:
  - what
- id: permit-ecdsa
  source: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, with all the gas it has
  for:
  - evidence-1
  - what
- id: permit-eq
  source: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) { mstore(0x00, 0xddafbaef)
  says: permit accepts the signature only when the recovered address is the holder named in the call, and reverts
    InvalidPermit otherwise
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x215b2ce3dd8d110394e94a868580d61a77adec4a'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's own allowance and takes no signature
  for:
  - evidence-2
- id: permit-live
  call: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  data: '0xd505accf000000000000000000000000600b1916699bd5490a883a24950b9dd895abf91900000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006b0c51c7000000000000000000000000000000000000000000000000000000000000001c11256979fe9ba182198e5e7d05435fbdb3baff9a650c32afaa8238f8037722515ea8112e0f90cdb026a183642d168829b2dd7bf74ae0af1b96f654ffa1a11c73'
  is: 0x
  says: 'a permit signed by an account with no code is accepted at the block: the signed path is live'
  for:
  - evidence-1
  - what
- id: permit-signer-eoa
  code: '0x600b1916699bd5490a883a24950b9dd895abf919'
  is: empty
  says: the account that signed the permit above has no code at the block, so the recovery is one EIP-8151 still
    makes
  for:
  - notes
- id: permit-wrong-spender
  call: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  data: '0xd505accf000000000000000000000000600b1916699bd5490a883a24950b9dd895abf91900000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006b0c51c7000000000000000000000000000000000000000000000000000000000000001c11256979fe9ba182198e5e7d05435fbdb3baff9a650c32afaa8238f8037722515ea8112e0f90cdb026a183642d168829b2dd7bf74ae0af1b96f654ffa1a11c73'
  reverts_with: '0xddafbaef'
  says: 'the same signature for a different spender reverts InvalidPermit: the recovered address must be the holder
    named in the call'
  for:
  - evidence-1
  - what
- id: approve-live
  call: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  is: true
  says: a direct approve call by the holder returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-name
  call: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  fn: name()(string)
  is: Cat Purrcessing Unit
  says: the token calls itself Cat Purrcessing Unit at the block
  for:
  - what
- id: supply
  call: '0x0126278569e7f84dbf90c1c6857c05112fbe2ec4'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns empty output for an account with real code and still recovers an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01262785, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A 44-byte EIP-1167 clone of the verified CloneERC20 at 0x215b2ce3… (6,671 bytes), initialized and
    in use as the token Cat Purrcessing Unit, holding 0 ETH and /bin/bash. Its permit compares the ecrecover result
    only with the holder named in the call, and approve and transfer stay open to direct calls, so a holder whose
    account takes real code loses permit and keeps the direct ways. PQ-19, INFORMATIONAL, liveness. The permit is
    live at the block: a permit signed by a codeless key is accepted, and a wrong spender reverts InvalidPermit.
    Neither ERC-1271 selector is in the code. The clone is unverified, so the tool reads code bytecode and the source
    is the implementation''s; proxy_of cannot be stated because submit needs a call or storage read for it and a
    clone has neither. The 24 other copies are left to their own rows. The refuter re-ran every check and agreed,
    treating the header metadata as the tool''s forced shape.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ecrecover and requires the named holder (a codeless key's permit is accepted, a wrong spender reverts), approve works directly, and neither ERC-1271 selector is present; the clone's own state and $0 holding are read here."
  claims: "70bf45b7b62121f1c69f2b32fa26c3867e84dda5cae3c1738b823a1136416ccb"
- who: "skylenet:T-01a2693f-d7ab-73a1-9355-a58440c91fb1, GPT"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified token source and passing permit/approve calls establish the signed shortcut and surviving direct approval at this proxy."
  claims: "fcfe5e5474f17b24520670c4354fcf7ba1221c08da03a1e955fea5578cc1a865"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the live signed permit at the block, the absent ERC-1271 branch, the owner-bound recovery and the working direct approve settle every claim"
  claims: "fcfe5e5474f17b24520670c4354fcf7ba1221c08da03a1e955fea5578cc1a865"
related: []
---

## What happens

The Cat Purrcessing Unit token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://eth.blockscout.com/address/0x215b2ce3dd8d110394e94a868580d61a77adec4a?tab=contract) recovers the signer with ecrecover and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://eth.blockscout.com/address/0x215b2ce3dd8d110394e94a868580d61a77adec4a?tab=contract) sets the caller's own allowance with no signature.
- [the address](https://etherscan.io/address/0x0126278569e7f84dbf90c1c6857c05112fbe2ec4#code) is a 44-byte minimal proxy; every call runs the code linked above.

## Reviewer notes

### Mechanism

This address holds 44 bytes of proxy code that hands every call to 0x215b2ce3dd8d110394e94a868580d61a77adec4a, the CloneERC20 contract whose verified source these checks read. Its permit (solady ERC20, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all the gas available (line 448) and accepts the signature only when the word returned equals the owner named in the call (line 454), reverting InvalidPermit otherwise; there is no ERC-1271 branch and no code-size branch. approve (line 186) sets the caller's own allowance. Under EIP-8151 the precompile returns empty output when the recovered account has real code, so permit reverts for that holder while approve keeps working. The recovery is given all the gas, so the dearer recovery does not fail the call.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: the 24 other addresses that run this code are their own rows: the header and every read here are this address's own at the block.
- Ruled out: a fixed gas amount for the recovery: permit passes all available gas to the precompile (line 448), so the higher recovery price does not fail it.
- Ruled out: a path that asks a holder with code: neither ERC-1271 selector is in the runtime code and there is no code-size branch in permit.
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.
- Ruled out: a closed or dormant path: a permit signed by an account with no code is accepted at the block, and the token has no pause.
- Ruled out: a guard the signer does not control: permit's only guards are the deadline and the holder's own nonce.
- Ruled out: an uninitialized or unused clone: name, symbol and supply are set at this address, and the 90-day read counts 4 calls to it.
- Ruled out: a replay or a real permit transaction: the dossier lists no replay for this code family and no transaction, so none is cited.
- Ruled out: a rated finding instead of a notice: a permit is checked in the same call that uses it, so no other party holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
