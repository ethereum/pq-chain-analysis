---
id: contract-943c6aa7-rotate-signer-before-migrating
format: 2
title: NFT sale signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed sales stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  code: bytecode
  code_url: https://etherscan.io/address/0x943c6aa707bb05e7c11eca3797a0d71e57017170#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 88
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signing account moves to real code, if signed sales are to
  resume.
evidence_level: bytecode
checks:
- id: sigcmp
  bytecode: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  has: 5b814210610f88576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610f7f90611c6b565b60405180910390fd5b600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610fd8610fd2898989898989611037565b83611076565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the buy checks the deadline against the block time, then compares the recovered address with storage slot
    2
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - notes
- id: signer
  storage: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  slot: '0x2'
  is: '0x000000000000000000000000f1ec035a9fb2beaa1be2ccfffe09cc18cf76c733'
  says: the stored signer is 0xf1ec035a9fb2beaa1be2ccfffe09cc18cf76c733
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xf1ec035a9fb2beaa1be2ccfffe09cc18cf76c733'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: setsigner-store
  bytecode: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  has: 5b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner writes its argument into storage slot 2, the signer
  for:
  - action
  - evidence-1
  - justification
- id: setsigner-owner
  call: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-1
  - justification
- id: setsigner-other
  call: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  reverts_with: must call by owner
  says: anyone else calling setSigner is refused
  for:
  - notes
- id: owner
  storage: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  slot: '0x1'
  is: '0x000000000000000000000000f256281825d7a1c301d3961a1329456ba31edcc6'
  says: the owner in slot 1 is 0xf256281825d7a1c301d3961a1329456ba31edcc6
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 67
  says: the owner account has sent 67 transactions
  for:
  - action
  - justification
  - what
- id: mint-call
  bytecode: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  has: 5b6000600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905060008173ffffffffffffffffffffffffffffffffffffffff1663755edd17336040518263ffffffff1660e01b8152600401610498919061178c565b6020604051808303816000875af11580156104b7573d6000803e3d6000fd
  says: the buy calls mintTo(caller) on the contract in slot 3 and reverts if that call fails
  for:
  - what
- id: nft
  storage: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  slot: '0x3'
  is: '0x000000000000000000000000d443936a0c6cc480deaf00c547206b9d6a70a428'
  says: the NFT contract in slot 3 is 0xd443936a0c6cc480deaf00c547206b9d6a70a428
  for:
  - what
- id: nft-proxy
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  fn: proxy()(address)
  is: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  says: the NFT contract's minter is another address
  for:
  - what
- id: mint-refused
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  fn: mintTo(address)(uint256)
  args:
  - '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  from: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  reverts_with: must call by proxy
  says: the NFT contract refuses a mint from this sale contract at the block
  for:
  - what
- id: nft-owner
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  fn: owner()(address)
  is: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  says: the NFT contract's owner is the same account that owns the sale
  for:
  - what
- id: setproxy-owner
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  data: '0x97107d6d000000000000000000000000943c6aa707bb05e7c11eca3797a0d71e57017170'
  from: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 0x
  says: the NFT owner can call setProxy with this address at the block
  for:
  - what
- id: setproxy-other
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  data: '0x97107d6d000000000000000000000000943c6aa707bb05e7c11eca3797a0d71e57017170'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can call setProxy
  for:
  - notes
- id: withdraw-code
  bytecode: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  has: 600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166108fc479081150290604051600060405180830381858888f1
  says: withdraw sends the whole ETH balance to the owner in slot 1 with a 2,300-gas transfer
  for:
  - evidence-2
  - whose
- id: withdraw-guard
  call: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  data: '0x3ccfd60b'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  reverts_with: must call by owner
  says: only the owner can withdraw
  for:
  - evidence-2
  - whose
- id: withdraw-token
  selector: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  fn: withdrawToken(address,uint256)
  says: the code has withdrawToken(address,uint256)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  is: '48885470000000000'
  says: the contract holds 0.04888547 ETH
  for:
  - evidence-2
  - whose
- id: sale-tx
  tx: '0xade8e9aa26447b1cdd4f7546efc620f524ebd6c9986e5ff7477f3501afe86747'
  to: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  ok: true
  says: a signed buy that paid 0.04888547 ETH succeeded
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-943c6aa7, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; dormant, the owner can repoint the NFT''s
    minter; the owner can replace the signer.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buy compares ecrecover with slot-2 signer (sigcmp); owner-only setSigner works (setsigner-owner, live owner); dormant state read: NFT mintTo refuses this sale (mint-refused)"
  claims: "70cfbee10cd54f5e220d93b57a74cd29a8292620e56e75498a8976b126780167"
related: []
---

## What happens

This NFT sale mints for a buyer who brings an ECDSA signature from one stored signer, an account without code. It is dormant: the NFT now mints only for another minter, until its owner, the live account that also owns this sale, points it back here. If the signer takes real code, signed sales stop.

## Evidence

- The [contract's code](https://etherscan.io/address/0x943c6aa707bb05e7c11eca3797a0d71e57017170#code) compares the recovered address with the stored signer, which the owner can replace.
- Its one signed sale went through in [this transaction](https://etherscan.io/tx/0xade8e9aa26447b1cdd4f7546efc620f524ebd6c9986e5ff7477f3501afe86747); the owner can withdraw the 0.04888547 ETH it holds.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Selector 0x33d3732a (the buy) first checks that the signed deadline has not passed, rebuilds the signed message and recovers it with the ecrecover precompile (all gas forwarded), and requires the result to equal storage slot 2, the signer ('sign is error' otherwise). It then requires that the order id string is unused (mapping at slot 0, 'nft is exist'), takes payment (msg.value equal to the price when the token argument is this contract, else an ERC-20 transferFrom from the caller), calls mintTo(caller) on the NFT contract in slot 3 and reverts if that call fails, then marks the order id used. setSigner (0x6c19e783) writes slot 2 and setCreateAddress (0xe69f5f12) writes slot 3; both require the caller to be the owner in slot 1. withdraw (0x3ccfd60b) sends the whole balance to the owner with a 2,300-gas transfer; withdrawToken (0x9e281a98) and 0x4b0879fe send ERC-20 balances to the owner. The NFT contract in slot 3 lets only its stored proxy call mintTo, and that proxy is another address, so every buy here reverts at the block. Its owner can call setProxy to point it back here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the bytecode has no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a signature another party holds and relies on: a signature only lets a buyer pay for a mint before its deadline, and it is marked used once a sale goes through.
- Ruled out: the signed path as the only exit: the owner withdraws ETH and ERC-20 tokens directly, without a signature.
- Ruled out: the owner exit: withdraw pays the owner with a 2,300-gas transfer, so an owner that moves to real code must accept such a transfer or withdraw first; that is the owner's own key, not the signer's.
- Ruled out: the NFT contract's minter 0x03385d3614c2c07984e6a850dfaedd19e11693f2 runs other code (8,679 bytes, not this code) and is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
