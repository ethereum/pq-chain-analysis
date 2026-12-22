---
id: erc20advancedupgradableuupstoken-aad05637-signed-shortcut-lost
format: 2
title: ANCR holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit, a signed shortcut; direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  name: ERC20AdvancedUpgradableUUPSToken
  code: verified
  code_url: https://etherscan.io/address/0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39#code
  proxy_of: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by direct call before moving their account to real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: proxy-code
  code: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  is: contract
  bytes: 134
  says: this address holds 134 bytes of proxy code at the block
  for:
  - what
- id: impl-slot
  storage: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000094043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  says: the EIP-1967 implementation slot points to the token implementation
  for:
  - evidence-3
  - what
- id: impl-code
  code: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  is: contract
  bytes: 12264
  says: the implementation at the slot holds 12,264 bytes of code
  for:
  - what
- id: name
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: name()(string)
  is: SOLID ANCHOR TOKEN
  says: the token's name at the block is SOLID ANCHOR TOKEN
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: symbol()(string)
  is: ANCR
  says: the token's symbol at the block is ANCR
  for:
  - evidence-3
  - what
- id: decimals
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: decimals()(uint8)
  is: 18
  says: the token uses 18 decimals at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: totalSupply()(uint256)
  is: 5000000000000000000000000
  says: the total supply at the block is 5,000,000 ANCR
  for:
  - evidence-3
  - what
- id: paused
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: self-balance
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  is: 0
  says: the proxy holds none of its own ANCR at the block
  for:
  - notes
- id: permit
  source: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile and treats an empty result as invalid
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 159
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-fn
  selector: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit function
  for:
  - notes
- id: approve-fn
  selector: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  fn: approve(address,uint256)
  says: the implementation code has a direct approve
  for:
  - notes
- id: no-1271
  bytecode: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-call
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - 12345
  - 2000000000
  - 27
  - '0xa75e45541553c3d4c84e66d99ddffac44e4d1b5d56db6ca045978b69a54375f6'
  - '0x6328a5d13db7fe9bf8752bf085459553a0da766e56ee2720d091736217c0956b'
  from: '0x0000000000000000000000000000000000000001'
  is: []
  says: a permit call with a valid signature from an account with no code succeeds at the block
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0xaad05637f8c94924fc086e754fb133bf2c096f43'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve call from an arbitrary account returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty ecrecover output for an account with real code, keeping EIP-7702 delegations
  for:
  - action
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
- who: r-aad05637, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is an EIP-1967 proxy named SOLID ANCHOR TOKEN (ANCR), an ERC-20 token with 5,000,000
    ANCR supply, running the implementation 0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39 (that implementation address
    was removed as not affected on its own). Its permit recovers the signer with ECDSA and requires it to equal
    the owner named in the call, with no ERC-1271 path; approve sets the caller''s own allowance by a direct call.
    A holder whose account takes real code loses permit; an EIP-7702 delegation keeps permit working. Migration
    notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The fix is a notice: use approve directly once
    the account takes real code. The refuter agreed without objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and source settle it: the proxy delegates to 0x94043cd6, permit recovers with ECDSA and requires the owner with no ERC-1271 path, approve acts directly; both calls succeed at the block."
  claims: "d502d244bb72f65ef424cb7803edb7a5a3b06a35e549573f5b697246b1e7984c"
related: []
---

## What happens

This proxy is SOLID ANCHOR TOKEN (ANCR), an ERC-20 token with 5,000,000 ANCR supply. Holders approve spenders by an ECDSA permit or by calling approve directly. Under EIP-8151 a holder whose account has real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39#code) sets the caller's allowance with no signature; direct approve and signed permit both succeed at the block.
- The [proxy](https://etherscan.io/address/0xaad05637f8c94924fc086e754fb133bf2c096f43) is named SOLID ANCHOR TOKEN (ANCR) and has a total supply of 5,000,000 ANCR.

## Reviewer notes

### Mechanism

ERC1967Proxy at this address delegates to the implementation 0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39 (ERC20AdvancedUpgradableUUPSToken), which is verified. permit (ERC20PermitUpgradeable.sol, lines 49-72) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 142 calls the ecrecover precompile; lines 143-145 treat an empty result as InvalidSignature), requires signer == owner (line 67) and calls _approve(owner, spender, value). approve (ERC20Upgradeable.sol, lines 155-159) sets _msgSender()'s allowance with no signature. Under EIP-8151 ecrecover returns empty for an account with real code, so permit reverts for that owner; approve and an EIP-7702 delegation still work. At the block the proxy's state is name SOLID ANCHOR TOKEN, symbol ANCR, decimals 18, totalSupply 5,000,000e18, not paused; a permit call with a valid signature and a direct approve call both succeed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not the implementation alone: this address holds a 134-byte EIP-1967 proxy whose implementation slot is 0x94043cd60c5b7bcf6b7ab7cacb0ea652f72c2c39, and the card reads the proxy's own state through the proxy.
- Ruled out: permit is not closed at the block: a permit call with a valid ECDSA signature for an account with no code succeeds on the proxy at the block.
- Ruled out: no ERC-1271 or code-test path for holders with real code: permit compares the recovered address with owner directly; neither isValidSignature selector is in the implementation bytecode.
- Ruled out: direct approve is live: approve returns true from an arbitrary caller at the block and uses msg.sender, not a recovery.
- Ruled out: paused and freeze guards: paused() is false at the block and the tested holder is not frozen; the permit and approve calls succeed.
- Ruled out: value: the address holds no ETH and no priced tokens; its own ANCR balance is zero, and the 5,000,000 ANCR supply is held elsewhere.
- Ruled out: no other signed path: the verified implementation source calls ECDSA.recover only in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
