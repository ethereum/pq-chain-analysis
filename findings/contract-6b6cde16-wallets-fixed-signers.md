---
id: contract-6b6cde16-wallets-fixed-signers
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  code: bytecode
  code_url: https://etherscan.io/address/0x6b6cde165a6cbedc227b0c447fe16ce85b56669a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: 'No function replaces the owner: move what it holds out and stop using it before the owner key''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: 60806040526004361061006e575f3560e01c806306fdde031461028757806318160ddd146102b1578063313ce567146102db57806354fd4d501461030557806356c91c6f1461032f5780638da5cb5b1461035757806395d89b4114610381578063b07c411f146103ab576100da56
  says: the dispatcher lists eight functions, among them owner and 0x56c91c6f, and sends all other calldata to the
    fallback
  for:
  - action
  - evidence-2
  - what
- id: ownerder
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: 5b5f60017fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f145f1b5f8054906101000a900460ff166002546001546040
  says: the owner is recovered by the precompile from a fixed hash and the v, r, s held in slots 0, 2 and 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execcmp
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: fa158015610551573d5f803e3d5ffd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff161461058557
  says: the signed-call path compares the recovered address directly with the owner
  for:
  - evidence-1
  - what
- id: wdcmp
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: fa1580156109c0573d5f803e3d5ffd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614610a1757
  says: the withdrawal path compares the recovered address directly with the owner and reverts otherwise
  for:
  - evidence-1
  - what
- id: relayer
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461045257
  says: the signed-call path requires the caller to be the relayer address given in the calldata
  for:
  - what
- id: execcall
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: 5b5f604051808303815f865af1
  says: the signed-call path makes each listed call with value 0 and all remaining gas
  for:
  - what
- id: wdsend
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: 5f610701610834565b90505f8173ffffffffffffffffffffffffffffffffffffffff16476040516107289061112a565b5f6040518083038185875af1
  says: the withdrawal sends the contract's whole ETH balance to the owner
  for:
  - action
  - what
  - whose
- id: no1271
  selector: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: owner
  call: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the fixed owner recovered at the block is 0x3ef438c3
  for:
  - evidence-1
  - what
  - whose
- id: ownercode
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner key's account has no code today
  for:
  - action
  - justification
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  is: '150000000'
  says: the contract holds 150,000,000 wei
  for:
  - notes
- id: ovowner
  call: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  fn: owner()(address)
  override:
    '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical for EIP-8151: stored v set to 0 so the precompile returns nothing; owner() then reads the
    zero address'
  for:
  - justification
  - what
- id: ovwd
  call: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: in the same hypothetical, the signed withdrawal called by an arbitrary address with an all-zero (invalid)
    signature does not revert
  for:
  - justification
  - what
- id: control
  call: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: 'without the hypothetical, the same call reverts today: the invalid signature does not match the owner'
  for:
  - justification
  - what
- id: code-here-notes
  code: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
- id: gas
  bytecode: '0x6b6cde165a6cbedc227b0c447fe16ce85b56669a'
  has: 4051602081039080840390855afa
  says: each recovery's STATICCALL is given all remaining gas (GAS right before STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b6cde16-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL wallets-fixed-signers: the owner is derived by ecrecover
    from a signature stored at deployment and no function replaces it; per the lead''s revised ruling the card states
    that if the owner''s account takes real code the recovered owner and an invalid signature both read zero, so
    the signed functions pass for anyone (impact funds-loss), backed by an override check and a control that reverts
    today. Two refuters agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ownerder, execcmp and wdcmp show a fixed recovered owner with no zero check; ovowner/ovwd vs control show any caller passes once recovery fails; no1271 and dispatch rule out other paths"
  claims: "85bb9455633c71594abeff23d73afc0b1b442d8305dbe0764c4c7bfcd214e735"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "e9da8960ce523ddb51594f60e7e327d5dde9ad7736ef824970e8a6c1b0eef610"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner recovered from slots 0-2 with no zero check (ownerder, execcmp); no setter or ERC-1271; owner has no code; only the owner can sign calls or withdraw, so only the holder loses"
  claims: "438f4de0c40b789896801ac3803dd9b433bb74f716260ea0d19bd5822921f455"
related: []
---

## What happens

This contract runs calls and sends out its ETH only on an ECDSA signature of one fixed owner key; no function replaces that key. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [The code](https://etherscan.io/address/0x6b6cde165a6cbedc227b0c447fe16ce85b56669a#code) takes its owner from a signature fixed at deployment and compares each signer with it, with no zero check.
- [The code](https://etherscan.io/address/0x6b6cde165a6cbedc227b0c447fe16ce85b56669a#code) has eight functions and a fallback; none writes the owner, and none asks a signer with code through ERC-1271.

## Reviewer notes

### Mechanism

Disassembled bytecode. owner() is not stored: it is ecrecover(0xa2538e6a...7f14, v=slot0, r=slot2, s=slot1), the three slots written by the constructor; offline recovery gives 0x3ef438c34ce51a697a24247fe033c4562c94f0fd. Fallback (calldata >= 117 bytes): reads r, s, v, nonce and a relayer address from calldata, requires CALLER == relayer and used[nonce] (slot 3 mapping) unset, hashes encodePacked(chainid, this, relayer, nonce, rest) with the eth_sign prefix, requires ecrecover == owner(), marks the nonce, then runs each packed (2-byte length, 20-byte target, data) entry as a CALL with value 0 and all gas (0x1f3). A failed check only logs. 0x56c91c6f(bytes32,bytes32,uint8,bytes32,address): requires CALLER == the address argument, hashes encodePacked(chainid, this, caller, nonce, 'w'), requires an unused nonce and ecrecover == owner() (else revert 0x5cd5d233), then sends SELFBALANCE to owner() (0x734). The only SSTOREs (0x5ad, 0x935) mark nonces. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing. Stand-in: slot 0 (v) set to 0 makes the precompile return nothing; owner() then reads zero and 0x56c91c6f with a zero signature from any caller succeeds; today it reverts 0x5cd5d233. Holds 150,000,000 wei.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the owner: CALLER is compared only with the relayer named in the signed message (0x413) or the withdraw argument (0x672), never with the owner.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent and the code has no EXTCODESIZE or EXTCODEHASH.
- Ruled out: a fixed gas amount on the recovery: all three STATICCALLs to the precompile pass GAS (0x541, 0x899, 0x9b0), so nothing breaks with nobody migrating.
- Ruled out: a token with a permit, as the old note said: totalSupply returns the constant 0, decimals 18, and the code has no transfer, balanceOf or permit selector.
- Ruled out: a proxy or upgrade: no DELEGATECALL and no SELFDESTRUCT in the code; the owner's slots have no writer.

### Questions

- Which tokens has this address ever received (ERC-20, ERC-721, ERC-1155), and what does it hold of each at block 26,438,999? Without that list the card does not say it holds nothing.
- Has this contract ever run a signed call or withdrawal? Count its logs with topic 0xc844f5305195f29489ff13d35e268904b855970284ef0c8d85f1ce917be4cc74 (one per call it runs) up to block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
