---
id: joez-406f9881-rotate-signer-before-migrating
format: 2
title: JOEZ presale stops if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  name: JOEZ
  code: verified
  code_url: https://etherscan.io/address/0x406f988192efc35b710b67d97fb618ca083bd81f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7616c5684da47e33915173f1c28a417b7008b8e4'
value:
  usd: 632
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the presale signing key with setSignVerifier before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  file: /Users/jingsongdu/Documents/joez/joez-eth/contracts/JOEZ.sol
  line: 132
  has: require(ECDSA.recover(message, sig) == signVerifier, "Permission to call this function failed");
  says: a presale mint requires the ECDSA-recovered signer to equal the stored signVerifier
  for:
  - evidence-1
  - justification
  - what
- id: presale-gate
  source: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  file: /Users/jingsongdu/Documents/joez/joez-eth/contracts/JOEZ.sol
  lines:
  - 123
  - 124
  has: require(!_isSaleActive, "Cannot mint while main sale is active");
  says: the presale needs its flag on and the main sale off
  for:
  - evidence-2
- id: setter
  source: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  file: /Users/jingsongdu/Documents/joez/joez-eth/contracts/JOEZ.sol
  lines:
  - 86
  - 88
  has: function setSignVerifier(address verifier) external onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: server
  source: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  file: /Users/jingsongdu/Documents/joez/joez-eth/contracts/JOEZ.sol
  line: 118
  has: Server side signature authorizing user to use the presale
  says: the signature comes from the team's server
  for:
  - action
- id: withdraw
  source: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  file: /Users/jingsongdu/Documents/joez/joez-eth/contracts/JOEZ.sol
  lines:
  - 172
  - 174
  has: payable(msg.sender).transfer(balance);
  says: the owner withdraws the whole ETH balance
  for:
  - whose
- id: signer
  storage: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  slot: '0x13'
  is: '0x000000000000000000000000296f841b9b37ad28f2d40d17b22719bccd773ec1'
  says: the stored signing key at the block
  for:
  - what
- id: signer-code
  code: '0x296f841b9b37ad28f2d40d17b22719bccd773ec1'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  fn: owner()(address)
  is: '0x7616c5684da47e33915173f1c28a417b7008b8e4'
  says: the owner who can replace the key
  for:
  - action
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0x7616c5684da47e33915173f1c28a417b7008b8e4'
  is: 39
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: presale-on
  call: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  fn: getPreSaleState()(bool)
  is: true
  says: the presale flag is on at the block
  for:
  - evidence-2
  - what
- id: sale-off
  call: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  fn: getSaleState()(bool)
  is: false
  says: the main sale is off at the block, so the presale is open
  for:
  - evidence-2
  - what
- id: last-presale
  tx: '0x262ac2e89c0a2f28eb94c171dbb2d96aef929dd06bbcbdcc32814d889ce78385'
  to: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  ok: true
  says: the latest presale mint, at block 13,979,574
  for:
  - evidence-2
  - what
- id: sale-flip
  tx: '0xbd68c0092e37aa11551acc57436e458e4e4616b124b6a121a3cae8fe653ae8cf'
  to: '0x406f988192efc35b710b67d97fb618ca083bd81f'
  ok: true
  says: the owner's flipSaleState at block 16,223,652 that turned the main sale off
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x406f988192efc35b710b67d97fb618ca083bd81f'
  is: 350000000000000000
  says: the contract holds 0.35 ETH of mint proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-406f9881, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JOEZ (verified NFT): presale mints need a ticket signed with ECDSA by one stored key (an account
    with no code; no other signature path), and the owner, a live account with no code, can replace it with setSignVerifier.
    A key that takes real code stops presale mints until then: a migration notice (PQ-17), re-rated from the old
    LOW to INFORMATIONAL, impact liveness. The presale is switched on with 3,831 tokens left, but nothing was minted
    since January 2022. The 0.35 ETH is mint proceeds only the owner withdraws (operator). The refuter agreed. Read
    by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale requires ECDSA.recover == signVerifier (JOEZ.sol:132, slot 19 set, no code); owner-only setSignVerifier (86-88); presale on, sale off, 438 of 4,269 minted"
  claims: "77ba0d1b4bdc6fc0fa1ab1fb31f86b394acaa4ce51e1bb4a9f7ad7e3482d4183"
related: []
---

## What happens

JOEZ mints presale NFTs only to buyers who bring a ticket signed with ECDSA by one stored key. The presale is open at the block but unused for years. If that key's account takes real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mintPresale](https://etherscan.io/address/0x406f988192efc35b710b67d97fb618ca083bd81f#code) requires the ECDSA-recovered signer to equal the stored key; the owner replaces it with setSignVerifier.
- [Latest presale mint](https://etherscan.io/tx/0x262ac2e89c0a2f28eb94c171dbb2d96aef929dd06bbcbdcc32814d889ce78385); the owner later [turned the main sale off](https://etherscan.io/tx/0xbd68c0092e37aa11551acc57436e458e4e4616b124b6a121a3cae8fe653ae8cf), which reopens the presale.

## Reviewer notes

### Mechanism

mintPresale (JOEZ.sol, lines 119-138) needs the presale flag on and the main-sale flag off (lines 123-124), hashes msg.sender and tokenCount into an eth-signed message (line 131) and requires ECDSA.recover of it to equal signVerifier (line 132), a private stored address (slot 19, 0x296f841b9b37ad28f2d40d17b22719bccd773ec1 at the block: no code, nonce 0; the comment at line 118 calls it a server-side signature). setSignVerifier (lines 86-88, onlyOwner) replaces it; the owner is the EOA 0x7616c5684da47e33915173f1c28a417b7008b8e4 (nonce 39). At the block the presale flag is on and the sale flag off, so the path is open: the owner flipped the sale on in tx 0x85433ceb (block 13,979,787) and off again in tx 0xbd68c009 (block 16,223,652). Blockscout's transaction list for the address shows the latest mintPresale (selector 0x0d06ed72) at block 13,979,574 (tx 0x262ac2e8); the 2 calls in the 90 days to the block are safeTransferFrom. Supply: 438 of 4,269 minted. The 0.35 ETH held is mint proceeds that withdraw (lines 172-175, onlyOwner) sends to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mintPresale has none (line 132).
- Ruled out: a direct path for the same act: mint (lines 142-160) needs the main sale on, which only the owner can flip and which closes the presale (line 124); the reserve mint is exhausted (reserveMintCount 62 = 12 + 50, slot 23).
- Ruled out: path closed for good: the presale flag is on and the sale flag off at the block, and supply is not exhausted (438 of 4,269).
- Ruled out: the signing key gates nothing else; the owner key separately gates withdraw, which pays the owner with a 2,300-gas transfer (line 174): a possible migration notice for the owner's own account, not this row.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
