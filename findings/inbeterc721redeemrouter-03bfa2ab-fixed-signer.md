---
id: inbeterc721redeemrouter-03bfa2ab-fixed-signer
format: 2
title: Signed redeem path trusts a stored key that must stay a plain account
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the redemption and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  name: InbetERC721RedeemRouter
  code: verified
  code_url: https://etherscan.io/address/0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: "Keep the redemption signer's account free of real code while redemption can reopen; an EIP-7702 delegation is fine."
evidence_level: source
checks:
- id: name
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 115
  has: contract InbetERC721RedeemRouter is Ownable
  says: the contract's declaration
  for:
  - name
- id: req
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 158
  has: require(verify(msg.sender, _amount, _seed, signature), "invalid signature");
  says: the signed redeem requires the check
  for:
  - what
- id: cmp
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 201
  has: return (recoverSigner(message, signature) == verifyAddress);
  says: the recovered address is compared with the stored address
  for:
  - evidence-1
  - justification
  - what
  - action
- id: ecdsa
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 211
  has: return ecrecover(message, v, r, s);
  says: the recovery is ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 139
  has: verifyAddress = _verifyAddress;
  says: the constructor stores the address
  for:
  - justification
  - what
  - action
- id: signer
  call: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  fn: verifyAddress()(address)
  is: '0x2b347850926bbeac92270d08771085e1a2f9af17'
  says: the stored address
  for:
  - what
- id: scode
  code: '0x2b347850926bbeac92270d08771085e1a2f9af17'
  is: empty
  says: it has no code
  for:
  - what
- id: snonce
  nonce: '0x2b347850926bbeac92270d08771085e1a2f9af17'
  is: 0
  says: it has sent no transaction
  for:
  - notes
- id: end
  call: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  fn: endTime()(uint256)
  is: '1685859185'
  says: the end time
  for:
  - what
- id: blk
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block time at the pinned block
  for:
  - what
- id: upd
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 143
  has: function update(uint _startTime, uint _endTime, uint _price) public onlyOwner {
  says: update sets the times and is owner-only
  for:
  - what
- id: owner
  call: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  fn: owner()(address)
  is: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
  says: the owner
  for:
  - what
- id: hdr
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 153
  has: function redeemBatchWithVerification(
  says: header of the signed redeem function
  for:
  - what
- id: endw
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 145
  has: endTime = _endTime;
  says: update writes endTime
  for:
  - what
- id: gate
  source: '0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f'
  file: InbetERC721RedeemRouter.sol
  line: 154
  has: require(startTime < block.timestamp && block.timestamp < endTime, "burn inactive");
  says: the function requires the block time below endTime
  for:
  - what
- id: ocode
  code: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
  is: empty
  says: the owner has no code
  for:
  - what
- id: onon
  nonce: '0xdd0669b6a7992d623d8f5fd441138b699360007a'
  is: 148
  says: the owner's transaction count
  for:
  - what
- id: "who-sends"
  source: "0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f"
  file: "InbetERC721RedeemRouter.sol"
  line: 158
  has: "require(verify(msg.sender, _amount, _seed, signature), \"invalid signature\");"
  says: "redeemBatchWithVerification acts for its sender: holders send it with the signature"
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
- who: r-0x03bfa2ab, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Recovered ECDSA signers are compared with an address set in the constructor;
    an account with real code stops matching. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: require at line 158, ecrecover compare at 201/211, constructor assigns verifyAddress (139), endTime gate (154) is closed now and onlyOwner update (143/145) can reopen it"
  claims: "2c6249bc0bafcc7e53b63396972950e95f0868764c7df81b5ebb5bf22a094d6c"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover to verifyAddress set only in constructor (lines 139, 201, 211), no setter; window closed since 1685859185, owner can reopen via update (line 143); signer no code; holders lose, unfixed third-party"
  claims: "88d597ee8425c64a93823087ab49d64e7668285e018121c58dd5d7f381b65b2c"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover to verifyAddress set only in constructor (lines 139, 201, 211), no setter; window closed since 1685859185, owner can reopen via update (line 143); signer no code; holders lose, unfixed third-party"
  claims: "012601c1db2d8582cb40d7f7639efb8291e25822884436e641d632587df28f5b"
related: []
---

## What happens

The router burns tokens and mints their redeemed copies only with an ECDSA signature from one key set at deployment. If its account takes real code, redemption can't run again and holders can't make it vouch. It closed in June 2023; the owner can reopen it.

## Evidence

- [recoverSigner](https://etherscan.io/address/0x03bfa2abac786dd59bd92c31c0d9c9573ef3403f#code) calls ecrecover and verify compares the result with the stored address.

## Reviewer notes

### Mechanism

req requires the signature check; cmp compares the recovered address with the stored one; ecdsa shows the recovery; ctor shows the constructor assignment; end and start guard the function. Amended text: holders need the key's signature and lose the redemption when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for verifyAddress: the verified source writes it only in the constructor (ctor); no other assignment exists in InbetERC721RedeemRouter.sol.
- Holders keep their tokens when redemption is refused: the burn and the mint happen in the same signed call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
