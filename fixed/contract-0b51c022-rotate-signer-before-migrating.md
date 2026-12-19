---
id: contract-0b51c022-rotate-signer-before-migrating
format: 2
title: bvgs.io bag keys must be rotated before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a bag's key moves to real code; that key can first sign a switch to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  code: bytecode
  code_url: https://etherscan.io/address/0x0b51c022a24cf798a85d4327462ca7a161c77f64#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Rotate each bag's key to a fresh key, signed by the current key, before moving that key's account to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 5b60018501549091506001600160a01b03808316911614612c80576040517f8baa579f
  says: the recovered address is compared with the bag's stored key, and the call reverts with InvalidSignature
    otherwise
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 5b15611ade576001840180546001600160a01b03891673ffffffffffff
  says: after the signed check, action 0 with a non-zero address stores that address as the bag's key
  for:
  - action
  - evidence-2
  - justification
- id: rotate-entry
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 5f8152509050611c10858585855f86612b4356
  says: function 0xde037a13 calls the signed check with action 0, the key change
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller-owner
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 5b336128e485611f17565b6001600160a01b03161461290b5760405163
  says: the key change requires the caller to own the bag
  for:
  - evidence-2
- id: withdraw-eth
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 87875f600186612b43565b5f878152600f60205260409020548481
  says: the ETH withdrawal runs the signed check (action 1) before reading the bag's ETH balance
  for:
  - what
- id: withdraw-erc20
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 88885f600286612b43565b5f888152601060209081526040808320
  says: the token withdrawal runs the signed check (action 2) before reading the bag's token balance
  for:
  - what
- id: withdraw-nft
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 50610a178888885f600386612b4356
  says: the NFT withdrawal runs the signed check (action 3)
  for:
  - what
- id: no1271
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: key0
  call: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x803fae7d7e60ba0268823d9709ac00ae44f853e6'
  says: bag 0's stored key
  for:
  - evidence-3
  - what
- id: keycode
  code: '0x803fae7d7e60ba0268823d9709ac00ae44f853e6'
  is: empty
  says: bag 0's key has no code at the block
  for:
  - evidence-3
- id: owner0
  call: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: bag 0 belongs to a user account
  for:
  - whose
- id: tok0eth
  storage: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  slot: '0xf4803e074bd026baaf6ed2e288c9515f68c72fb7216eebdd7cae1718a53ec375'
  is: '0x0000000000000000000000000000000000000000000000000001153dc3ddec00'
  says: bag 0 holds 0.00030483 ETH of its owner's
  for:
  - whose
- id: supply
  call: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  fn: totalSupply()(uint256)
  is: '27'
  says: 27 bags exist
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  is: '8530540000000000'
  says: the contract holds 0.00853054 ETH
  for:
  - evidence-3
- id: payout
  bytecode: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  has: 516001600160a01b0386169187156108fc02918891818181858888f1
  says: 'the ETH withdrawal pays the recipient the caller names by the 2,300-gas transfer pattern, not to the
    key''s account'
  for:
  - what
- id: keyslot
  storage: '0x0b51c022a24cf798a85d4327462ca7a161c77f64'
  slot: '0xfd54ff1ed53f34a900b24c5ba64f85761163b5d82d98a47b9bd80e45466993c6'
  is: '0x000000000000000000000000803fae7d7e60ba0268823d9709ac00ae44f853e6'
  says: 'bag 1''s signing key is 0x803f…53e6; the holder''s 13 bags use four keys, none shared outside this holder'
  for:
  - what
