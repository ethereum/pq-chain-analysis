---
id: naivenekos-5bb20427-fixed-signer
format: 2
title: Presale mint signature stops if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  name: NaiveNekos
  code: verified
  code_url: https://etherscan.io/address/0x5bb20427928dbd6f1235e656e136a50cf235bb65#code
  copies: 1
  upgradeable: 'no'
  admin: '0x54aaeead4de470bea98e790f18b381323c35eee2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the verifier's account plain, or run no further presale here once it takes real code."
evidence_level: source
checks:
- id: name
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: the contract line names NaiveNekos
  line: 19
  has: contract NaiveNekos is ERC721A, Ownable, ReentrancyGuard {
  for:
  - name
- id: decl
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: the verifier address is stored in a private variable
  line: 30
  has: address private _verifier;
  for:
  - what
- id: ctor
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: the constructor assigns the verifier
  line: 41
  has: _verifier = verifier;
  for:
  - action
  - what
  - action
- id: recover
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: isWhitelisted compares the address recovered from the signature with the stored verifier
  lines:
  - 69
  - 71
  has: == _verifier;
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: presaleMint requires isWhitelisted to pass
  lines:
  - 54
  - 63
  has: if (!isWhitelisted(msg.sender, sig)) revert AccountNotWhitelisted();
  for:
  - evidence-1
  - justification
  - what
- id: presale
  call: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  fn: isPresaleActive()(bool)
  says: the presale check reads false at the block
  is: 'false'
  for:
  - what
- id: owner
  call: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  fn: owner()(address)
  says: the owner at the block
  is: '0x54aaEEAd4De470bea98e790f18B381323c35Eee2'
  for:
  - what
- id: slot
  storage: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000d'
  says: storage slot 13 reads the owner's address
  is: '0x00000000000000000000000054aaeead4de470bea98e790f18b381323c35eee2'
  for:
  - what
- id: scode
  code: '0x54aaeead4de470bea98e790f18b381323c35eee2'
  says: that address has no code at the block
  is: empty
  for:
  - what
- id: snonce
  nonce: '0x54aaeead4de470bea98e790f18b381323c35eee2'
  says: that address has sent 9 transactions
  is: 9
  for:
  - what
- id: okrun
  call: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  data: '0x9333b1e300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e3241611b93e56d7541ddc4f517e7a90b631e6cd29740617682f9877de601ba14cd4d57592bc58253b01b279506488a84ddfa5a23da68c08b3c54a6943e384401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5bb20427928dbd6f1235e656e136a50cf235bb65':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000d': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the presale start slot set to 0 and slot 13 set to a throwaway key's address, presaleMint passes for
    that key's signature
  is: 0x
  for:
  - justification
  - what
- id: badrun
  call: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  data: '0x9333b1e300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e3241611b93e56d7541ddc4f517e7a90b631e6cd29740617682f9877de601ba14cd4d57592bc58253b01b279506488a84ddfa5a23da68c08b3c54a6943e384401c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x5bb20427928dbd6f1235e656e136a50cf235bb65':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05332224'
  says: the same call with slot 13 left as it is reverts
  for:
  - justification
  - what
- id: startfn
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: startPresale is an onlyOwner function
  line: 125
  has: function startPresale(uint256 price) external onlyOwner {
  for:
  - action
  - what
  - action
- id: startguard
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: startPresale reverts when the public sale check is true
  line: 126
  has: if (isPublicSaleActive()) revert SaleInProgress();
  for:
  - what
- id: startset
  source: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  file: contracts/NaiveNekos.sol
  says: startPresale sets the presale start to the block time
  line: 128
  has: _presaleStart = block.timestamp;
  for:
  - what
- id: public
  call: '0x5bb20427928dbd6f1235e656e136a50cf235bb65'
  fn: isPublicSaleActive()(bool)
  says: the public sale check reads true at the block
  is: 'true'
  for:
  - what
- id: "who-sends"
  source: "0x5bb20427928dbd6f1235e656e136a50cf235bb65"
  file: "contracts/NaiveNekos.sol"
  line: 62
  has: "_safeMint(msg.sender, 1);"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5bb20427, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The presale signature must recover to a stored address; an address that
    takes real code no longer recovers.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: isWhitelisted compares to _verifier (ctor-set), slot 13 is the owner EOA (no code), presale reads false, startPresale is onlyOwner and guarded by public sale (true)."
  claims: "74ea001ed1881cb49ca1bb8e7065bea73ffbf32cf756bf751fad64af2e9f8fba"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness; the action rests on the checks that show the signer fixed in code"
  claims: "5b580756be659ba1f9d802dd0ca2d5fbd5596336d9de19d891a74b64e04c6d27"
related: []
---

## What happens

The presale mint needs an ECDSA signature of a verifier the constructor sets, which is the owner's address. If that account takes real code, presale mints fail and buyers can't make it vouch; an EIP-7702 delegation still works. The presale is off, and can't start while the public sale is on.

## Evidence

- [presaleMint](https://etherscan.io/address/0x5bb20427928dbd6f1235e656e136a50cf235bb65#code) requires the signature to recover to the stored verifier.

## Reviewer notes

### Mechanism

mint: presaleMint requires isWhitelisted. recover: isWhitelisted compares the recovered address with the stored verifier. decl, ctor: the verifier variable and its assignment in the constructor. okrun, badrun: changing only slot 13 decides whether a signature by that key passes. slot, owner, scode, snonce: the stored value, the owner, its code and nonce. presale: the presale check value. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: recover: lines 69-71 hold the whole of isWhitelisted, whose compare is the recovered address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the action was empty; filled (#6011).
