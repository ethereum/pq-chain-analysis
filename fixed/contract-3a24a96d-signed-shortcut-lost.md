---
id: contract-3a24a96d-signed-shortcut-lost
format: 2
title: Signed USDC bridge requests stop for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed request; Circle's direct burn call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  code: decompiled
  code_url: code/0x13fa5528ec4d5a58ef10a1a26177ba8de55f00b3af2b986309d01cd8c0c24d47.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x37f70cd02c5d8bfa4be5700eb529efd8ac9143f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users to bridge through Circle's token messenger directly, not by signed request, once their account
  takes real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: 60015afa1561085b5788516001600160a01b031680156108255787036107e057
  says: the code calls precompile 1 (ecrecover) with all gas and reverts if the answer is zero or not equal to an
    expected address
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: 496e76616c696420696e74656e74207369676e6174757265
  says: the mismatch revert text is "Invalid intent signature"
  for:
  - evidence-1
  - what
- id: badsig
  call: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  data: '0xb1f5b084000000000000000000000000ebaca5700b2e2bf478044aef41bb6bd676bb791a00000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000004b88bb0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000ebaca5700b2e2bf478044aef41bb6bd676bb791a00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000006aeadeab000000000000000000000000000000000000000000000000000000000000001cb131afb12eed8f50ff9bfdbcf5583cec50dfb7c9caf80241a318d54aefabaec351cf4f4fee4f8d216d217c01e20f6b33f63ab7a3331fd23b5791e18a03a8efe80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006fffffff00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000415e96c1e65712a4b9e64cf64020c4b24ca90bfe7d90f4a4a38824433e298b2982209923ba4ae42cd8501468f2e2b37d68431980057e47fba3e9ed653441809bce1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x37f70cd02c5d8bfa4be5700eb529efd8ac9143f4'
  reverts_with: Invalid intent signature
  says: a call whose intent signature does not recover to the named holder reverts with that text
  for:
  - evidence-1
  - what
- id: no1271a
  selector: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: no1271b
  selector: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the code has no legacy isValidSignature either
  for:
  - justification
  - what
- id: permit
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: 63d505accf60e01b
  says: the code builds a call to USDC permit
  for:
  - what
- id: pull
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: 6323b872dd60e01b
  says: the code builds a transferFrom call that pulls the holder's USDC
  for:
  - what
- id: usdcconst
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: USDC's address is in the code
  for:
  - what
- id: burn
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: 634701287760e11b
  says: the code builds the call whose selector is 0x8e0250ee (depositForBurn of Circle's token messenger v2)
  for:
  - what
- id: tmconst
  bytecode: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  has: 28b5a0e9c621a5badaa536219b3a228c8168cf5d
  says: Circle's token messenger address is in the code
  for:
  - what
- id: tmproxy
  storage: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x555e272506c06e7e559d57418563742afe363ec8'
  says: the token messenger is a proxy to this implementation
  for:
  - action
  - justification
  - what
- id: tmsel
  selector: '0x555e272506c06e7e559d57418563742afe363ec8'
  fn: depositForBurn(uint256,uint32,bytes32,address,bytes32,uint256,uint32)
  says: Circle's implementation has the public depositForBurn that a holder can call directly
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x052dba53b4555c3615ec4301d129384ca8891dca3fcac631d390c67eb925e35c'
  to: '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  ok: true
  says: a real call to this contract with a signed request succeeded
  for:
  - evidence-2
  - what
- id: today8151
  replay: '0x052dba53b4555c3615ec4301d129384ca8891dca3fcac631d390c67eb925e35c'
  run: eip8151
  ok: true
  says: replayed under EIP-8151 as sent, the real call still succeeds
  for:
  - evidence-2
  - justification
- id: signercode
  replay: '0x052dba53b4555c3615ec4301d129384ca8891dca3fcac631d390c67eb925e35c'
  run: eip8151_signer_code
  ok: false
  says: with real code placed at the signer, the replay reverts
  for:
  - notes
- id: usdcbal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  is: 0
  says: the contract holds no USDC
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a24a96d2509559e35608cd76bb259c9519e5c8b'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3a24a96d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Signed USDC bridge requests stop for accounts that take real code. This wrapper bridges a holder''s
    USDC through Circle on the holder''s signed request. It recovers the signer with ecrecover and rejects one that
    is not the named holder; it has no ERC-1271 path. A holder whose account takes real code can no longer sign
    it; the direct call to Circle still works. Tell users to bridge through Circle''s token messenger directly,
    not by signed request, once their account INFORMATIONAL PQ-19 (candidate), moved from the old entry. Refuter
    agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This wrapper bridges a holder's USDC through Circle on the holder's signed request. It recovers the signer with ecrecover and rejects one that is not the named holder; it has no ERC-1271 path. A holder whose account takes real code can no longer sign it; the direct call to Circle still works.

## Evidence

- [The contract's code](https://etherscan.io/address/0x3a24a96d2509559e35608cd76bb259c9519e5c8b#code) calls the ecrecover precompile and rejects a mismatch with "Invalid intent signature".
- [A call on 2026-11-04](https://etherscan.io/tx/0x052dba53b4555c3615ec4301d129384ca8891dca3fcac631d390c67eb925e35c) with a signed request succeeded, also under EIP-8151.

## Reviewer notes

### Mechanism

The function with selector 0xb1f5b084 takes the holder, a USDC permit amount, the bridge amount (the difference is a fee of at most 10 USDC), the destination domain, the mint recipient, a permit deadline and signature, an intent nonce, an intent deadline and a 65-byte intent signature. It checks the amounts, the deadline and nonces[holder], builds an EIP-712 digest, calls precompile 1 with all gas (not a fixed amount), reverts if the answer is zero or differs from the expected address, then bumps the nonce, calls USDC permit, transferFrom, pays the fee and calls depositForBurn on Circle's token messenger. Under EIP-8151 the recovery of an account with real code returns nothing, so the intent check reverts. No ERC-1271 selector is in the bytecode. Read from bytecode; the decompiled source gave the names.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery is given all remaining gas (GAS before STATICCALL), so no PQ-14 card.
- Ruled out: A signature held by another party and checked later: the intent is checked in the same call that burns the USDC, so no PQ-15.
- Ruled out: Entry or registration (the old PQ-21 label): nothing registers; the call moves the holder's own USDC, and the holder can do the same burn at Circle directly, so PQ-19.
- Ruled out: Breaks with nobody migrating: the real transaction of 2026-11-04 succeeds under EIP-8151 as sent (replay run eip8151).
- Ruled out: The owner is an EOA (no upgrade path: the contract is not a proxy); it sets only the fee recipient and the destination caller. It holds no ETH and no USDC.
- Ruled out: The intent signed in the real transaction has expired (deadline before the block), and its nonce is used; the contract itself is live and unpaused (no pause function).

### Questions

- Replay run eip8151_signer_delegated (an EIP-7702 delegation at the signer) reverts after 107,600 gas, later than the intent check; which step fails (probably USDC's permit) and whether a delegated holder can use this wrapper is not established.
- Judgment for the reader: PQ-19 (the same burn is open directly at Circle) was chosen over PQ-16/PQ-21; the direct path rests on the selector being present in Circle's implementation, not on a successful call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