- id: mint-key
  tx: '0x328c8db6280efc90eca0a3bbf834ba54f23a1cf79d85a9aadc263c66c73ab5af'
  ok: true
  says: 'bag 1''s mint was sent by the holder 0xa7a4…ed64, whose calldata names 0x803f…53e6, the key the bag
    still stores'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b51c022, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bvgs.io bags contract: each bag has its own stored ECDSA key; withdrawals and key
    changes need that key''s signature, with no ERC-1271 path, so a bag locks if its key''s account moves to real
    code before a key change. The old note named owner() as signer; it only sets image URIs. PQ-17, re-rated LOW
    to INFORMATIONAL as a migration notice, impact funds-locked. Fix: switch the bag key before migrating. Read
    from bytecode; candidate. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show every withdrawal and the key change pass one ecrecover compared with the bag's stored key, with no 1271; name() returns bvgs.io; key 0 has no code"
  claims: "527dc7e059bf4bd19495c64fd3c51e274c6d28a131b75528e1a4d3a13c34a006"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the new keyslot check and the Mechanism read against the whose-key question. The settlement holds: all 27 bags belong to one holder, whose bags 1-10 share key 0x803f...53e6 and 11-13 hold their own, and the family's other deployment (8a9b2d53, three owners) shows no key shared across owners, so the keys are the holder's own and the holder - the party who would lose - arranges the vouch. Who submits: the holder (the key change requires ownerOf, caller-owner). Nothing else locks: the ETH withdrawal pays a recipient the holder names (payout), so the 2,300-gas pattern bites nothing, and the recovery forwards all gas; every outgoing path runs the one signed routine."
  claims: "2d68462b93df9c2fce9fe81a4db829c0b11a9b381721aa74656de0c4bf6ec38e"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node re-read confirms the corrected mint-key tx: 0x328c8db6\u2026 was sent by the holder 0xa7a4\u2026ed64 with 0x803f\u202653e6 in its calldata and its receipt mints bag 1, the key keyslot shows the bag still stores."
  claims: "f5f62c8d7e2e91983e13243d6bb32b439ee89dd761227d448d2e963878f6c220"
related: []
---

## What happens

This contract keeps ETH, tokens and NFTs in bags, each an NFT with its own ECDSA key. Withdrawals and key changes need a signature that recovers to the bag's stored key. If that key's account moves to real code, the bag is locked; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0b51c022a24cf798a85d4327462ca7a161c77f64#code) compares the recovered signer with the bag's stored key and has no ERC-1271 path.
- The [bytecode](https://etherscan.io/address/0x0b51c022a24cf798a85d4327462ca7a161c77f64#code) replaces a bag's key only through that signed check, called by the bag's owner.
- Bag 0's [key](https://etherscan.io/address/0x803fae7d7e60ba0268823d9709ac00ae44f853e6) has no code; the contract holds 0.0085 ETH across 27 bags.

## Reviewer notes

### Mechanism

Unverified bytecode. Every outgoing path (ETH 0xd679d884 action 1, ERC-20 0x49aaaab0 action 2, NFT 0x0d84d420 action 3, 0x3a8b035a action 4) and the key change 0xde037a13 (action 0) jump to one routine (0x2b43). It builds keccak(stored key, this, tokenId, nonce, action, data), applies the eth_sign prefix, requires it to equal the supplied hash, recovers the signature with OpenZeppelin ECDSA (precompile 1 called with all gas), and requires the result to equal the bag's stored key (mapping slot 13, struct offset 1), else reverts 0x8baa579f. It then increments the bag nonce; for action 0 with a non-zero new address it stores that address as the bag's key. The key-change entry also requires msg.sender == ownerOf(tokenId). The ETH withdrawal pays the recipient the caller names by the 2,300-gas transfer pattern. The 13 bags of the one holder use four signing keys (bags 1 to 10 share 0x803f…53e6, bags 11 to 13 hold their own), all codeless accounts that have sent no transactions; each bag's mint transaction was sent by the holder with the key in its calldata (bag 1's tx is a check), so the keys are the holder's own. getActiveBvgsPublicKeyForToken returns the stored key to the bag's owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old note named owner() (0x4dbd742d...) as the signer: the Ownable owner only sets image URIs; the signer is each bag's own stored key.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: A fixed gas amount: the precompile call forwards all gas (GAS STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: A withdrawal without the key: every outgoing path seen in the bytecode goes through the same signed routine; deposit and mint functions only add value.

### Questions

- Who holds the bag keys: the 27 bags belong to one account (0xa7a45b3a..., an EIP-7702 delegated account), and the keys (for example 0x803fae7d...) have never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: reworked for the second reader's question: the mint transactions show each bag's owner sent its mint with the key in the calldata, so the keys are the holders' own; the move stands on that check.
