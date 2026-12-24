---
id: contract-8eb51e21-fixed-signer
format: 2
title: Minting stops for good if the fixed mint key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  code: bytecode
  code_url: https://etherscan.io/address/0x8eb51e21c91ba49b736a8388775f4e33718856c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x022b060f076c79c8136b65cfd8f488ae83ef4fa2'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint key off real code (an EIP-7702 delegation keeps working); no function can replace it, so moving
  it ends minting.
evidence_level: bytecode
checks:
- id: mint-fn
  selector: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  fn: mint(address,string[],uint256,uint8,bytes32,bytes32)
  says: the code has the signed mint function
  for:
  - evidence-1
  - what
- id: signer-const
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 734aea7b69abb482e34bdd1d8c7a6b8dca44f6577514
  says: the recovered address is compared (EQ) with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 pushed
    from the code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: not-auth
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 75139bdd08185d5d1a1bdc9a5e9959081d1bc81b5a5b9d
  says: the code holds the revert reason "Not authorized to mint" (shifted 82 bits) that a mismatch raises
  for:
  - evidence-1
  - justification
  - what
- id: price
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 66354a6ba7a18000
  says: the code holds the price 0.015 ETH (15,000,000,000,000,000 wei) that mint multiplies by the token count
  for:
  - what
- id: fresh
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 61012c42
  says: mint subtracts 300 seconds from the block's timestamp to bound the signed timestamp
  for:
  - what
- id: counter
  storage: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  slot: 7
  is: 15
  says: the minted-token counter holds 15
  for:
  - what
- id: cap
  storage: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  slot: 10
  is: 300
  says: the supply cap that mint checks holds 300
  for:
  - what
- id: no-1271
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the mint key's account has no code at the block, so its signatures still count
  for:
  - action
  - justification
  - what
- id: signer-nonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the mint key has sent no transaction
  for:
  - notes
- id: pay-owner
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 73022b060f076c79c8136b65cfd8f488ae83ef4fa2
  says: mint sends the payment to the constant 0x022b…4fa2, the owner
  for:
  - whose
- id: pay-fee
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 73d17237307b93b104c50d6f83cf1e2db99f7a348a
  says: mint sends a share of the payment to the constant 0xd172…348a
  for:
  - whose
- id: owner
  call: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  fn: owner()(address)
  is: '0x022b060f076c79c8136b65cfd8f488ae83ef4fa2'
  says: the owner is 0x022b…4fa2
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  is: 0
  says: 'the contract holds no ETH: mint forwards the payments at once'
  for:
  - whose
- id: gas-all
  bytecode: '0x8eb51e21c91ba49b736a8388775f4e33718856c4'
  has: 5afa
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - notes
- id: "who-sends"
  tx: "0x402c04932d245c7e7e07ebf755028892e759d8114009caceb6da509b421b4ad5"
  to: "0x8eb51e21c91ba49b736a8388775f4e33718856c4"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8eb51e21, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Grumpy Robots NFT: mint needs a fresh signature from the constant key 0x4aea..5775,
    with no setter or ERC-1271; 15 of 300 minted. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key
    moves to real code; payments go straight to the owner and a launchpad. Refuter agrees. Candidate at bytecode
    level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires a fresh signature from constant 0x4aea..5775; no setter or ERC-1271; 15 of 300 minted"
  claims: "6fb25c08b00b8a88bd679b1ce10ecfb2b15a21409b59f6fb4ae8aa1db7a5d074"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "783f497cc685ca0a942a98673ce3e7cca28403f5a2a829f3c1fdb796f92960ad"
related: []
---

## What happens

Grumpy Robots sells NFTs at 0.015 ETH each, and each mint needs a fresh signature from one key fixed in its code. 15 of its 300 tokens are minted. If that key's account takes real code, minting stops for good. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [mint function](https://etherscan.io/address/0x8eb51e21c91ba49b736a8388775f4e33718856c4#code) compares the recovered signer with the constant 0x4aea…5775 and otherwise reverts "Not authorized to mint".
- The [code](https://etherscan.io/address/0x8eb51e21c91ba49b736a8388775f4e33718856c4#code) holds the key as a constant, not in storage, and asks no signer through ERC-1271.

## Reviewer notes

### Mechanism

mint(address,string[],uint256,uint8,bytes32,bytes32) is payable. It requires 0.015 ETH per token (PUSH7 0x354a6ba7a18000) and that the minted count (slot 7, now 15) plus the tokens stays within the cap (slot 10, now 300, set by the owner-only setMaxSupply). It recovers the signer with ecrecover (STATICCALL to the precompile with all remaining gas) and at 0x67f compares it with the constant 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775 (PUSH20 then EQ); a mismatch reverts "Not authorized to mint". It then requires the signed timestamp to be within 300 seconds of the block, mints, sends 5% of the payment to the constant 0xd17237307b93b104c50d6f83cf1e2db99f7a348a and the rest to the constant 0x022b060f076c79c8136b65cfd8f488ae83ef4fa2 (also owner()). The key is a code constant and the contract is not a proxy, so no function or upgrade can change it. signatureSignerMint (0x71ca8bd3) only returns a recovered address. Judged from the disassembly, with a decompiler's reading as a lead. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS (0x5afa), so the recovery's new price breaks nothing by itself.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a direct mint without a signature: the dispatcher's 21 selectors hold no other mint; the owner can change only the cap (setMaxSupply), reveal, burn and ownership.
- Ruled out: a closed path: 15 of 300 tokens are minted and the key 0x4aea…5775 has no code at the block, so a fresh signature still mints.
- Ruled out: the key is presumed live: it has sent no transaction (nonce 0), as a key that only signs off chain would.

### Questions

- Who holds the mint key 0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775: the collection's owner, or the launchpad whose address 0xd172…348a takes 5% of each mint?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
