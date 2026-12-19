---
id: variant-12ce8670-rotate-signer-before-migrating
format: 2
title: Variant presale voucher key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale vouchers fail once the stored signer's account takes real code; a team address can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  name: Variant
  code: verified
  code_url: https://etherscan.io/address/0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1c490de6383d3f5d422af3fac778799f97b1314'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Replace the voucher signer with setSigner before that key's account moves to real code, if the presale reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  file: contracts/Variant.sol
  line: 97
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the voucher is valid only when ECDSA recovers the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: voucher
  source: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  file: contracts/Variant.sol
  line: 76
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: presaleMint requires a voucher from the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  file: contracts/Variant.sol
  lines:
  - 115
  - 117
  has: signer = _signer;
  says: setSigner, gated by onlyDevOrTeam, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: devs
  source: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  file: contracts/Variant.sol
  line: 23
  has: require(msg.sender == 0xa1c490DE6383d3F5d422AF3FAC778799f97b1314 || msg.sender == 0x9126d1FD494d88239145A8b5b3418D2E5aC2D53b);
  says: onlyDevOrTeam admits two constant addresses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dev-live
  nonce: '0xa1c490de6383d3f5d422af3fac778799f97b1314'
  min: 49
  says: the first team address has sent transactions and is live
  for:
  - action
- id: signer
  storage: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  slot: 16
  is: '0x00000000000000000000000093bee5bd574d8962cc1e3d29580991ebee2ff8d6'
  says: the stored voucher signer
  for:
  - what
- id: signer-code
  code: '0x93bee5bd574d8962cc1e3d29580991ebee2ff8d6'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: presale
  call: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  fn: isPresaleActive()(bool)
  is: false
  says: the presale is off
  for:
  - what
- id: supply
  call: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  fn: totalSupply()(uint256)
  is: 3333
  says: 3,333 tokens are minted
  for:
  - what
- id: max
  call: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  fn: MAX_SUPPLY()(uint256)
  is: 3333
  says: the cap is 3,333, reached
  for:
  - what
- id: reopen-presale
  source: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  file: contracts/Variant.sol
  lines:
  - 111
  - 113
  has: isPresaleActive = _isPresaleActive;
  says: the team addresses can turn the presale back on
  for:
  - what
- id: reopen-supply
  source: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  file: contracts/Variant.sol
  lines:
  - 106
  - 108
  has: MAX_SUPPLY = _newSupply;
  says: the team addresses can raise the cap
  for:
  - what
- id: no1271
  bytecode: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271b
  bytecode: '0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12ce8670, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Variant (verified): the presale mint (lines 76, 97) accepts only vouchers signed by the stored
    key in slot 16 (no code, never sent a transaction), with no ERC-1271 selector in either form. Either of two
    fixed team addresses (no code; one has sent 49 transactions) can replace it with setSigner. The presale is dormant
    at the block (off, cap of 3,333 reached), but the same addresses can reopen it and raise the cap; the card states
    this. The open public sale is a separate phase on its own terms. Migration notice under PQ-17, INFORMATIONAL
    (re-rated from the study''s LOW). The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Variant.sol 76/97 voucher must ECDSA-recover the slot-16 signer; setSigner (115-117) gated to two constant team addresses, one live (nonce 49); presale off and supply at cap, reopenable"
  claims: "0757e8f2b190339b19e6ae9c575018c4f99b1262b6e8a474c049b1d2bb2252bf"
related: []
---

## What happens

Variant's presale mints only with a voucher that the stored signer key signed with ECDSA. If that key's account takes real code, vouchers stop working; an EIP-7702 delegation keeps working. The presale is off and all 3,333 tokens are minted, but two team addresses can reopen it.

## Evidence

- [presaleMint](https://etherscan.io/address/0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9#code) requires the stored signer to be the address ECDSA recovers from the voucher.
- [setSigner](https://etherscan.io/address/0x12ce8670bf6a071a9d1a6518ef96923dd1c070d9#code) lets either of two fixed team addresses replace the signer.

## Reviewer notes

### Mechanism

presaleMint (Variant.sol lines 64-80) requires isPresaleActive, the supply cap, payment and msg.sender == _address, then hashes _address and requires _verifySignature(signer, hash, _voucher) (line 76), which compares the stored signer with ECDSA.recover of the eth-signed hash (line 97). The signer sits in slot 16 (0x93bee5bd574d8962cc1e3d29580991ebee2ff8d6, no code, nonce 0). setSigner (lines 115-117) is gated by onlyDevOrTeam, two constant addresses (line 23): 0xa1c490de... (nonce 49, also owner) and 0x9126d1fd... (nonce 0, presumed live). At the block the presale is off and totalSupply equals MAX_SUPPLY (3,333); setIsPresaleActive and setSupply (same modifier) can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 1626ba7e nor 0b135d3f; _verifySignature only compares the recovered address.
- Ruled out: path closed for good: the presale flag and the supply cap both have setters callable by the two team addresses, one of which sent 49 transactions.
- Ruled out: a rated issue: no replay is listed, the recovery goes through OpenZeppelin ECDSA with all gas forwarded, and buyers' vouchers are not acted on before minting; the team can already void them with setSigner.
- Ruled out: direct path: mintPublic mints without a signature while the public sale is on, but it does not reproduce the presale allowlist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
