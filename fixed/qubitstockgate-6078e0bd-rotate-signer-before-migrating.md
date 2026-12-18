---
id: qubitstockgate-6078e0bd-rotate-signer-before-migrating
format: 2
title: A signed call checks the signature against a stored signer account
status: candidate
severity: INFORMATIONAL
justification: A quote signature must come from the stored signer account; a signer address holding ERC-1271 code
  is not asked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  name: QubitStockGate
  code: verified
  code_url: https://etherscan.io/address/0x6078e0bd16adc8134b90627359972bcbc9d15196#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1af1ec8b0cf2f433925ec467a8841b9163672bb8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setQuoteSigner before the signer account takes real code.
evidence_level: source
checks:
- id: src-name
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: the contract is declared with this name
  has: contract QubitStockGate {
  line: 47
  for:
  - name
- id: src-head
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: bridgeStock takes the BridgeParams struct
  has: function bridgeStock(BridgeParams calldata p)
  lines:
  - 106
  - 107
  for:
  - what
- id: src-signer-decl
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: quoteSigner is a stored address
  has: address public quoteSigner;
  line: 50
  for:
  - action
  - what
- id: src-cost
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: nativeCost is a field of the struct
  has: uint256 nativeCost;
  line: 101
  for:
  - what
- id: src-branch
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: with nativeCost 0 the function takes the stock fee; otherwise it checks the quote
  has: if (p.nativeCost == 0) { feeStock = p.amount * stockFeeBps / 10_000; } else { require(block.timestamp <=
    p.deadline, "quote expired"); _verifyQuote(p); }
  lines:
  - 115
  - 120
  for:
  - evidence-2
  - what
- id: src-compare
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: the recovered address is compared with quoteSigner
  has: address rec = ecrecover(digest, v, r, s); require(rec != address(0) && rec == quoteSigner, "bad quote");
  lines:
  - 182
  - 183
  for:
  - evidence-1
  - justification
  - what
- id: src-setter
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: setQuoteSigner writes quoteSigner and carries the onlyOwner modifier
  has: function setQuoteSigner(address s) external onlyOwner { quoteSigner = s; }
  line: 225
  for:
  - action
  - evidence-3
- id: src-owner-mod
  source: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  file: contracts/QubitStockGate.sol
  says: the onlyOwner modifier requires the caller to be owner
  has: modifier onlyOwner() { require(msg.sender == owner, "not owner"); _; }
  line: 72
  for:
  - action
- id: trusted-real
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  fn: trustedBridge(address)(bool)
  args:
  - '0x9ec0e4a4c411493773e01e2abf4d42395788846b'
  is: true
  says: this bridge address reads trusted
  for:
  - notes
- id: signer-read
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  fn: quoteSigner()(address)
  is: '0xc4a5a1afF898EAAE46c18f5aDB99fd9F98C34D13'
  says: quoteSigner() reads this account
  for:
  - what
- id: signer-slot
  storage: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  slot: '0x2'
  is: '0x000000000000000000000000c4a5a1aff898eaae46c18f5adb99fd9f98c34d13'
  says: storage slot 2 holds the same account
  for:
  - notes
- id: signer-code
  code: '0xc4a5a1aff898eaae46c18f5adb99fd9f98c34d13'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xc4a5a1aff898eaae46c18f5adb99fd9f98c34d13'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner-read
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  fn: owner()(address)
  is: '0x1Af1Ec8b0CF2f433925EC467a8841b9163672Bb8'
  says: owner() reads this account
  for:
  - notes
- id: owner-code
  code: '0x1af1ec8b0cf2f433925ec467a8841b9163672bb8'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x1af1ec8b0cf2f433925ec467a8841b9163672bb8'
  is: 2
  says: the owner account has sent 2 transactions
  for:
  - notes
- id: own-key
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  data: '0xb5d20ae9000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412ce9d3777aeac7381178b39caef48c99776f4c10c08e9e2780c47a45652add476b22afb71c8ceb99bbb1203524c748d854bf442209b2986cd67e3d5954666f591b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6078e0bd16adc8134b90627359972bcbc9d15196':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000005df301dd7ecf5e81ddd441f98cf5d78b1831b10'
        '0x0e16b2ea6361b621147e3665023e5bcda79cc74a4270f6e75c6b5b8b212c97dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x00000000000000000000000000000000000000b1':
      code: '0x60205ff3'
  reverts_with: native fee too low
  says: with the stored signer set to a throwaway key, a call signed by that key passes the signature check and
    stops at a later fee check
  for:
  - justification
- id: other-key
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  data: '0xb5d20ae9000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412d1788b1c9c0d5a5c137e039199139aef72f10c63222074a67a73c093f9b671246b4393c70e0c33253ed42e78a15927f786853508c692cc9f7c62060ce5b0b991b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6078e0bd16adc8134b90627359972bcbc9d15196':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000005df301dd7ecf5e81ddd441f98cf5d78b1831b10'
        '0x0e16b2ea6361b621147e3665023e5bcda79cc74a4270f6e75c6b5b8b212c97dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x00000000000000000000000000000000000000b1':
      code: '0x60205ff3'
  reverts_with: bad quote
  says: the same call signed by another key reverts with bad quote
  for:
  - justification
- id: code-signer
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  data: '0xb5d20ae9000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412ce9d3777aeac7381178b39caef48c99776f4c10c08e9e2780c47a45652add476b22afb71c8ceb99bbb1203524c748d854bf442209b2986cd67e3d5954666f591b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6078e0bd16adc8134b90627359972bcbc9d15196':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000000000000000000000000000000000000000000c1'
        '0x0e16b2ea6361b621147e3665023e5bcda79cc74a4270f6e75c6b5b8b212c97dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x00000000000000000000000000000000000000b1':
      code: '0x60205ff3'
    '0x00000000000000000000000000000000000000c1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: bad quote
  says: with the stored signer set to an address whose code answers the ERC-1271 magic value, the call still reverts
    with bad quote
  for:
  - justification
  - what
- id: setter-owner
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  data: '0x56ce180a0000000000000000000000000000000000000000000000000000000000000009'
  from: '0x1Af1Ec8b0CF2f433925EC467a8841b9163672Bb8'
  is: 0x
  says: the setter call from the owner account does not revert
  for:
  - notes
- id: setter-stranger
  call: '0x6078e0bd16adc8134b90627359972bcbc9d15196'
  data: '0x56ce180a0000000000000000000000000000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000abc'
  reverts_with: not owner
  says: the setter call from another address reverts with not owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6078e0bd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A quote signature must come from the stored signer account; a signer address
    holding ERC-1271 code is not asked. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 182-183 compare ecrecover with quoteSigner (read 0xc4a5..., no code, nonce 0); own-key/other-key pair, ERC-1271 stub revert 'bad quote', owner-only setQuoteSigner all read."
  claims: "2ef93c6515ed24508904045b46da1f1b93769875a98acf1e4042918a4453eac6"
related: []
---

## What happens

With nativeCost not 0, bridgeStock recovers the quote signer and compares it with quoteSigner; with nativeCost 0 it takes the stock fee. A quoteSigner address that holds ERC-1271 code is not asked. The stored signer has no code and has sent no transaction.

## Evidence

- [Lines 182-183](https://etherscan.io/address/0x6078e0bd16adc8134b90627359972bcbc9d15196#code#F1#L182) recover the signer and require it to equal quoteSigner.
- [Lines 115-120](https://etherscan.io/address/0x6078e0bd16adc8134b90627359972bcbc9d15196#code#F1#L115): nativeCost 0 takes the stock fee; otherwise the quote check runs.
- [Line 225](https://etherscan.io/address/0x6078e0bd16adc8134b90627359972bcbc9d15196#code#F1#L225): setQuoteSigner replaces quoteSigner and carries the onlyOwner modifier.

## Reviewer notes

### Mechanism

bridgeStock branches on nativeCost (src-branch): 0 takes the stock fee, otherwise the quote check runs and compares the recovered address with quoteSigner (src-compare). A throwaway key set as signer passes that check and stops at a later fee check; another key gets bad quote; an address with ERC-1271 code in the slot is not asked (own-key, other-key, code-signer). setQuoteSigner carries onlyOwner (src-setter, src-owner-mod); owner reads an account with no code that has sent 2 transactions (owner-read, owner-code, owner-nonce). The stored signer reads as shown by signer-read and signer-slot. The bridge in trusted-real reads trusted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for a signer with code: code-signer shows an address with ERC-1271 code in the slot is not asked.

### Questions

- The calls ran with a stub bridge and a dummy token: whether a call with the real trusted bridge and a real token runs end to end today is not shown.
- Who holds the owner account's key is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
