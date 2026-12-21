---
id: grantrekthotel-5426916e-fixed-signer
format: 2
title: Raffle mints stop if the raffle signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the raffle key's account takes real code; minters who submit its vouchers cannot make
  it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  name: GrantrektHotel
  code: verified
  code_url: https://etherscan.io/address/0x5426916e354bec2f8fb44b979af2f4fd360594a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9060ba5aa64069b0946a87ac6923e130706e970'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the raffle signing key's account free of real code; a new key needs a new contract.
evidence_level: source
checks:
- id: recover
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  lines:
  - 76
  - 80
  has: return ECDSA.recover(
  says: verifySignature recovers the signer of (wallet, amount, nonce) with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  line: 63
  has: verifySignature(msg.sender, amount, nonce, signature) == _signer,
  says: raffleMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  line: 67
  has: _safeMint(msg.sender, amount);
  says: a passing raffleMint mints the tokens to the caller
  for:
  - evidence-1
  - what
- id: limit
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  line: 51
  has: _numberMinted(msg.sender) + amount <= 3,
  says: a wallet can mint up to three tokens
  for:
  - what
- id: ctor
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  line: 30
  has: _signer = signer;
  says: the constructor sets the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  slot: 10
  is: '0x00000000000000006e041105a890e406c5e76cde81ad83231f7661f900000065'
  says: slot 10 holds the signer 0x6e041105a890e406c5e76cde81ad83231f7661f9 beside teamMinted 101
  for:
  - action
  - evidence-2
- id: supply
  call: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  fn: totalSupply()(uint256)
  is: 248
  says: 248 tokens are minted at the block
  for:
  - evidence-2
- id: max
  call: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  fn: maxSupply()(uint256)
  is: 10000
  says: the cap is 10,000 tokens
  for:
  - evidence-2
- id: mint
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  lines:
  - 33
  - 42
  has: _safeMint(msg.sender, 1);
  says: mint gives the caller one token with no signature, one per wallet
  for:
  - evidence-3
  - what
- id: withdraw-owner
  source: '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  file: contracts/GrantrektHotel.sol
  lines:
  - 100
  - 101
  has: payable(msg.sender).transfer(address(this).balance);
  says: 'only the owner withdraws the whole balance: what the address holds is sale proceeds'
  for:
  - whose
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5426916e354bec2f8fb44b979af2f4fd360594a6'
  is: 0
  says: the address holds no ETH
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5426916e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address''s money is mint proceeds that only the owner withdraws, so whose is operator
    (or empty at $0), not users'' funds (the card was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GrantrektHotel: raffleMint accepts only vouchers from _signer, set in the constructor with no setter;
    minters send them; minting is open (248 of 10,000) and the unsigned mint still gives one per wallet. PQ-17 INFORMATIONAL
    with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Correction by the reader on the refuter''s
    objection: whose is operator (withdraw sends the whole balance to the owner, lines 100-101; 0 ETH held), with
    the refuter''s checks added.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. GrantrektHotel: raffleMint accepts only vouchers from _signer, set in the constructor with no setter; minters send them; minting is open (248 of 10,000) and the unsigned mint still gives one per wallet. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Correction by the reader on the refuter's objection: whose is operator (withdraw sends the whole balance to the owner, lines 100-101; 0 ETH held), with the refuter's checks added."
  claims: "3f52fab306bd2d03e24e3ad7f5070bf023f3805d02ef9c90ee2c641f6e231792"
related: []
---

## What happens

This NFT's raffle mint gives a wallet up to three tokens for a voucher signed by one key set at deployment. If that key's account takes real code, minters cannot make it vouch and raffle mints fail; the open mint of one token per wallet stays.

## Evidence

- [raffleMint](https://etherscan.io/address/0x5426916e354bec2f8fb44b979af2f4fd360594a6#code) mints to the caller only when the voucher recovers to the stored signer.
- [The constructor](https://etherscan.io/address/0x5426916e354bec2f8fb44b979af2f4fd360594a6#code) sets the signer, 0x6e04…61f9 in storage; 248 of 10,000 tokens are minted, so minting is open.
- [mint](https://etherscan.io/address/0x5426916e354bec2f8fb44b979af2f4fd360594a6#code) lets any wallet mint one token without a signature.

## Reviewer notes

### Mechanism

raffleMint (GrantrektHotel.sol, lines 45-68) checks the wallet limit of 3, the supply cap and the nonce, then requires verifySignature(msg.sender, amount, nonce, signature) == _signer (line 63); verifySignature (lines 70-81) is OpenZeppelin ECDSA.recover over the eth-signed hash of (wallet, amount, nonce). _signer is private and written only in the constructor (line 30); the contract has no setter and is not a proxy, so only a new deployment changes the key. Storage slot 10 packs teamMinted (101) with _signer = 0x6e041105a890e406c5e76cde81ad83231f7661f9, which has nonce 0 and no code at the block. Under EIP-8151 a signer account with real code makes recover return nothing unless that account vouches in the same transaction; the minters send raffleMint and cannot make the backend key's account vouch, so the amended text does not cover it. mint() (lines 33-43) mints one token per wallet with no signature, so a raffle winner can still get one token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: raffleMint has none (lines 62-65).
- Ruled out: a setter for _signer: the only write is in the constructor (line 30); the contract is not upgradeable.
- Ruled out: a closed path: totalSupply 248, maxSupply 10,000, teamSupply 1,000, teamMinted 101 at the block, so raffle mints still fit the cap.
- Ruled out: a break with nobody migrating: recovery goes through ECDSA.recover with all gas forwarded; no fixed gas amount.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
