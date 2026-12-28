---
id: contract-1bb25464-fixed-signer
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
  address: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bb2546466e304b78437e722e6598fc99f9c8163#code
  copies: 2
  family: 03f27409ffa9842e574f3f33b4422f17
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: 'No function replaces the owner: move what it holds out and stop using it before the owner key''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: ownerfn
  bytecode: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  has: 5b60205f608060ff82541660025460015490604051927fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f148452868401526040830152606082015282805260015afa15610411575f519056
  says: the owner is computed by recovering a signature kept in slots 0 to 2 over a fixed hash
  for:
  - action
  - evidence-1
  - justification
  - notes
  - what
- id: cmp
  bytecode: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  has: 5f5173ffffffffffffffffffffffffffffffffffffffff806103c16107b4565b169116036103e9575f8080806103d56107b4565b47905af16103e1610606565b50156100d95700
  says: function 0x56c91c6f requires the recovered signer to equal the owner and then sends the whole ETH balance
    to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: fcmp
  bytecode: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  has: 5f5173ffffffffffffffffffffffffffffffffffffffff806109606107b4565b1691160361098357
  says: the fallback's relayed calls require the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: caller
  bytecode: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  has: 5b60413590606135338160601c0361098857
  says: the fallback requires the caller named in the signed data to be the sender; function 0x56c91c6f does the
    same with its last argument
  for:
  - what
- id: batch
  bytecode: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  has: 82873560601c5af1
  says: the fallback calls the target address read from the calldata with all gas
  for:
  - what
- id: owner
  call: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the owner the stored signature recovers to at the block
  for:
  - action
  - evidence-1
  - what
  - whose
- id: ownercode
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: the owner key has sent 3,700 transactions, so it is live
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  is: 150000000
  says: the ETH the contract holds at the block
  for:
  - whose
- id: slot0
  storage: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  slot: 0
  is: 27
  says: slot 0 holds the stored signature's v (27), the only slot the hypothetical below changes
  for:
  - evidence-2
- id: simowner
  call: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  fn: owner()(address)
  override:
    '0x1bb2546466e304b78437e722e6598fc99f9c8163':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical for EIP-8151 with real code at the owner: v set to 0 so the stored recovery returns nothing;
    owner() reads zero'
  for:
  - evidence-2
  - justification
  - what
- id: simpass
  call: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  override:
    '0x1bb2546466e304b78437e722e6598fc99f9c8163':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: ''
  says: 'same hypothetical: an invalid signature (r = s = 1, v = 0) from an arbitrary address passes 0x56c91c6f
    without reverting'
  for:
  - evidence-2
  - justification
  - what
- id: control
  call: '0x1bb2546466e304b78437e722e6598fc99f9c8163'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x56c91c6f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x5cd5d233'
  says: 'control, no override: today the same call reverts with BadSignature'
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bb25464, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/impact: impact None is wrong; after the owner migrates, owner() returns 0 and any invalid
    signature recovers to 0, so anyone passes: impact funds-loss; justification: ''every signed function needs it''
    fails after migration; the card should say the contract then accepts anyone, not that it refuses the key; what
    happens: the card should add that after migration anyone can relay calls from the contract and the ETH exit
    sends the balance to address 0 (the card was edited after this answer)'
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL (a key holder''s own migration notice): the owner is fixed
    at deployment by ecrecover over stored data and no function replaces it; every signed function needs the owner''s
    signature. Per the lead''s revised ruling, the card states that if the owner''s account takes real code the
    recovered owner and an invalid signature both read zero, so the signed functions accept anyone (impact funds-loss),
    backed by state-override checks with a control that reverts today; action: move holdings out and stop using
    it first, since no function replaces the owner. Refuter objections (impact, justification, what happens) resolved
    by that revision with the author''s override checks; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner fixed at deployment, no slot write replaces it; override checks show owner() reads zero and an invalid signature passes, while the same call reverts today"
  claims: "0649c87110f0731cd071581ce2b95009f8bc0f08e81765e4c412da42d60af723"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "531065aa175ceca4a859a3714fdc55810cb500194fad425a286298b1693021f8"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Junk signature passes once owner() reads zero (simowner, simpass vs control); cmp sends the balance only to owner(), so only the key holder loses (whose operator); a stranger sends."
  claims: "2229bfe9dc301dcfd484c91dd150ba5024750297704a4a7eb73bb40d87f33bac"
related: []
---

## What happens

It sends its ETH to its owner, or makes listed calls, for a caller with the owner's signature; the owner key is fixed. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1bb2546466e304b78437e722e6598fc99f9c8163#code): the owner is recovered from a stored signature, and each signed request must recover to it.
- [Bytecode](https://etherscan.io/address/0x1bb2546466e304b78437e722e6598fc99f9c8163#code): with the owner's recovery returning nothing, an invalid signature from any address pays out; today it reverts.

## Reviewer notes

### Mechanism

owner() (internal 0x7b4) is not stored: it STATICCALLs ecrecover with all gas on the constant hash 0xa2538e6a...7f14 with v = slot 0, r = slot 2, s = slot 1. The constructor writes slots 0-2 from its arguments (v=27) and requires a non-zero owner; owner() reads 0x3ef438c34ce51a697a24247fe033c4562c94f0fd at the block, an account without code. 0x56c91c6f(bytes32 r, bytes32 s, uint8 v, uint256 nonce, address to) requires to == msg.sender, hashes chainid || this || to || nonce || 0x77, refuses and then marks a used hash (mapping at slot 3), recovers the EIP-191 hash, requires it to equal owner(), and CALLs owner() with the whole balance. The fallback (117+ bytes, unknown selector) checks r(32) s(32) v(1) nonce(32) caller(20) the same way over calldata from byte 117, then CALLs each listed target (2-byte length, 20-byte target, data) with value 0 and logs the result; a failed check only logs an ETH-received event. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing. The override checks stand in for this by setting slot 0 (the stored v, 27) to 0, which makes the precompile return nothing for the stored signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path for the owner without a signature: both paths require the owner's signature even when the owner calls; the selectors are name, totalSupply, decimals, version, 0x56c91c6f, owner, symbol, used(bytes32), and the fallback.
- Ruled out: a way to replace the owner: the runtime has two SSTOREs (0x32d, 0x97e), both to the used-hash mapping; no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT; the tool reads it as not upgradeable.
- Ruled out: an ERC-1271 path: the only STATICCALLs are the three to precompile 1 (0x39c, 0x801, 0x93b).
- Ruled out: a fixed gas amount: all three recoveries pass GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a signed shortcut beside a direct call (the old root issue): there is no direct call for either act, so this is a fixed signer, not a lost shortcut.
- Ruled out: a token: totalSupply returns 0 and there is no balanceOf, transfer or permit selector; the old note's 'permit-like token' does not match the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
