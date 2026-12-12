---
id: contract-a7876738-rotate-signer-before-migrating
format: 2
title: UNTLD NFT signed mints stop if its owner's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  code: bytecode
  code_url: https://etherscan.io/address/0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: mint-ok
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x194f52ac0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c663c80159a96ba16994a7ffdf40fa8c086ebbe1cef0ca1c3c86a601ec67147a47f1885e3e5121eff45de0e02de5b160982eb5addb2f8c478181691eb24a40788000000000000000000000000000000000000000000000000000000000000005068747470733a2f2f756e746c642e6d7970696e6174612e636c6f75642f697066732f516d517639624b6338357a6256736f4352516770644e6679504b723756726a45763153386e56506353777155416300000000000000000000000000000000'
  from: '0x14487ed2303e6c131460c97417374f82b9d1c154'
  override:
    '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'with the price set to zero, the 2022 buyer''s mint call with the owner''s signature still succeeds at the
    block: minting is open'
  for:
  - evidence-1
  - justification
  - what
- id: wrong-owner
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x194f52ac0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c663c80159a96ba16994a7ffdf40fa8c086ebbe1cef0ca1c3c86a601ec67147a47f1885e3e5121eff45de0e02de5b160982eb5addb2f8c478181691eb24a40788000000000000000000000000000000000000000000000000000000000000005068747470733a2f2f756e746c642e6d7970696e6174612e636c6f75642f697066732f516d517639624b6338357a6256736f4352516770644e6679504b723756726a45763153386e56506353777155416300000000000000000000000000000000'
  from: '0x14487ed2303e6c131460c97417374f82b9d1c154'
  override:
    '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000015555555555555555555555555555555555555555'
  reverts_with: Wrong signature
  says: 'the same call fails when the stored owner is another address: the recovered signer is compared with the
    stored owner'
  for:
  - evidence-1
  - justification
  - what
- id: wrong-buyer
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x194f52ac0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c663c80159a96ba16994a7ffdf40fa8c086ebbe1cef0ca1c3c86a601ec67147a47f1885e3e5121eff45de0e02de5b160982eb5addb2f8c478181691eb24a40788000000000000000000000000000000000000000000000000000000000000005068747470733a2f2f756e746c642e6d7970696e6174612e636c6f75642f697066732f516d517639624b6338357a6256736f4352516770644e6679504b723756726a45763153386e56506353777155416300000000000000000000000000000000'
  from: '0xb9fb5a84430f682ee9968e35d8ce73cf62ab1b0a'
  override:
    '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Wrong signature
  says: 'the same signature fails for another sender: the owner signs the buyer''s address'
  for:
  - evidence-1
  - what
- id: slot9
  storage: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000009'
  is: '0x000000000000000000000001da73e638c1caef2a8e52574f0c7f6e5543e98673'
  says: one slot holds the owner and the minting switch, which is on (01)
  for:
  - what
- id: price
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  fn: price()(uint256)
  is: 20000000000000000
  says: the mint price is 0.02 ETH
  for:
  - what
- id: no-price
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x194f52ac0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c663c80159a96ba16994a7ffdf40fa8c086ebbe1cef0ca1c3c86a601ec67147a47f1885e3e5121eff45de0e02de5b160982eb5addb2f8c478181691eb24a40788000000000000000000000000000000000000000000000000000000000000005068747470733a2f2f756e746c642e6d7970696e6174612e636c6f75642f697066732f516d517639624b6338357a6256736f4352516770644e6679504b723756726a45763153386e56506353777155416300000000000000000000000000000000'
  from: '0x14487ed2303e6c131460c97417374f82b9d1c154'
  reverts_with: Not enough ETH sent, check the price
  says: 'without payment the mint reverts: the price is checked before the signature'
  for:
  - what
- id: owner
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  fn: owner()(address)
  is: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  says: the owner whose signature the mint needs
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  min: 48
  says: 'the owner''s account has sent transactions: a live key'
  for:
  - evidence-2
- id: rotate
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0xf2fde38b0000000000000000000000005555555555555555555555555555555555555555'
  from: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  is: 0x
  says: the owner can hand ownership, and with it the signing key, to a new address
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0xf2fde38b0000000000000000000000005555555555555555555555555555555555555555'
  from: '0xb9fb5a84430f682ee9968e35d8ce73cf62ab1b0a'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can transfer ownership
  for:
  - action
  - evidence-2
- id: toggle
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x2373ac220000000000000000000000000000000000000000000000000000000000000000'
  from: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  is: 0x
  says: the owner can switch minting off with setIsPublicMintEnabled
  for:
  - what
- id: toggle-other
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x2373ac220000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb9fb5a84430f682ee9968e35d8ce73cf62ab1b0a'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can switch minting
  for:
  - what
- id: crossmint-slot
  storage: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x000000000000000000000000dab1a1854214684ace522439684a145e62505233'
  says: the Crossmint minter address stored in the contract
  for:
  - evidence-3
  - what
