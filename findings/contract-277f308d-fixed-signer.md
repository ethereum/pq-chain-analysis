---
id: contract-277f308d-fixed-signer
format: 2
title: RENGA NFT pool stops if its fixed price key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the listing or purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  code: bytecode
  code_url: https://etherscan.io/address/0x277f308d42c56dda9439fc0ebed98225b93bc367#code
  copies: 3
  family: 1d05e1e1b9653eb80a9391ff92888795
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the price key's account free of real code, or move listings to a pool whose price key can be replaced,
  before it migrates.
evidence_level: bytecode
checks:
- id: sig-cmp
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 855afa15801561207c573d6000803e3d6000fd5b5050506020604051035190507f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the result of the ecrecover call is compared with the constant 0x32da57e736e05f75aa4fae2e9be60fd904492726
    written in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg-typehash
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 600060017f395537e76dcb230984fc10f328a95df716a3205146e2e10a6b1405dc0a670593
  says: the signed hash uses the typehash of Message(bytes32 id,bytes payload,uint256 timestamp)
  for:
  - evidence-1
- id: price-check
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 5b6000610f657fd8559896fed737d1d0bfbdbd3c4a253e62f2852c075b40895b55a881477f075d61012c610f6085612bdf565b611e6d565b610f9b576040517f6eca2e4b
  says: the price function checks the message with a fixed id and a 300-second validity and reverts with InvalidMessage()
    when the check fails
  for:
  - evidence-2
- id: list-buy-entry
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 5b50610173610557366004612732565b6110a5565b61017361056a36600461279b565b61136d56
  says: the entries of selectors be8e132f and e33b6d68 jump to 0x10a5 and 0x136d
  for:
  - evidence-2
  - what
- id: list-calls-price
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 5b600480546040517fa007a3f60000000000000000000000000000000000000000000000000000000081528392309163a007a3f6916110e5
  says: the listing path at 0x10a5 calls this contract's own price function a007a3f6
  for:
  - evidence-2
  - what
- id: buy-calls-price
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 5b600480546040517fa007a3f60000000000000000000000000000000000000000000000000000000081528392309163a007a3f6916113ad
  says: the buying path at 0x136d calls this contract's own price function a007a3f6
  for:
  - evidence-2
  - what
- id: nft-const
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 7f000000000000000000000000394e3d3044fc89fcdd966d3cb35ac0b32b0cda91
  says: the NFT contract 0x394e3d3044fc89fcdd966d3cb35ac0b32b0cda91 is a constant in the code
  for:
  - what
- id: renga-name
  call: '0x394e3d3044fc89fcdd966d3cb35ac0b32b0cda91'
  fn: name()(string)
  is: RENGA
  says: that NFT contract is named RENGA
  for:
  - what
- id: renga-bal
  call: '0x394e3d3044fc89fcdd966d3cb35ac0b32b0cda91'
  fn: balanceOf(address)(uint256)
  args:
  - '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  is: 0
  says: the pool holds no RENGA NFTs
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: no-1271
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-upgrade
  selector: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - what
- id: signer-deleg
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  says: the signing key's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: last-update
  storage: '0x277f308d42c56dda9439fc0ebed98225b93bc367'
  slot: '0x5'
  is: '0x000000000000000000000000000000000000000000000000000000006332886b'
  says: slot 5, the pool's last-update time, reads 1664256107 (2022-09-27)
  for:
  - what
