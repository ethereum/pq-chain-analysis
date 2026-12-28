---
id: armorslays-31b74f48-fixed-signer
format: 2
title: ARMORSLAYS mint signer is fixed in the code and must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the signed mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  name: ARMORSLAYS
  code: verified
  code_url: https://etherscan.io/address/0x31b74f484cd6d0a9f810be7642080cf276befc31#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb704c7b1f02bf5defbf97e0b49301fbd17377243'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code (an EIP-7702 delegation keeps working), or open the public
  mint before it moves.
evidence_level: source
checks:
- id: const
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/EIP712Whitelist.sol
  line: 9
  has: address private constant SIGNER_ADDRESS= 0x6A1fC7fC5fa6D8b03694eA06a876ed73D4A99023;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-w
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/EIP712Whitelist.sol
  line: 30
  has: address signer = ECDSA.recover(digest, signature);
  says: verify recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match-w
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/EIP712Whitelist.sol
  line: 31
  has: bool isSigner = signer == SIGNER_ADDRESS;
  says: verify accepts only the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-p
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/EIP712Whitelist.sol
  line: 47
  has: address signer = ECDSA.recover(digest, signature);
  says: simpleVerify recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match-p
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/EIP712Whitelist.sol
  line: 48
  has: bool isSigner = signer == SIGNER_ADDRESS;
  says: simpleVerify accepts only the constant signer
  for:
  - evidence-1
  - what
- id: priv-mint
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/Csoft.sol
  line: 89
  has: require(simpleVerify(signature), "Invalid Signature");
  says: privateMint needs the signer's signature
  for:
  - what
  - whose
- id: wl-mint
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/Csoft.sol
  line: 108
  has: require(verify(msg.sender, nonce, price, startAt, endAt, signature), "Invalid Signatrue");
  says: whitelistMint needs the signer's signature for the buyer
  for:
  - what
  - whose
- id: toggle-pub
  source: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  file: contracts/csoft-production/Csoft.sol
  lines:
  - 134
  - 136
  has: function togglePublicSaleStatus() external onlyOwner {
  says: the owner can turn the public mint on
  for:
  - action
- id: private-on
  call: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  fn: privateSale()(bool)
  is: true
  says: the private sale is open at the block
  for:
  - what
- id: supply
  call: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  fn: tokenIdCurrent()(uint256)
  is: 111
  says: 111 tokens have been minted
  for:
  - what
- id: owner
  call: '0x31b74f484cd6d0a9f810be7642080cf276befc31'
  fn: owner()(address)
  is: '0xb704c7b1f02bf5defbf97e0b49301fbd17377243'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0xb704c7b1f02bf5defbf97e0b49301fbd17377243'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
- id: signer-code
  code: '0x6a1fc7fc5fa6d8b03694ea06a876ed73d4a99023'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - justification
  - what
- id: "who-sends"
  source: "0x31b74f484cd6d0a9f810be7642080cf276befc31"
  file: "contracts/csoft-production/Csoft.sol"
  line: 92
  has: "_safeMint(msg.sender);"
  says: "privateMint acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-31b74f48, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ARMORSLAYS (verified NFT): private and whitelist mints need a signature from a signer fixed as
    a code constant with no setter; not a proxy. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the signer
    must move its account to code; signer and owner have no code; 111 minted, private sale open, holds no ETH; the
    owner can open the public sale, which needs no signature). Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint/whitelistMint (Csoft.sol:89,108) need ECDSA.recover == constant SIGNER_ADDRESS (EIP712Whitelist.sol:9,30-31,47-48); signer has no code, private sale open"
  claims: "ab9675f63f68f80504c7685f9a1a1745a3f57e96018f8a21623e4dcd5f90f1f9"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint and whitelistMint recover via ECDSA and compare to constant SIGNER_ADDRESS (lines 9, 30-31, 47-48), no setter or proxy; private sale open at block; signer has no code; buyers lose, unfixed third-party"
  claims: "3fb82f5d70b084b5c2bc2be9907c8b192b7d25a341fe9a23efc7c6d5c2c30b49"
related: []
---

## What happens

ARMORSLAYS mints its private and whitelist sales only with a signature of one signer fixed in the code. At the block the private sale is open and 111 tokens exist. If that signer's account takes real code, signed mints stop. Allowlisted buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [verify and simpleVerify](https://etherscan.io/address/0x31b74f484cd6d0a9f810be7642080cf276befc31#code) recover with ECDSA and compare with the constant SIGNER_ADDRESS.

## Reviewer notes

### Mechanism

privateMint (Csoft.sol line 89) requires simpleVerify(signature); whitelistMint (line 108) requires verify(msg.sender, nonce, price, startAt, endAt, signature). Both (EIP712Whitelist.sol lines 17-50) recover the EIP-712 digest with ECDSA.recover and compare the result with the private constant SIGNER_ADDRESS 0x6A1fC7fC5fa6D8b03694eA06a876ed73D4A99023 (line 9). The contract has no proxy and no setter for the signer. The signer's account has no code and nonce 0 at the block. The owner (an account with no code) can turn on publicMint, which needs no signature, and airDrop. Amended text: allowlisted buyers need the key's signature and lose the signed mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify and simpleVerify have none.
- Ruled out: a way to replace the signer: it is a constant and the contract is not a proxy (tool facts).
- Ruled out: locked funds: the contract holds 0 ETH at the block, and withdraw() is callable by anyone and sends to a fixed wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