- id: crossmint
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x657a3599000000000000000000000000b9fb5a84430f682ee9968e35d8ce73cf62ab1b0a0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005068747470733a2f2f756e746c642e6d7970696e6174612e636c6f75642f697066732f516d664a73544d6f744e657a75345756644c356479714e346247667a63704b4e794678574b7a36714a5a3539576500000000000000000000000000000000'
  from: '0xdab1a1854214684ace522439684a145e62505233'
  is: 0x
  says: the Crossmint address mints a token for a buyer with no signature at the block
  for:
  - evidence-3
  - what
- id: crossmint-other
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x657a3599000000000000000000000000b9fb5a84430f682ee9968e35d8ce73cf62ab1b0a0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005068747470733a2f2f756e746c642e6d7970696e6174612e636c6f75642f697066732f516d664a73544d6f744e657a75345756644c356479714e346247667a63704b4e794678574b7a36714a5a3539576500000000000000000000000000000000'
  from: '0xb9fb5a84430f682ee9968e35d8ce73cf62ab1b0a'
  reverts_with: This function is for Crossmint only.
  says: no other sender can use the Crossmint path
  for:
  - what
- id: crossmint-tx
  tx: '0x2ca583cf6870110abcebc485df5d7deb047b4611167d5001b736402cbb451bb3'
  to: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  ok: true
  says: a real Crossmint mint without a signature
  for:
  - evidence-3
- id: mint-tx
  tx: '0x5f933dfee1f91b7cc4b0ba7be90c85b23d4352bd46c7381e3a7ea52f16572fcf'
  to: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  ok: true
  says: a real signed mint paying 0.02 ETH
  for:
  - whose
- id: withdraw
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x3ccfd60b'
  from: '0xda73e638c1caef2a8e52574f0c7f6e5543e98673'
  is: 0x
  says: the owner can withdraw the contract's ETH
  for:
  - whose
- id: withdraw-other
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  data: '0x3ccfd60b'
  from: '0xb9fb5a84430f682ee9968e35d8ce73cf62ab1b0a'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  is: 40000000000000000
  says: the contract holds 0.04 ETH
  for:
  - whose
- id: nft-self
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - notes
- id: no-1271
  selector: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: name
  call: '0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc'
  fn: name()(string)
  is: UNTLD
  says: the token's name on chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7876738, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17, liveness; owner-signed mint live, the
    owner can transferOwnership; not a duplicate of 0x0a2e128c.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Calls at the block settle it: an unmodified paid mint with the owner's signature succeeds (live), Wrong signature for another owner or sender, owner-only transferOwnership, Crossmint-only path"
  claims: "1269fed84349e4ebd0559f54d19db021409a2686b1e84e58601aebfa66c30f04"
related: []
---

## What happens

This UNTLD NFT mints to a buyer who pays 0.02 ETH and brings the owner's ECDSA signature of its address; minting is on, and only the owner can turn it off. If the owner's account takes real code, its signatures stop counting; one Crossmint address still mints without them.

## Evidence

- [mint](https://etherscan.io/address/0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc#code) recovers the signer of the buyer's address and file and reverts "Wrong signature" unless it is the owner stored in the contract.
- [transferOwnership](https://etherscan.io/address/0xa7876738fdb643a2d6b9ab22f5feefcfcd6ec9fc#code) lets the owner, an account without code at the block, move ownership and the signing key to a new address.
- [A Crossmint mint](https://etherscan.io/tx/0x2ca583cf6870110abcebc485df5d7deb047b4611167d5001b736402cbb451bb3) shows the second path: the stored Crossmint address mints for a buyer with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and backed by calls. mint(string,uint8,bytes32,bytes32) requires the switch in slot 9 (byte 20) to be on and msg.value to equal the price in slot 11, then hashes abi.encode(msg.sender, uri), applies the Ethereum signed-message prefix, calls the ecrecover precompile with all gas and reverts "Wrong signature" unless the result equals owner() (slot 9). It then mints the next id with the URI. There is no ERC-1271 branch. crossmint(address,string) mints without a signature, only for msg.sender equal to the address in slot 10, and also requires the switch. Owner-only functions: transferOwnership, renounceOwnership, setIsPublicMintEnabled, setMintPrice and withdraw, which sends the whole ETH balance to the owner with transfer (2,300 gas).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fault under EIP-8151 alone: the recovery forwards all gas (GAS before STATICCALL), and the dossier has no replay.
- Ruled out: a signature another party relies on later: the owner's signature is checked in the same call that mints and takes payment.
- Ruled out: funds locked by migration: withdraw sends ETH with a 2,300-gas transfer to the owner, but the owner can still call transferOwnership directly after migrating and withdraw from a new address.
- Ruled out: tokens held: Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfer to this address up to the block (a lead only); its own token balance is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