- id: "who-sends"
  call: "0x277f308d42c56dda9439fc0ebed98225b93bc367"
  data: "0xe33b6d68000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x6eca2e4b"
  says: "an account with no role gets as far as the message check (InvalidMessage): any account can bring the message"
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-277f308d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/activity: the card must say the pool is dormant: no listing or purchase since 2022-09-27
    (lastUpdatedAt, slot 5, written only by list and buy); action: empty; a migration notice must say what to do
    first: keep the price key''s account free of real code, or deploy a new pool with another key before migrating
    (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified, non-upgradeable RENGA NFT pool. Listing and buying need a price message signed by
    one key written in the code, 0x32da57e7…2726, recovered with all gas and with no ERC-1271 path. If that key''s
    account takes real code, both stop and nothing replaces the key: PQ-17 fixed-signer, a migration notice, INFORMATIONAL
    (was HIGH). Listers can still take their NFTs back with withdrawAll, which needs no signature. Corrections from
    the refuter: what-3 now says the pool''s last update (slot 5) was 2022-09-27, and the action, which was empty,
    now says to keep the key free of real code or move listings to a pool with a replaceable key; resubmitted. A
    candidate on bytecode evidence, with an open question on who holds the key.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-cmp, msg-typehash and price-check show both list and buy need the constant key 0x32da\u20262726 by ecrecover; no-upgrade and no-proxy show it cannot be replaced"
  claims: "8e7ef79752cb8675ad44fd628758a42ccdeefcceaf987d6105ea32d847a96ef7"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Price key is a code constant (no upgrade, empty proxy slot); the pool holds no NFTs or ETH, so only refused listings and buys are lost. Every part has a check in for; usd 0."
  claims: "e4ae5b7d60f4952ca2e099999f0157b06d834ecdc4bf93498fa252e1a3e39ccb"
related: []
---

## What happens

This pool sells RENGA NFTs at a price from a message that one key, fixed in its code, must sign. If that key's account takes real code, listing and buying stop and nothing replaces the key. Traders cannot make it vouch. It holds no RENGA NFTs or ETH; its last update was 27 September 2022.

## Evidence

- The [bytecode](https://etherscan.io/address/0x277f308d42c56dda9439fc0ebed98225b93bc367#code) recovers the price message's signer and compares it with the constant 0x32da57e7…2726.
- In the [bytecode](https://etherscan.io/address/0x277f308d42c56dda9439fc0ebed98225b93bc367#code), listing and buying both call the price check, which reverts unless the signature is valid and under 300 seconds old.
- The [signing key](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation at the block, which still recovers under the change.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Selector be8e132f (listing entries plus a signed message) jumps to 0x10a5 and e33b6d68 (payable buy of token ids plus a signed message) jumps to 0x136d; both make a CALL to this contract's own a007a3f6 with the message. a007a3f6 (0x0f2e) runs the message check at 0x1e6d with message id 0xd855...075d and a validity of 300 seconds, and reverts with InvalidMessage() (0x6eca2e4b) when it fails. The check rejects a message from the future or older than 300 seconds, takes v from a 64- or 65-byte signature, hashes keccak(Message(bytes32 id,bytes payload,uint256 timestamp) typehash, id, keccak(payload), timestamp) under the Ethereum Signed Message prefix, calls ecrecover (STATICCALL at 0x206b) and returns whether the result equals the PUSH32 constant 0x32da57e736e05f75aa4fae2e9be60fd904492726 (an immutable). The price then must match the expected currency (WRONG_CURRENCY) and be non-zero (PRICE_IS_ZERO); listing requires the lister to be the caller (UNAUTHORIZED) and moves RENGA NFTs (0x394e3d30..., an immutable) with safeTransferFrom; buying requires enough ETH (UNDERPAID). The check's entry 0x0f2e is referenced once, from the a007a3f6 dispatcher entry, and the selector is pushed only at those two self-calls. Amended text: traders need the key's signature and lose the listing or purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and no upgradeTo selector is present; the signer is a constant in the code, and the owner (0x5756326d..., nonce 150) has only ownership, rescuer and withdrawal functions, none of which writes a signer.
- Ruled out: the address being an implementation used only by proxies: it is a standalone contract with its own owner and pool state; the dossier names no copies or dependents.
- Ruled out: a fault that breaks by itself: the ecrecover STATICCALL forwards all remaining gas (GAS opcode before it), so the higher precompile price needs nobody to migrate.
- Who holds the key is not shown; the message format is Reservoir's oracle's. The pool was last updated on 2022-09-27 and holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
