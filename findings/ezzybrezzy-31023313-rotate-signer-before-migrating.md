---
id: ezzybrezzy-31023313-rotate-signer-before-migrating
format: 2
title: Presale signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale passes only while the stored key is recoverable; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  name: EzzyBrezzy
  code: verified
  code_url: https://etherscan.io/address/0x31023313a0065991e41e1ed81cf93bb4e0544133#code
  copies: 1
  upgradeable: 'no'
  admin: '0x943d024ec68381ef705e99f015931e9a54b9db7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the stored presale signing key with the owner's setter before moving that key's account to real
  code.
evidence_level: source
checks:
- id: name
  source: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  file: contracts/EzzyBrezzy.sol
  line: 25
  has: contract EzzyBrezzy is ERC721A, Ownable {
  says: the contract is named EzzyBrezzy
  for:
  - name
- id: recover
  source: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  file: contracts/EzzyBrezzy.sol
  lines:
  - 139
  - 148
  has: whiteListSigningAddress ==
  says: the stored signing address is compared with the signer recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  file: contracts/EzzyBrezzy.sol
  line: 138
  has: if(state == Status.PRESALE) {
  says: the signature is required when the state is presale
  for:
  - evidence-1
  - what
- id: setter
  source: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  file: contracts/EzzyBrezzy.sol
  line: 59
  has: function setWhiteListSigningAddress(address _signingAddress) external onlyOwner {
  says: the owner can replace the signing address
  for:
  - action
  - justification
- id: owner
  call: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  fn: owner()(address)
  is: '0x943d024ec68381ef705e99f015931e9a54b9db7e'
  says: the owner at the block is a non-zero account
  for:
  - action
  - justification
- id: state
  call: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  fn: state()(uint8)
  is: 0
  says: the sale state is 0, the first (closed) value
  for:
  - what
- id: closed
  source: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  file: contracts/EzzyBrezzy.sol
  line: 54
  has: require (state != Status.CLOSED, "sales closed");
  says: mint is refused while the state is closed
  for:
  - what
- id: signer
  call: '0x31023313a0065991e41e1ed81cf93bb4e0544133'
  fn: whiteListSigningAddress()(address)
  is: '0xc429c9a7db096b4e5795d280a203f8dbc284c9d7'
  says: the stored signing address
  for:
  - notes
- id: signer-eoa
  code: '0xc429c9a7db096b4e5795d280a203f8dbc284c9d7'
  is: empty
  says: the signing account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xc429c9a7db096b4e5795d280a203f8dbc284c9d7'
  min: 1
  says: the signing account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x31023313, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner can replace; the signer''s account state and the live/dormant/closed state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-92"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (EzzyBrezzy.sol:138-148) compares whiteListSigningAddress to the bare recover in PRESALE; setWhiteListSigningAddress (l.59) is onlyOwner; state()=0 is CLOSED (enum l.42, require l.54)."
  claims: "c3aa4da2f28e36ec6b5da8f4d6181b942295233ae6d9f7d64c21b754674d765a"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All ten checks re-ran clean at block 26438999. I read mint at lines 138-148 in full: the buyer's address is packed into an Ethereum signed message, recovered with bare ecrecover, and the recovered address must equal the stored whiteListSigningAddress; there is no ERC-1271 branch. If that signing account takes real code, recovery stops counting and presale buyers are refused. The signer 0xc429...9d7 holds no code and has sent 6 transactions, so the key is live and the notice is forward-looking. The sale is closed at the block (state 0, mint requires state != CLOSED) and the owner 0x943d...b7e is nonzero with setWhiteListSigningAddress onlyOwner, so the fix is a simple setting before the sale reopens. Nothing is taken or locked. INFORMATIONAL migration-notice fits PQ-17."
  claims: "c3aa4da2f28e36ec6b5da8f4d6181b942295233ae6d9f7d64c21b754674d765a"
related: []
---

## What happens

In presale, the mint function accepts a buyer only if its signature recovers to the stored whitelist signing address. A signing account that takes real code stops recovering, so presale buyers are refused; the sale is closed at the block.

## Evidence

- [mint](https://etherscan.io/address/0x31023313a0065991e41e1ed81cf93bb4e0544133#code) requires the stored signing address to equal the recovered signer in presale.

## Reviewer notes

### Mechanism

recover and presale show the signature compare in mint; setter shows the replacement function and owner its guard owner-only; state and closed show the sale closed at the block; signer-eoa and signer-nonce read the signer account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: recover shows only a recovery compared to the stored address, none asked of the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
