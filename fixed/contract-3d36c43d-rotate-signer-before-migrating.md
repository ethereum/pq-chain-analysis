---
id: contract-3d36c43d-rotate-signer-before-migrating
format: 2
title: NFT mint must replace its signer key before that key takes real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop if the signer key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349#code
  copies: 1
  upgradeable: 'no'
  admin: '0x185e6bd1299bbd020a614f4caa67870c1b2c8189'
value:
  usd: 5775
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSigner before the current signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  has: 5b6003549091506001600160a01b038083169116146105d0
  says: mint compares the recovered address with the signer kept in storage slot 3 and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: sigerr
  bytecode: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  has: '21736967'
  says: the code carries the !sig revert reason of the signer comparison
  for:
  - notes
- id: setsigner
  bytecode: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  has: 5b61048c61070c565b600380546001600160a01b0319166001600160a01b039290921691909117905556
  says: updateSigner runs the owner check and then writes the new signer into slot 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigner-sel
  selector: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  fn: updateSigner(address)
  says: the code has updateSigner(address)
  for:
  - notes
- id: no1271
  selector: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not call ERC-1271 for a signer with code
  for:
  - what
- id: signer
  call: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  fn: signer()(address)
  is: '0x102424f32dd34d015f039cda485634d514da0353'
  says: the stored signer key at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x102424f32dd34d015f039cda485634d514da0353'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  fn: owner()(address)
  is: '0x185e6bd1299bbd020a614f4caa67870c1b2c8189'
  says: the owner who can call updateSigner
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x185e6bd1299bbd020a614f4caa67870c1b2c8189'
  is: 41
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: nft
  call: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  fn: nftContract()(address)
  is: '0xf37795c4fd07796b4371f08c9567cee596df238f'
  says: the NFT contract this sale mints on
  for:
  - what
- id: nftname
  call: '0xf37795c4fd07796b4371f08c9567cee596df238f'
  fn: name()(string)
  is: The Uther Trunks
  says: the NFT collection's name on chain
  for:
  - what
- id: mint-tx
  tx: '0xd1021ccac2560adaafee8c271b99d0cb5c1765553a79a2ada022b546a06c54df'
  to: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  ok: true
  says: a buyer called mint with 0.35 ETH and a signature, and it succeeded
  for:
  - evidence-2
  - what
  - whose
- id: withdraw
  bytecode: '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  has: 156108fc029085906000818181858888f1935050
  says: ownerWithdraw sends the contract's ETH to an address the owner names
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349'
  is: '3200000000000000000'
  says: the sale holds 3.2 ETH of mint payments
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d36c43d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate on bytecode. The Uther Trunks sale mints
    only when the recovered address equals the stored signer in slot 3, with no ERC-1271 path; the owner (live,
    nonce 41) can replace it with updateSigner. The mint path is open (the sale holds MINTER_ROLE, 522 of 2,893
    minted, privateMint from the sale succeeds). The 3.2 ETH is the operator''s mint payments. The refuter agreed,
    with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered address with slot 3 (signer) and reverts !sig; updateSigner writes slot 3 behind the owner check; owner is a live EOA; mint tx succeeded."
  claims: "c9e928f2ac57b7fcaf4a0fb9d8b05d6c0cadd3c03e394685b5ff51a2b2514a08"
related: []
---

## What happens

This sale mints The Uther Trunks NFTs for ETH, and each mint needs a signature that recovers to the stored signer key. If that key's account moves to real code, every mint fails; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract's code](https://etherscan.io/address/0x3d36c43d96a0eb4e217423fcd9d66d9fe9d1e349#code) is unverified; it compares the recovered address with the stored signer, and an owner-only updateSigner replaces it.
- A [real mint](https://etherscan.io/tx/0xd1021ccac2560adaafee8c271b99d0cb5c1765553a79a2ada022b546a06c54df) paid 0.35 ETH with a signature from the stored signer key.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler's output. mint(address,uint256,uint256,uint256,bytes) (0xb49c99b8, payable) requires block.timestamp >= startTime or a whitelist flag for the recipient, msg.value >= quantity x unitPrice, hashes the recipient and a per-recipient cap as an eth_signed_message, recovers it with OpenZeppelin ECDSA (staticcall to the precompile with all gas), and reverts with !sig unless the result equals storage slot 3 (signer()). It then checks usersMinted plus quantity against the signed cap and calls the NFT contract to mint. updateSigner(address) (0xa7ecd37e) runs the onlyOwner check and writes slot 3. Owner is an EOA with 41 transactions. ownerWithdraw(uint256,address,address) is onlyOwner and sends ETH with a 2,300-gas transfer to an address the owner chooses, or tokens with transfer; the 3.2 ETH held are mint payments.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector isValidSignature(bytes32,bytes) is absent and the recovered address is compared directly with slot 3.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a direct path: no function mints without the signer's signature; the whitelist only lets a recipient mint before startTime and still needs the signature.
- Ruled out: the key being unset or already code: signer() is 0x102424f32dd34d015f039cda485634d514da0353, an account with no code and nonce 0, presumed live.
- Ruled out: a signature another party holds and acted on: a buyer pays only in the mint call itself, so a refused signature takes nothing from the buyer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
