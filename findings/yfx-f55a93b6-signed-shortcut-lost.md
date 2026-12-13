---
id: yfx-f55a93b6-signed-shortcut-lost
format: 2
title: YFX holders lose the signed paths when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses both signed paths; the direct calls still work, so this
  is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  name: YFX
  code: verified
  code_url: https://etherscan.io/address/0xf55a93b613d172b86c2ba3981a849dae2aecde2f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000000000000000000000000000000000000dead'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Move any permit-based flows to direct approve or transfer calls before your account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  file: YFX.sol
  lines:
  - 855
  - 856
  has: require(owner == ecrecover(digest, v, r, s), "invalid signature"); _approve(owner, spender, value);
  says: permit sets the named owner's allowance only when the signature recovers that owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: twp-recover
  source: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  file: YFX.sol
  lines:
  - 838
  - 839
  has: require(owner == ecrecover(digest, v, r, s), "invalid signature"); _transfer(owner, to, value);
  says: transferWithPermit moves the named owner's tokens only when the signature recovers that owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct-approve
  source: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  file: YFX.sol
  line: 460
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance from msg.sender and takes no signature
  for:
  - action
  - justification
  - what
- id: direct-transfer
  source: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  file: YFX.sol
  line: 441
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens and takes no signature
  for:
  - action
  - justification
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned change: the precompile returns the recovered address only for empty code or an EIP-7702 delegation,
    and empty output otherwise'
  for:
  - what
- id: permit-tx
  tx: '0xe235bb7d48152c425e869d4e0043709c40d6bbb4fd23a914db9c52b83aaaf4b1'
  to: '0xca11bde05977b3631167028862be2a173976ca11'
  ok: true
  says: the transaction that carried the holder's permit call succeeded in April 2025, sent to Multicall3
  for:
  - evidence-2
- id: permit-log
  logs: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000491598388b228fe77bd69f4896fe6549ccb909f5'
  - '0x000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba3'
  from: 22202657
  to: 22202657
  has: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  says: in that block this token emitted an Approval naming the holder and Permit2 with an unlimited value, the
    permit's effect
  for:
  - evidence-2
  - whose
- id: permit-nonce
  call: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  fn: nonces(address)(uint256)
  args:
  - '0x491598388b228fe77bd69f4896fe6549ccb909f5'
  is: 1
  says: 'the owner''s permit nonce is 1: one signed-path call by this holder has ever succeeded here'
  for:
  - evidence-2
- id: holder-code
  code: '0x491598388b228fe77bd69f4896fe6549ccb909f5'
  is: empty
  says: the holder who signed the recorded permit still runs an empty account at the block
  for:
  - notes
- id: permit2-allowance
  call: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  fn: allowance(address,address)(uint256)
  args:
  - '0x491598388b228fe77bd69f4896fe6549ccb909f5'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: 115792089237316195423570985008687907853269984665640564038639740567913129639935
  says: Permit2 still holds a near-unlimited allowance over that holder's YFX at the block
  for:
  - notes
- id: not-proxy
  storage: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the token is not a proxy'
  for:
  - notes
