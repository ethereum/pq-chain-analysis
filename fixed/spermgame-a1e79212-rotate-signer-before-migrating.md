---
id: spermgame-a1e79212-rotate-signer-before-migrating
format: 2
title: Sperm Game wrap signatures fail once the operator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the key holder's account takes real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  name: SpermGame
  code: verified
  code_url: https://etherscan.io/address/0xa1e7921277ce21c2c2226a46e172c310391d378f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: 'Rotate the stored key first: the owner sets a new address with setOperatorAddress before that account takes
  real code.'
evidence_level: source
checks:
- id: wrap-path
  source: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  file: SpermGame.sol
  lines:
  - 57
  - 63
  has: verifyTokenInFallopianPool(tokenIds[i], signatures[i]);
  says: wrapTokens requires the caller to own each token and verifies one signature per token
  for:
  - evidence-1
  - what
- id: recover-compare
  source: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  file: SpermGame.sol
  lines:
  - 73
  - 76
  has: signedHash.recover(signature) == operatorAddress;
  says: the wrap check recovers each signature and accepts it only when the signer is the stored operator address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  file: SpermGame.sol
  lines:
  - 103
  - 105
  has: function setOperatorAddress(address _address) external onlyOwner {
  says: the stored key is replaceable by the contract's owner alone
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  fn: owner()(address)
  is: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  says: the owner that can replace the key at the block
  for:
  - action
  - what
- id: operator-slot
  storage: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  slot: '0x11'
  is: '0x0000000000000000000000000d7e6b95616fa91844737b344b6d283ea7381957'
  says: the stored operator key at the block is the owner's address
  for:
  - what
- id: owner-eoa
  code: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  is: empty
  says: the key holder's account holds no code at the block
  for:
  - what
- id: owner-acts
  nonce: '0x0d7e6b95616fa91844737b344b6d283ea7381957'
  min: 1
  says: the key holder's account has sent transactions and can act
  for:
  - notes
- id: supply
  call: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  fn: totalSupply()(uint256)
  is: '5526'
  says: 5,526 tokens are minted at the block
  for:
  - evidence-3
- id: cap
  call: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  fn: collectionSupply()(uint256)
  is: '8888'
  says: the collection's mint cap is 8,888 at the block
  for:
  - evidence-3
- id: tx-wrap-2022
  tx: '0xe89f3b7e6d23f40a690a736776b2ddc4964b38294687c63d1706caf5eebbba0c'
  to: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  ok: true
  says: a May 2022 call to the contract succeeded; its calldata is wrapTokens for token 834 with a 65-byte signature
  for:
  - evidence-2
- id: tx-approval-2026
  tx: '0x5ccd8689837f9455b412e8a9c633d2b6f7060fb46f7cfe1c021603ecdf57975e'
  to: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  ok: true
  says: an approval call to the contract succeeded in October 2026
  for:
  - evidence-3
- id: collection-name
  call: '0xa1e7921277ce21c2c2226a46e172c310391d378f'
  fn: name()(string)
  is: Sperm Game
  says: the collection's name on chain
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a1e79212, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpermGame wrap path (verified source): wrapping verifies each signature against the stored operatorAddress
    (slot 0x11) — which is the same EOA as owner() (0x0d7e6b95..., no code, nonce 160) and is replaceable owner-only
    by setOperatorAddress — so wrapping reverts once that account takes real code, until the key is replaced; an
    EIP-7702 delegation still recovers. The break has not begun: only that account''s own migration triggers it.
    PQ-17, INFORMATIONAL (the row was LOW): the migration-notice shape. The May 2022 wrapTokens tx (token 834) is
    the last recovery the study''s table holds and wrapTokens emits no event, so wraps after the study''s window
    cannot be ruled out by node reads — the card rests nothing on it. No project name is verifiable from source,
    chain or the team''s own pages, so contract.project stays empty per the team-name rule and the action addresses
    the owner itself. Refuter agreed with no objections (13 attempts, its own re-reads of the owner/operator identity,
    code, nonce and selector absence); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled from source and re-run checks: wrapTokens (SpermGame.sol:57-63) gates each wrap on a signature that isValidSignature (:73-81) recovers and compares to the stored operatorAddress (:75) with a require (:80), so under EIP-8151 recover failing reverts the wrap; setOperatorAddress (:103-105) is the owner-only key setter; node checks all returned ok (owner()=slot 0x11 key=0x0d7e6b95..., code empty, nonce 160, supply 5526/8888, both txs ok), the 2022 trace shows ecrecover returning that key, and no ERC-1271 (1626ba7e/20c13b0b), no signature-free wrap (setWrapped is internal, only called from wrapTokens), no flag or window guards the path, so PQ-17 (migration-notice, rotate before migrating) fits and nothing excludes it."
  claims: "a1e6a5ef134a9d4ce1defb13bf757a45f8601ff333da8e16d8defc0683e79187"
related: []
---

## What happens

Holders wrap tokens by presenting a signature the stored operator key must verify. That key is the owner's address; the owner alone replaces it. The owner's account holds no code today. If it takes real code, wrapping reverts until the key is replaced; an EIP-7702 delegation still works.

## Evidence

- The [wrapTokens call](https://etherscan.io/address/0xa1e7921277ce21c2c2226a46e172c310391d378f#code) requires each caller to own the token and verifies one signature from the stored key before marking it wrapped.
- [A wrap of token 834](https://etherscan.io/tx/0xe89f3b7e6d23f40a690a736776b2ddc4964b38294687c63d1706caf5eebbba0c) succeeded with one signature that the stored key verified.
- The [collection](https://etherscan.io/address/0xa1e7921277ce21c2c2226a46e172c310391d378f) has 5,526 of 8,888 tokens minted, and an approval call against it succeeded.

## Reviewer notes

### Mechanism

wrapTokens takes token ids and one signature per id, requires ownerOf(id) == msg.sender, and calls verifyTokenInFallopianPool, which hashes the id, wraps it in the EIP-191 signed-message prefix and recovers with ECDSA; isValidSignature accepts only when the recovered address equals the stored operatorAddress. setOperatorAddress, callable only by owner(), writes that key; the constructor set it to the deployer. At the block owner() and the key are the same address 0x0d7e6b95616fa91844737b344b6d283ea7381957, an EOA with no code that has sent 160 transactions. Transaction 0xe89f3b7e6d23f40a690a736776b2ddc4964b38294687c63d1706caf5eebbba0c (block 14,726,142, May 2022) shows the path in use: wrapTokens for token 834 with a 65-byte signature, succeeded; the study's recoveries table holds no later recovery of this key. Under EIP-8151, once that account takes real code the precompile returns nothing, recover fails and the whole wrapTokens call reverts; an account holding an EIP-7702 delegation still recovers. Unwrapping needs no signature and keeps working, and tokenURI keeps rendering already-wrapped state. The owner can replace the key at any time, before or after its account migrates.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or any second check for signers whose accounts hold code: the verified source has one recover call, inside the wrap check, and no ERC-1271 entry point.
- Ruled out: A fixed gas amount at the precompile: none; the recovery is a plain library call that forwards all gas, so nothing fails before an account migrates.
- Ruled out: A rechecked-signature finding: the wrap signature is verified inside the call that uses it, so this is a migration notice, not a rated finding.
- Ruled out: A signature-free way to wrap: none; only wrapTokens sets the wrapped flags and it requires the signature. Unwrapping needs no signature.
- Ruled out: A closed path: minting is on, the key is set, and the owner account still transacts, so nothing is closed.
- Ruled out: Recent calls already failing: the newest traced calls to the contract (an approval call and two smart-account approval batches) recover nothing, so no real transaction fails under the change today.
- Ruled out: The key read is the one the code checks: the slot behind operatorAddress reads the owner's address, the same address the 2022 wrap signature recovered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
