---
id: contract-37afc79e-rotate-signer-before-migrating
format: 2
title: Falcon pass mint stops if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  code: bytecode
  code_url: https://etherscan.io/address/0x37afc79e5b7ad559d7821d3acc64b3a937296ceb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cce474fd90dcb5346abdfefca99925c16608f9f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 79
impact: liveness
action: Set a new signer with setSignerAddress before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: sig-ok
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  data: '0x7ba0e2e70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004183f9cd35de63bb855e373d10046671e32f537682eb06d5456cfae93fb606be937ca699e0f69e02e4ab72b56a25be833ff44afffec74c6e15a251cea7c00abf011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x65ccd068c907ef29527e2b9bed178178e4667c56'
  reverts_with: Address has already minted
  says: a past minter's signature from the current signer passes and stops only at the one-mint-per-address guard
  for:
  - evidence-1
  - what
- id: sig-bad
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  data: '0x7ba0e2e70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004183f9cd35de63bb855e373d10046671e32f537682eb06d5456cfae93fb606be937ca699e0f69e02e4ab72b56a25be833ff44afffec74c6e15a251cea7c00abf011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: 'the same signature sent by another address is refused: the signed message binds the minter'
  for:
  - what
- id: sig-slot
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  data: '0x7ba0e2e70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004183f9cd35de63bb855e373d10046671e32f537682eb06d5456cfae93fb606be937ca699e0f69e02e4ab72b56a25be833ff44afffec74c6e15a251cea7c00abf011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x65ccd068c907ef29527e2b9bed178178e4667c56'
  override:
    '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: 'with storage slot 9 replaced, the same signature is refused: the recovered address is compared with slot
    9'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  is: '0x0000000000000000000000000b94b3519f7cc828e9e47a9f1f4b3e4c7ac9a88d'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x0b94b3519f7cc828e9e47a9f1f4b3e4c7ac9a88d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: no1271
  selector: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call, so a signer with real code is never asked another way
  for:
  - evidence-1
  - justification
  - what
- id: rotate-tx
  tx: '0xc758ebcff7aa7df303dbc58b46c2efe23a20e23e6dcb0442c9d48022aa02cbce'
  to: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  ok: true
  says: the owner called setSignerAddress with the current signer
  for:
  - action
  - evidence-2
- id: slot-before
  storage: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  at: 23204070
  is: '0x000000000000000000000000c5f548ed2ce2ccfe47f6aea685053d2cf31c2de5'
  says: slot 9 held the earlier signer one block before
  for:
  - evidence-2
  - what
- id: slot-after
  storage: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  at: 23204071
  is: '0x0000000000000000000000000b94b3519f7cc828e9e47a9f1f4b3e4c7ac9a88d'
  says: slot 9 holds the new signer after setSignerAddress
  for:
  - action
  - evidence-2
  - what
- id: set-owner
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  data: '0x046dc1660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3cce474fd90dcb5346abdfefca99925c16608f9f'
  is: 0x
  says: the owner can call setSignerAddress at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  data: '0x046dc1660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: owner()(address)
  is: '0x3cce474fd90dcb5346abdfefca99925c16608f9f'
  says: the owner at the block
  for:
  - justification
  - what
- id: owner-eoa
  code: '0x3cce474fd90dcb5346abdfefca99925c16608f9f'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x3cce474fd90dcb5346abdfefca99925c16608f9f'
  is: 42
  says: the owner has sent 42 transactions
  for:
  - notes
- id: stage
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: stage2()(bool)
  is: true
  says: the sale flag is on
  for:
  - what
- id: supply
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: currentSupply()(uint256)
  is: 144
  says: 144 passes minted
  for:
  - what
- id: maxsupply
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: MAX_SUPPLY()(uint256)
  is: 200
  says: the cap is 200 passes
  for:
  - what
- id: price
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: mintPrice()(uint256)
  is: '1000000000000000000000'
  says: the mint price is 1,000 ETH
  for:
  - what
