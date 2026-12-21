---
id: contract-12b82431-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit but can still approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  code: bytecode
  code_url: https://etherscan.io/address/0x12b8243118dd9a2b114c008f7418f51728f935c5#code
  copies: 2
  family: 51ee9f4dfb47306fbd0d75647093b85d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: code
  code: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  is: contract
  bytes: 15237
  says: the address holds 15,237 bytes of contract code at the block
  for:
  - evidence-3
  - what
- id: slot10
  storage: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  slot: '0x0a'
  is: 0
  says: the initialized flag in slot 10 is unset and the authority is zero
  for:
  - evidence-3
  - what
- id: owner-zero
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address
  for:
  - evidence-3
  - what
- id: supply-zero
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is zero
  for:
  - evidence-3
  - what
- id: name-empty
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: name()(string)
  is: ''
  says: the token name is empty
  for:
  - evidence-3
- id: init-open
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: initialize(address,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000222222222222222222222222222222222222222200000000000000000000000012b8243118dd9a2b114c008f7418f51728f935c500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: initialize succeeds from an arbitrary sender at the block
  for:
  - evidence-3
  - what
- id: init-guard
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: initialize(address,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000222222222222222222222222222222222222222200000000000000000000000012b8243118dd9a2b114c008f7418f51728f935c500000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x12b8243118dd9a2b114c008f7418f51728f935c5':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000010000000000000000000000000000000000000000'
  reverts_with: ALREADY_INITIALIZED
  says: initialize reverts ALREADY_INITIALIZED once bit 160 of slot 10 is set
  for:
  - evidence-3
  - what
- id: sel-name
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: name()
  says: the runtime code has the ERC-20 name function
  for:
  - what
- id: sel-symbol
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: symbol()
  says: the runtime code has the ERC-20 symbol function
  for:
  - what
- id: sel-decimals
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: decimals()
  says: the runtime code has the ERC-20 decimals function
  for:
  - what
- id: sel-supply
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: totalSupply()
  says: the runtime code has the ERC-20 totalSupply function
  for:
  - what
- id: sel-balance
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: balanceOf(address)
  says: the runtime code has the ERC-20 balanceOf function
  for:
  - what
- id: sel-transfer
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: transfer(address,uint256)
  says: the runtime code has the ERC-20 transfer function
  for:
  - what
- id: sel-transferfrom
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: transferFrom(address,address,uint256)
  says: the runtime code has the ERC-20 transferFrom function
  for:
  - what
- id: sel-allowance
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: allowance(address,address)
  says: the runtime code has the ERC-20 allowance function
  for:
  - what
- id: permit-sel
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: permit-ok
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x3333333333333333333333333333333333333333'
  - 1
  - 2000000000
  - 27
  - '0x7a940ffea802fde72f451d2658888d380eb45aabfeabc7183d44720ef96cb845'
  - '0x0ede1d23c54d3ad3acea6cc4c683db66e4e1af01aa248931a6a015165ae0c5a8'
  is: 0x
  says: a permit signed by the holder named in the call succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4444444444444444444444444444444444444444'
  - '0x3333333333333333333333333333333333333333'
  - 1
  - 2000000000
  - 27
  - '0x7a940ffea802fde72f451d2658888d380eb45aabfeabc7183d44720ef96cb845'
  - '0x0ede1d23c54d3ad3acea6cc4c683db66e4e1af01aa248931a6a015165ae0c5a8'
  reverts_with: INVALID_SIGNER
  says: permit reverts INVALID_SIGNER unless the signature recovers the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-typehash
  bytecode: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-712 Permit type hash
  for:
  - evidence-1
  - what
- id: ecrecover-gas
  bytecode: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  has: 855afa
  says: the permit path calls the recovery precompile with GAS (all remaining gas)
  for:
  - what
- id: no-1271
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 isValidSignature(bytes,bytes)
  for:
  - what
- id: approve-sel
  selector: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: approve(address,uint256)
  says: the runtime code has approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-ok
  call: '0x12b8243118dd9a2b114c008f7418f51728f935c5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 5
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve returns true for a direct call from an account with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: clone-code
  code: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  is: contract
  bytes: 45
  says: the clone address holds 45 bytes of contract code
  for:
  - notes
- id: clone-delegate
  bytecode: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  has: 7312b8243118dd9a2b114c008f7418f51728f935c55af4
  says: the clone delegatecalls to this implementation address
  for:
  - notes
- id: clone-name
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: name()(string)
  is: EDEN EARTH DAO NOTE
  says: the clone runs this code as the token EDEN EARTH DAO NOTE
  for:
  - notes
- id: clone-supply
  call: '0x38ed58a367bec07499a6394f46a95a21e4da2a64'
  fn: totalSupply()(uint256)
  is: '760000000'
  says: the clone has a total supply of 760,000,000
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-12b82431, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL candidate card from bytecode evidence (unverified 15,237-byte
    token implementation): uninitialized at the block (slot 10 zero, owner zero, supply zero, empty name/symbol),
    initialize(address,bytes) 0xd1f57894 succeeds from any sender and sets bit 160 so a second call reverts; permit
    0xd505accf recovers ECDSA against the named holder with all remaining gas and no ERC-1271 path; direct approve
    0x095ea7b3 works; a holder whose account takes real code loses permit, EIP-7702 delegation still works. The
    in-use EIP-1167 clone 0x38ed58a3 has its own row added in review. Kept at evidence_level bytecode and status
    candidate.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks reproduce at block 26438999 from bytecode and chain reads: the unverified 15,237-byte token implementation is uninitialized with an open initialize(address,bytes), permit (0xd505accf) recovers ECDSA against the named holder with no ERC-1271 selectors, direct approve (0x095ea7b3) works, and the in-use clone is noted; candidate PQ-19 INFORMATIONAL notice is right."
  claims: "b5bd744debfd69de332e49af7f22969ba3c085fea51370ec1b21c49c80734d57"
related: []
---

## What happens

The contract is an uninitialized token implementation that anyone can initialize. Its permit sets an allowance when an ECDSA signature recovers the holder named in the call. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x12b8243118dd9a2b114c008f7418f51728f935c5#code) sets an allowance when an ECDSA signature recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x12b8243118dd9a2b114c008f7418f51728f935c5#code) sets the caller's allowance by a direct call, with no signature.
- [The contract](https://etherscan.io/address/0x12b8243118dd9a2b114c008f7418f51728f935c5#code) is an uninitialized implementation: its owner and supply are zero, and initialize is open to anyone.

## Reviewer notes

### Mechanism

At block 26,438,999 this address runs 15,237 bytes of unverified code. initialize(address,bytes) (selector 0xd1f57894) checks only bit 160 of slot 10; that slot is zero here, so the call succeeds from any sender: it sets slot 11 (beneficiary) to the first argument, decodes the bytes as (address lzEndpoint, address authoritySource, string name, string symbol, uint8 decimals), sets slot 12 to lzEndpoint, slot 10's lower 160 bits to authoritySource and slot 9 (owner) to owner() of authoritySource, writes name, symbol, decimals, chainid and the domain separator, then sets bit 160. With that bit set the same call reverts ALREADY_INITIALIZED. permit (0xd505accf) requires TIMESTAMP < deadline, builds the EIP-712 Permit digest with the holder's nonce (slot 8), calls the recovery precompile 0x01 with all remaining gas (DUP6 GAS STATICCALL, runtime bytes 855afa), requires the recovered address to be non-zero and equal to the holder argument (else INVALID_SIGNER), increments the nonce and sets allowance[holder][spender] = value. approve (0x095ea7b3) sets allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount: the recovery STATICCALL forwards GAS (runtime bytes 855afa at offset 0x2112), not a constant below 6,100, so this is not PQ-14.
- Ruled out: An implementation never usable on its own: initialize(address,bytes) succeeds from an arbitrary sender at the block (slot 10 is zero) and reverts ALREADY_INITIALIZED once bit 160 of slot 10 is set; the caller chooses the second decoded address and the owner becomes its owner().
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the runtime code; permit compares the ecrecover result directly with the holder argument.
- Ruled out: A stored or fixed signer: the recovered address is compared with the holder named in the call (a permit naming another address reverts INVALID_SIGNER), not with a key stored in the contract, so this is PQ-19, not PQ-17.
- Ruled out: Another copy: the EIP-1167 clone 0x38ed58a367bec07499a6394f46a95a21e4da2a64 delegatecalls to this address and runs EDEN EARTH DAO NOTE (ednEARTH, supply 760,000,000, owner 0xc7af29...); it has its own row signed-shortcut-lost|0x38ed58a367bec07499a6394f46a95a21e4da2a64, and this card is about the implementation address itself.
- Ruled out: The permit path is live at the block even before initialize: a valid EIP-712 permit signed by a fresh key succeeds at this address because DOMAIN_SEPARATOR() is computed from the empty name and chainid 1 when slot 6 does not match CHAINID.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
