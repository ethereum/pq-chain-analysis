---
id: contract-20072f1c-rotate-signer-before-migrating
format: 2
title: 0xLend NFT mint signer key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Minting works until the signer key's account takes real code; the owner can then set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  code: bytecode
  code_url: https://etherscan.io/address/0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45d0fd4661945a4fb5a324dd6c509b7d98644e1f'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new minting key with setRoot before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: mintcmp
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 61106c8185610b93565b6110b157
  says: mint calls the signer check at 0x0b93 and reverts when it fails
  for:
  - evidence-1
  - justification
  - what
- id: rootcmp
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 5b600c546000906001600160a01b0316
  says: the signer check loads the stored key from slot 12 to compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile with all gas
  for:
  - what
- id: setroot
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 5b6108dd61160c565b600c80546001600160a01b03
  says: setRoot runs the owner check at 0x160c and writes the new key to slot 12
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 5b6000546001600160a01b0316331461110657
  says: the check at 0x160c lets only the owner in slot 0 pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: root
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  fn: root()(address)
  is: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  says: the stored minting key
  for:
  - evidence-2
  - what
- id: rootcode
  code: '0xbd9a9ad5223a6bda6ba8027a7cdd305141258418'
  is: empty
  says: the minting key's account has no code yet
  for:
  - justification
- id: owner
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  fn: owner()(address)
  is: '0x45d0fd4661945a4fb5a324dd6c509b7d98644e1f'
  says: the owner who can replace the key
  for:
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0x45d0fd4661945a4fb5a324dd6c509b7d98644e1f'
  min: 10
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: setrootowner
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  data: '0x003ba1ed00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x45d0fd4661945a4fb5a324dd6c509b7d98644e1f'
  is: 0x
  says: the owner can call setRoot at the block
  for:
  - action
  - what
- id: setrootother
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  fn: setRoot(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
- id: priceopen
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  data: '0x70f93ede0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Price not correct
  says: a mint at level 0 passes the per-sender check and finds a price set, so minting is open
  for:
  - what
- id: minted
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  fn: totalNumberMinted()(uint256)
  is: '1'
  says: one NFT has been minted
  for:
  - what
- id: minttx
  tx: '0x2e890700744b329943c89d9f75740acf63d1931217ff64fa9826161c0630d9b2'
  to: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  ok: true
  says: a signed mint succeeded
  for:
  - evidence-2
- id: withdrawother
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  fn: withdraw()()
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can take the mint fees out
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  is: '100000000000000000'
  says: the contract holds 0.1 ETH
  for:
  - whose
- id: signedmint
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 6110e990848461198f56
  says: the signed mint, after its signature check, calls the mint routine at 0x198f
  for:
  - what
- id: ownermint
  bytecode: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  has: 5b610caf61160c565b610b8e83838361198f56
  says: a function runs only the owner check at 0x160c and then the same mint routine 0x198f, with no signature
  for:
  - what
- id: ownermintcall
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  data: '0x37075b0400000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x45d0fd4661945a4fb5a324dd6c509b7d98644e1f'
  is: 0x
  says: the owner's direct mint succeeds at the block without a signature
  for:
  - what
- id: ownermintother
  call: '0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b'
  data: '0x37075b0400000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused the direct mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-20072f1c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the owner can mint without a signature through 0x37075b04; the card should say the paid
    mint for users needs the signature, not that minting does; what-2: if the key''s account takes code, users''
    paid minting stops, but the owner can still mint directly; ''minting stops'' should be ''paid minting by users
    stops'' (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified 0xLend NFT: users'' paid mints need an ECDSA signature (all gas) from the stored root
    key 0xbd9a...8418 (no code, nonce 0), which the live owner replaces with setRoot. PQ-17, INFORMATIONAL. The
    refuter''s objection was accepted: the owner can also mint without a signature (0x37075b04, the same mint routine),
    so the card now says users'' paid mints need the signature and stop, with the refuter''s four checks added.
    Candidate (bytecode evidence).'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified 0xLend NFT: users' paid mints need an ECDSA signature (all gas) from the stored root key 0xbd9a...8418 (no code, nonce 0), which the live owner replaces with setRoot. PQ-17, INFORMATIONA..."
  claims: "d4bd1d61210af3441c4868d05bb8d4a9170f4bfe3dd5e7d80ef43fbc6fcee1ac"
related: []
---

## What happens

Users' paid mints of this NFT need a signature from one stored key, checked with ECDSA; the owner can also mint unsigned. One NFT is minted. If that key's account takes real code, users' paid mints stop. The owner can set a new key.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x20072f1c56c87d73cf86a1d99c2d36b0cbcd655b#code): mint compares the ECDSA signer with the stored key, and the owner-only setRoot replaces that key.
- [A mint](https://etherscan.io/tx/0x2e890700744b329943c89d9f75740acf63d1931217ff64fa9826161c0630d9b2) with a signature checked against the stored key succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler. mint(bytes,uint256,uint256) is payable: it takes a reentrancy lock, refuses a sender that already minted that level and type, requires a set price and msg.value at least the price, then calls the internal check at 0x0b93 (call site 0x1062-0x1070), which loads slot 12 (root) and compares it with ECDSA.recover of the hash; a mismatch reverts 'Not authorized to mint'. Then a 999-per-level cap and _mint. ECDSA.recover calls the precompile 0x01 with all gas (0x216c). setRoot(address) (0x08d5) runs onlyOwner (0x160c: slot 0 == CALLER) and writes slot 12. At the block: root() is 0xbd9a9ad5223a6bda6ba8027a7cdd305141258418, an account with no code and nonce 0 (it signs off chain only); owner() is 0x45d0fd4661945a4fb5a324dd6c509b7d98644e1f, an account with no code and nonce 10. Prices are set for levels 0-3 (a junk-signature mint with enough value reaches 'Not authorized to mint'; level 4 says 'Price not set'), no pause exists, so minting is open; totalNumberMinted is 1 and nobody called the contract in the 90 days to the block. withdraw() is onlyOwner and sends the balance (0.1 ETH, the one mint fee) to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the only STATICCALL in the code is the precompile call inside ECDSA.recover (0x216c), and the only CALL is withdraw's transfer; the contract's own isValidSignature(bytes32,bytes) checks against the same stored key and asks no signer.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS STATICCALL), so nothing breaks under the change by itself.
- Ruled out: a closed path: prices are set for levels 0-3 and no pause or sale window exists in the code; the path is open, though only one NFT was ever minted.
- Ruled out: copies: the dossier lists no other address running this code.
- Ruled out: project: the only name is the token name 0xLend NFT, which does not name a team, so project is left empty.
- Ruled out: separate from this notice: withdraw pays the owner with a 2,300-gas transfer, which an owner account with real code may refuse; this is not a signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
