---
id: ido-70299db0-fixed-signer
format: 2
title: Private buys depend on an operator signer set in the constructor
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the private purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  name: IDO
  code: verified
  code_url: https://etherscan.io/address/0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x84ae5ca286019cd16547a8667f78700cb55e0769'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the operator's account free of real code while the private sale can reopen, or deploy a new sale with another operator."
evidence_level: source
checks:
- id: name
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 9
  has: contract IDO is Ownable, EIP712 {
  says: the contract is declared as IDO
  for:
  - name
- id: fn-header
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 96
  has: function privateBuy(
  says: the function is named privateBuy
  for:
  - what
- id: recover
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 112
  has: address signer = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - what
- id: compare
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 113
  has: require(signer == operator, "Signature is not valid");
  says: the recovered address must equal operator
  for:
  - evidence-1
  - what
  - action
- id: declared
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 49
  has: address private operator;
  says: operator is a private address variable
  for:
  - justification
- id: ctor
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 73
  has: operator = _operator;
  says: the constructor assigns operator
  for:
  - justification
  - what
  - action
- id: operator-slot
  storage: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  slot: '0x14'
  is: '0x000000000000000000000000ba553b61846382f8783992c65db07c2c792b6de9'
  says: the storage slot after the release times holds this operator address
  for:
  - justification
  - what
- id: operator-code
  code: '0xba553b61846382f8783992c65db07c2c792b6de9'
  is: empty
  says: the operator address has no code
  for:
  - justification
  - what
- id: operator-nonce
  nonce: '0xba553b61846382f8783992c65db07c2c792b6de9'
  is: 0
  says: the operator address has sent no transaction
  for:
  - what
- id: phase-read
  call: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  fn: isWhitelistPhase()(bool)
  args: []
  is: false
  says: the whitelist phase flag reads false
  for:
  - what
- id: phase-guard
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 82
  has: require(isWhitelistPhase,
  says: the whitelist sale modifier requires that flag
  for:
  - what
- id: buy-body
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  lines:
  - 96
  - 123
  has: "    function privateBuy(\n        uint256 amount,\n        bytes memory signature\n    ) external isWhitelistSaleOpen\
    \ onlyEOA {\n        require(\n            amount == WHITELIST_PRICE,\n            \"Invalid amount for whitelist\
    \ phase\"\n        );\n        require(whitelistCount < WHITELIST_LIMIT, \"Whitelist limit reached\");\n   \
    \     require(\n            !whitelistPurchased[msg.sender],\n            \"Already purchased in whitelist\"\
    \n        );\n        bytes32 digest = _hashTypedDataV4(\n            keccak256(abi.encode(_TYPEHASH, msg.sender,\
    \ amount))\n        );\n        address signer = ECDSA.recover(digest, signature);\n        require(signer ==\
    \ operator, \"Signature is not valid\");\n\n        whitelistCount++;\n        whitelistPurchased[msg.sender]\
    \ = true;\n        lockedTokensWhitelist[msg.sender] += amount / WHITELIST_TOEKN_PRICE;\n        lockedTimesWhitelist[msg.sender]\
    \ = block.timestamp;\n\n        usdtToken.transferFrom(msg.sender, address(this), amount);\n\n        emit Purchase(msg.sender,\
    \ amount, true);\n    }"
  says: 'the whole privateBuy body: modifiers, amount, count, per-user and signature requires'
  for:
  - what
- id: flip-header
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 143
  has: function flipWhitelistPhase() external onlyOwner {
  says: flipWhitelistPhase carries onlyOwner
  for:
  - what
- id: flip-body
  source: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  file: contracts/IDO.sol
  line: 144
  has: isWhitelistPhase = !isWhitelistPhase;
  says: it toggles the whitelist flag
  for:
  - action
  - what
- id: owner-read
  call: '0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed'
  fn: owner()(address)
  args: []
  is: '0x84Ae5ca286019cD16547A8667F78700cb55e0769'
  says: owner reads this address
  for:
  - what
- id: owner-code
  code: '0x84ae5ca286019cd16547a8667f78700cb55e0769'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x84ae5ca286019cd16547a8667f78700cb55e0769'
  is: 9
  says: the owner address has sent 9 transactions
  for:
  - what
- id: "who-sends"
  source: "0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed"
  file: "contracts/IDO.sol"
  line: 110
  has: "keccak256(abi.encode(_TYPEHASH, msg.sender, amount))"
  says: "privateBuy acts for its sender: allowlisted buyers send it with the signature"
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
- who: r-0x70299db0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signing key is set in the constructor, so it must stay an account without
    real code.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 113 and 73 and slot 0x14 (no code, nonce 0), isWhitelistPhase false, flip onlyOwner and owner EOA (nonce 9) back every sentence."
  claims: "d2dc15fe8cfee2e4799cfdf9bdde44952364a2558a25ca544211cc0da740177b"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateBuy recovers ECDSA and requires operator set only in constructor (lines 49, 73, 112-113), no setter; private phase off, owner can toggle (line 143); operator no code; buyers lose, unfixed third-party"
  claims: "458be04d6cd1d8d801a7996f26e8d524c960f827261e52bf91404dc2e5418948"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateBuy recovers ECDSA and requires operator set only in constructor (lines 49, 73, 112-113), no setter; private phase off, owner can toggle (line 143); operator no code; buyers lose, unfixed third-party"
  claims: "c9136a8414ef1dfae9df8d32fb83530696aa8db637d3028a196679b96bf0280c"
related: []
---

## What happens

privateBuy sells to listed buyers on an ECDSA signature from the operator set at deployment. If that account takes real code, private purchases fail and allowlisted buyers can't make it vouch; an EIP-7702 delegation keeps working. The private phase is off; the owner can turn it on.

## Evidence

- [Line 113](https://etherscan.io/address/0x70299db05a25fe9421a6c6f8b071b9ba5bef93ed#code) requires the recovered address to equal the operator.

## Reviewer notes

### Mechanism

Checks recover and compare show privateBuy recovering a signer and requiring it to equal operator; checks declared and ctor show where operator is declared and assigned; operator-slot, operator-code and operator-nonce read the operator; phase-read and phase-guard read the whitelist flag and the line that requires it. Amended text: allowlisted buyers need the key's signature and lose the private purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The path to a recovery through privateBuy needs the whitelist phase flag, which phase-read shows false at the block; phase-guard shows the line that requires it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
