---
id: contract-0f93ba87-fixed-signer
format: 2
title: Any caller passes this executor's check once its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; its owner then reads as zero, which any bad signature
  matches.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  code: bytecode
  code_url: https://etherscan.io/address/0x0f93ba871d56f112e533d62119aa64af4b07ec32#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Withdraw what this contract holds and stop using it before the owner's account takes real code; a 7702 delegation
  is safe.
evidence_level: bytecode
checks:
- id: gate
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5b60755f36905010806100f357506100f15f366103e7565b155b1561016257
  says: the runtime code has a fallback branch that tests calldata length against 0x75 and the routine at 0x3e7
    before the batch loop
  for:
  - what
- id: caller
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5b5f5f5f5f5f5f873594506020880135935060408801355f1a925060418801359150606188013560601c90503373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610452575f955050505050506105ba56
  says: the runtime code reads words, a byte and a 20-byte address from calldata and compares that address with
    CALLER
  for:
  - what
- id: recover
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 6104f9610834565b73ffffffffffffffffffffffffffffffffffffffff16600182878a8a6040515f81526020016040526040516105319493929190610fc6565b6020604051602081039080840390855afa
  says: the runtime code calls the routine at 0x834, zeroes a memory word and makes an all-gas staticcall to address
    1
  for:
  - evidence-2
  - justification
  - what
- id: cmp
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614610585575f9750505050505050506105ba56
  says: the runtime code loads the returned word, compares it by EQ and jumps to 0x585 on a match
  for:
  - evidence-2
  - justification
  - what
- id: ownerfn
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5b5f60017fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f145f1b5f5f9054906101000a900460ff166002546001546040515f815260200160405260405161088a9493929190610fc6565b6020604051602081039080840390855afa
  says: the runtime code loads slots 0, 2 and 1 with a constant hash into an all-gas staticcall to address 1, output
    word zeroed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5b8073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146106bf57
  says: the runtime code compares an argument address with CALLER
  for:
  - action
  - what
- id: withdrawsend
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5b5f610701610834565b90505f8173ffffffffffffffffffffffffffffffffffffffff16476040516107289061112b565b5f6040518083038185875af1
  says: the runtime code calls the routine at 0x834 and then CALLs that address with SELFBALANCE
  for:
  - action
  - what
- id: withdrawcmp
  bytecode: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff166001828588886040515f81526020016040526040516109a19493929190610fc6565b6020604051602081039080840390855afa1580156109c1573d5f5f3e3d5ffd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16
  says: the runtime code has a second all-gas staticcall to address 1 into a zeroed word whose result is masked
    for comparison
  for:
  - evidence-2
  - what
- id: nopause
  selector: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  fn: paused()
  absent: true
  says: the runtime code has no paused() selector
  for:
  - what
- id: owner
  call: '0x0f93ba871d56f112e533d62119aa64af4b07ec32'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns 0x3ef438c34ce51a697a24247fe033c4562c94f0fd
  for:
  - evidence-1
- id: ownercode
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: 0x3ef438c34ce51a697a24247fe033c4562c94f0fd has no code
  for:
  - evidence-1
  - justification
- id: ownernonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: 0x3ef438c34ce51a697a24247fe033c4562c94f0fd has sent at least 3,700 transactions
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f93ba87, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17), INFORMATIONAL candidate on bytecode: owner() recovers a stored signature
    that nothing can replace; if the owner''s account takes code, the checks pass for anyone (funds-loss). The refuter
    agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "48ed8bb4fc2621e6beda595d86343e44c4e2ce9a5004178b8a6af837b0b11690"
related: []
---

## What happens

This contract runs any batch of calls, or sends its ETH to its owner, for a caller that shows the owner's ECDSA signature. If the owner's account takes real code, the owner reads as the zero address, which a bad signature also gives. No pause guards it; it can still be called.

## Evidence

- [owner()](https://etherscan.io/address/0x0f93ba871d56f112e533d62119aa64af4b07ec32#code) recovers 0x3ef438c34ce51a697a24247fe033c4562c94f0fd from a stored signature; that account has no code.
- [The batch path and the withdrawal](https://etherscan.io/address/0x0f93ba871d56f112e533d62119aa64af4b07ec32#code) compare the recovered signer with owner() and never reject the zero address.

## Reviewer notes

### Mechanism

Unverified code, judged from the disassembly. owner() (0x8da5cb5b, routine at 0x834) is not stored: each call recovers it with the ecrecover precompile from the fixed hash 0xa2538e6a...7f14 and a v, r, s kept in slots 0 (low byte), 2 and 1; the output word is zeroed first, so a failed recovery gives the zero address. The fallback (0xda) runs only when calldata is at least 0x75 bytes and the check at 0x3e7 passes: it reads two words, a v byte, a word and a 20-byte address that must equal msg.sender, refuses a used key, hashes the chain id, this address, those values and the rest of the calldata, applies the eth_sign prefix, recovers and compares with owner() by EQ with no zero test; on success it marks the key used and makes each call in the packed list from this contract with zero value. Selector 0x56c91c6f(uint256,uint256,uint8,uint256,address) requires the last argument to equal msg.sender, checks a signature the same way (0x8b9, EQ with owner() and no zero test) and sends the whole ETH balance to owner(). The only SSTOREs (0x5ad, 0x936) write the used-key map, so nothing changes the owner signature. Under EIP-8151, once the owner account has real code both owner() and a bad signature recover nothing, read as the zero address, and match: any caller passes both checks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: neither function lets the owner act without a signature; both compare the recovered signer with owner().
- Ruled out: an ERC-1271 path: no call other than ecrecover is made on either check.
- Ruled out: a fixed gas amount: every ecrecover staticcall passes GAS (all gas).
- Ruled out: a signature checked later: the signature is used in the same call.
- Ruled out: key unset or already code: owner() returns 0x3ef438c34ce51a697a24247fe033c4562c94f0fd, an account with no code that has sent 3,700 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