- id: supply
  call: '0xf55a93b613d172b86c2ba3981a849dae2aecde2f'
  fn: totalSupply()(uint256)
  is: 20335881120220000000000000
  says: the token's supply is 20,335,881 YFX at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f55a93b6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YFX, an ERC-20 with two signed paths (verified source): permit and transferWithPermit recover
    the signer with a plain ecrecover call (no gas stipend, so not the fixed-gas issue) and require it to equal
    the owner named in the call, with neither ERC-1271 selector in the code, while approve and transfer act for
    msg.sender with no signature - the PQ-19 shape, INFORMATIONAL (the row was LOW): a holder whose account takes
    real code loses both signed paths while the direct calls keep working; a delegation keeps recovers; nothing
    is locked. Real use is check-backed: the April 2025 Multicall3 transaction carried this token''s permit granting
    Permit2 a near-unlimited allowance, the block''s Approval log names the holder and Permit2 with the unlimited
    value, and the holder''s account still runs empty code with the allowance standing at the block. mint is the
    only owner function and the owner is 0xdead, so nothing can be reconfigured. Refuter agreed with no objections;
    reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: permit and transferWithPermit recover the signer with a plain ecrecover call and require it to equal the owner named in the call (source lines 855-856, 838-839 re-read), with neither ERC-1271 selector in the verified code, while approve and transfer act for msg.sender with no signature - the PQ-19 shape: a holder whose account takes real code loses both signed paths while the direct calls keep working, and an EIP-7702 delegation still recovers. Real use is check-backed: the April 2025 Multicall3 transaction carried this token's permit granting Permit2 a 2^256-1 allowance, the block's Approval log names the holder and Permit2 with the unlimited value, and the holder's account still runs empty code with the allowance standing at the block. mint is the only owner function and the owner is 0xdead, so nothing can be reconfigured. The recovery carries no fixed gas stipend (not PQ-14). INFORMATIONAL fits; nothing is locked. whose left unset is honest. No other card covers this address."
  claims: "8b5f55a6779cac11be3d61d4742a3db96fd195090db9e30af1c9761b719e2394"
related: []
---

## What happens

A holder's signature (permit, transferWithPermit) moves YFX or sets an allowance; the same acts also work by direct call (approve, transfer). Both require the recovered address to equal the owner named in the call, so they stop for an account with real code; an EIP-7702 delegation still recovers.

## Evidence

- [permit](https://etherscan.io/address/0xf55a93b613d172b86c2ba3981a849dae2aecde2f#code) and [transferWithPermit](https://etherscan.io/address/0xf55a93b613d172b86c2ba3981a849dae2aecde2f#code) accept a signature only when it recovers the owner named in the call.
- A holder's signed permit for an unlimited Permit2 allowance went through in April 2025 ([tx 0xe235bb](https://etherscan.io/tx/0xe235bb7d48152c425e869d4e0043709c40d6bbb4fd23a914db9c52b83aaaf4b1)).

## Reviewer notes

### Mechanism

transferWithPermit and permit build an EIP-712 digest over the token's domain, the named owner, the recipient or spender, the value, nonces[owner]++ and the deadline, then require owner == ecrecover(digest, v, r, s) and either move the owner's tokens or set the owner's allowance. Anyone may submit the call; the signer is the named owner, so the paths move holders' own tokens. Under EIP-8151 the precompile returns empty output for an account with real code, the require fails and the call reverts; an EIP-7702 delegation still recovers. transfer, transferFrom, approve, transferAndCall, approveAndCall and burn act on msg.sender and need no signature, so the same acts stay open after a holder migrates. mint is the only owner function and the owner is 0x000000000000000000000000000000000000dead, so nothing can be reconfigured. Real use: tx 0xe235bb7d48152c425e869d4e0043709c40d6bbb4fd23a914db9c52b83aaaf4b1 (2025-04-05) sent Multicall3 an aggregate whose first sub-call is this token's permit(0x491598388b228fe77bd69f4896fe6549ccb909f5, Permit2 0x000000000022d473030f116ddee9f6b43ac78ba3, 2^256-1, 2^256-1, v, r, s); the receipt shows the unlimited Approval, then a 200 YFX pull by Permit2 through transferFrom, whose allowance decrement emitted the second Approval. nonces(0x4915...9f5) is 1, so that was the owner's only signed-path call ever; the owner still runs an empty account and Permit2 still holds a near-unlimited allowance over its tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: the verified source's only signature checks are the two ecrecover comparisons; no isValidSignature and no ERC-1271 selector appears in the file.
- Ruled out: A fixed gas amount to the precompile: both calls are plain ecrecover calls with no gas constant (the study's scan recorded none), so nothing fails here with nobody migrating.
- Ruled out: A signature another party holds and the contract checks later: the permit signature is checked and spent inside the one call that uses it.
- Ruled out: A proxy or a second copy: the EIP-1967 implementation slot is empty and this code family has this one address.
- Ruled out: A holder already locked out: the one owner on record who signed here still runs an empty account, and Permit2's allowance over its tokens still stands.
- Ruled out: A real transaction failing on its sender's gas limit: the study's replay record lists no transaction for this code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