- id: price-tx
  tx: '0xe4a16fa673de3510013b353de97bcdcbf4564bf3354ee6d9708b9e47f5ae0a92'
  to: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  ok: true
  says: the owner set the price to 1,000 ETH at block 23,296,379
  for:
  - what
- id: supply-then
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: currentSupply()(uint256)
  at: 23296379
  is: 144
  says: 144 passes had been minted when that price was set, as many as at the block
  for:
  - what
- id: price-other
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: setMintPrice(uint256)
  args:
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: only the owner can change the price
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: withdraw-other
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: withdraw()
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: only the owner can withdraw the ETH minters pay
  for:
  - whose
- id: withdraw-tx
  tx: '0x4855d85371867da3812101038b17af58e8c4537aaeca6c973f57b20f8c7a9ca9'
  to: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  ok: true
  says: the owner withdrew the mint revenue
  for:
  - whose
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  is: 100000000
  says: the contract holds 1 HEX, the only token sent to it
  for:
  - notes
- id: own-nft
  call: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  is: 0
  says: the contract holds none of its own passes
  for:
  - notes
- id: sweep
  selector: '0x37afc79e5b7ad559d7821d3acc64b3a937296ceb'
  fn: recoverERC20(address,uint256)
  absent: true
  says: no ERC-20 recovery function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37afc79e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Falcon Lifetime Access NFT, unverified: mint passes the signature to ecrecover and compares with
    the signer in slot 9, with no ERC-1271 path; only the owner can replace it with setSignerAddress. Candidate
    INFORMATIONAL PQ-17 from bytecode, dormant: stage 2 is on and 144 of 200 minted, but the owner set the price
    to 1,000 ETH and nobody has minted since; the owner can lower it. whose operator: the contract holds 0 ETH and
    only the owner withdraws. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-slot and no1271 show mint trusts only the slot-9 ECDSA signer; set-owner/set-other show the owner can rotate it; stage, supply, price show the sale is open but dormant"
  claims: "5d247b2fca5cd621b45585f2682dae014f91cfd34edcee45ba6ed8249b7b11c3"
related: []
---

## What happens

This NFT mints a pass only with an ECDSA signature from one stored key that the owner can replace. The sale is open, 56 of 200 left, but the owner set the price to 1,000 ETH and can change it; no mint since. If the key's account takes real code, minting stops; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x37afc79e5b7ad559d7821d3acc64b3a937296ceb#code) accepts a mint signature only when it recovers to the address in storage slot 9, and has no ERC-1271 call.
- The owner [replaced the signer](https://etherscan.io/tx/0xc758ebcff7aa7df303dbc58b46c2efe23a20e23e6dcb0442c9d48022aa02cbce) with setSignerAddress; only the owner can call it.

## Reviewer notes

### Mechanism

mint(bytes) (selector 0x7ba0e2e7, payable) checks in order: the stage-2 flag, currentSupply below 200, a 65-byte low-s signature, ecrecover of a message that binds msg.sender against the address in slot 9, the per-address hasMinted flag, then msg.value at least mintPrice; it then mints the next id. setSignerAddress (0x046dc166), setMintPrice (0xf4a0a528), the stage-2 switch (0x0720efa8, sets the flag only) and withdraw (ETH to the owner) are onlyOwner (Ownable errors 0x118cdaa7). No other function mints. Read from bytecode and its selector list; no verified source exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for a signer with code: selector 0x1626ba7e is absent and the signature check compares only the ecrecover result with slot 9 (the override call).
- Ruled out: a closed path: the stage flag is on and 56 passes remain; the 1,000 ETH price makes it dormant but the owner, an account that has sent 42 transactions, can lower it at any time.
- Ruled out: a rated issue: no replay is recorded for this code and no gas amount is fixed in a call the change would break; a past signer migrating voids no signature another party relies on, since minters act at once.
- Ruled out: holdings: no ETH; 1 HEX was sent to it (Etherscan token list, a lead; balance read) and no ERC-20 recovery selector exists, which is not tied to the signed path; none of its own passes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
