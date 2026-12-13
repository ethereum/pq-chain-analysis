---
id: peepspassport-96596c8b-rotate-signer-before-migrating
format: 2
title: Peeps Passport signed mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  name: PeepsPassport
  project: peeps-club
  code: verified
  code_url: https://etherscan.io/address/0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e#code
  copies: 2
  family: 764e0daa9fd5984a8450e837037c1627
  upgradeable: 'no'
  admin: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
value:
  usd: 44
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signing server's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/Signable.sol
  line: 46
  has: return keccak256(data).toEthSignedMessageHash().recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with the signer account
  for:
  - evidence-1
  - justification
  - what
- id: modifier
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/PeepsPassport.sol
  line: 136
  has: signed(abi.encodePacked(msg.sender, nonce, quantity, expiry, price), signature)
  says: mintSigned requires a signature over the buyer, nonce, quantity, expiry and price
  for:
  - evidence-1
  - what
- id: server
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/PeepsPassport.sol
  line: 120
  has: A signed validation from the server.
  says: the signature comes from the team's server
  for:
  - action
- id: setsigner
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/Signable.sol
  lines:
  - 31
  - 33
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: airdrop
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/PeepsPassport.sol
  lines:
  - 147
  - 149
  has: function airdrop(address to, uint32 quantity) external onlyOwner {
  says: the owner mints passports without a signature
  for:
  - what
- id: withdraw
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/Payable.sol
  lines:
  - 41
  - 43
  has: function withdraw(address payable account, uint256 amount) public virtual onlyOwner {
  says: the owner withdraws the contract's ETH
  for:
  - whose
- id: withdraw-sel
  selector: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  fn: withdraw(address,uint256)
  says: the withdraw function is in the deployed code
  for:
  - whose
- id: team
  source: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  file: contracts/PeepsPassport.sol
  lines:
  - 4
  - 6
  has: https://peeps.club
  says: the verified source names Peeps Club as its project
  for:
  - project
- id: owner
  call: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  fn: owner()(address)
  is: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
  says: the owner that can call setSigner, airdrop and withdraw
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c'
  is: empty
  says: the owner is a key without code
  for:
  - notes
- id: signer
  call: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  fn: signer()(address)
  is: '0x94f3cac88e23a9a816c39bd48f588e0423838238'
  says: the signer is set
  for:
  - what
- id: signer-code
  code: '0x94f3cac88e23a9a816c39bd48f588e0423838238'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: state
  storage: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000060000000300000004'
  says: 'generalInfo: 4 minted, supply 3, transaction limit 5, paused false'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  is: '24600000000000000'
  says: the contract holds 0.0246 ETH
  for:
  - whose
- id: own-1155
  call: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  - '0'
  is: '0'
  says: the contract holds none of its own passports
  for:
  - notes
- id: mintsigned-tx
  tx: '0xa1b1bebe60bd95ebf82f4a127d3c3fbb61d8ee29cf8133b1274903aba522d85a'
  to: '0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e'
  ok: true
  says: a signed mint on 2022-07-29 paid 0.0246 ETH and succeeded
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-96596c8b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PeepsPassport 0x96596c8b (peeps-club, from the verified source''s https://peeps.club): mintSigned
    checks an ECDSA signature against the one stored signer 0x94f3 (no code, nonce 0), with no ERC-1271 path; the
    owner can replace it with setSigner. INFORMATIONAL PQ-17 migration notice. Path open: not paused, transaction
    limit 5, no supply cap on mintSigned; the public sale is unset but the owner can open it and airdrop without
    a signature. Holds 0.0246 ETH only the owner withdraws (whose operator). Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSigned checks ECDSA recover == stored signer (Signable.sol:46, no ERC-1271), setSigner is onlyOwner (31-33); at the block paused is false, signer set: path live"
  claims: "3ea1ecd76e5c29093e469a867e2e66e4e77fec813074660e15f29b43703363c3"
related: []
---

## What happens

Signed mints of this passport need an ECDSA signature from one stored signer key, which the owner can replace. The path is open: the contract is not paused and the signer is set. If the signer's account takes real code, signed mints fail until the owner sets a new signer; the owner can airdrop.

## Evidence

- The [verified source](https://etherscan.io/address/0x96596c8bfbad5a11c88ca91fbfbf83caa7cdda1e#code) recovers the mint signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x00fdf663b8fd151a5c3c8d528dc8a3f65cd5eb7c) can replace the signer with setSigner.

## Reviewer notes

### Mechanism

mintSigned (PeepsPassport.sol 123-140) runs notPaused, withinTxLimit, correctValue(price), useNonce(msg.sender) and signed(...). The signed modifier (Signable.sol 22-25) calls _verify, which hashes the data as an eth-signed message and compares OpenZeppelin ECDSA.recover with the stored signer (line 46). There is no ERC-1271 branch. setSigner (onlyOwner, lines 31-33) replaces the signer. Expiry and price are inside the signed data, so the server chooses them; mintSigned has no supply cap. At the block: paused is false (slot 6 = totalMinted 4, totalSupply 3, txLimitPlusOne 6, paused 0), signer 0x94f3...8238 (an account with no code and nonce 0), owner 0x00fd...eb7c (an account with no code). The public sale info is unset (slot 7 zero), so mintPublic is closed until the owner calls setPublicSaleInfo. The owner can mint without a signature through airdrop and airdropBatch, and withdraws ETH with withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify only compares the ECDSA recovery with the signer (Signable.sol line 46).
- Ruled out: proxy or unused implementation: the address is not a proxy and was used directly (signed mint tx 0xa1b1bebe… in block 15,234,550).
- Ruled out: token holdings: Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to the address up to the block; its own passport balance is 0; it holds 0.0246 ETH, equal to what the signed mint in tx 0xa1b1bebe... paid.
- Ruled out: a rated effect: no replay is listed and no gas amount is fixed in the code; nothing fails under the change unless the signer's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
