---
id: byzanlinkvaultgateway-839ccf10-rotate-signer-before-migrating
format: 2
title: Signed deposit authorization recovers to a marked authorizer account
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the owner can change authorizers with setAuthorizer, so an authorizer can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x839ccf10b870025e81790130b58311de6c32da98'
  name: ByzanlinkVaultGateway
  code: verified
  code_url: https://etherscan.io/address/0x839ccf10b870025e81790130b58311de6c32da98#code
  copies: 2
  family: e935a7a6b0d254c11d372abbb76f8d99
  upgradeable: 'no'
  admin: '0x8b975f5fd2afe9d61a916812a0d825e00af877d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner replace an authorizer account with setAuthorizer before that account takes real code.
evidence_level: source
checks:
- id: hdr
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 134
  has: function depositWithAuthorization(
  says: the signed deposit function's header
  for:
  - evidence-1
  - what
- id: calls-auth
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 145
  has: _authorize(onBehalf_, authDeadline_, authV_, authR_, authS_);
  says: the signed deposit function calls _authorize with the signature parts
  for:
  - evidence-1
  - what
- id: recover
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 215
  has: address authorizer_ = ecrecover(digest_, v_, r_, s_);
  says: _authorize recovers the signature with ecrecover
  for:
  - evidence-1
  - what
- id: require-auth
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 217
  has: require(authorizer_ != address(0) && authorizers[authorizer_], "BVG:A:NOT_AUTHORIZER");
  says: the recovered account must be marked in the authorizers mapping
  for:
  - evidence-1
  - what
- id: fn-authorize
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  lines:
  - 195
  - 221
  has: ecrecover(
  says: the whole _authorize function recovers with ecrecover
  for:
  - notes
- id: sel1271
  selector: '0x839ccf10b870025e81790130b58311de6c32da98'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: flag-decl
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 59
  has: bool public override authorizationRequired;
  says: declaration of authorizationRequired
  for:
  - what
- id: flag
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  fn: authorizationRequired()(bool)
  is: false
  says: authorizationRequired reads false at the block
  for:
  - what
- id: setauth-hdr
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 116
  has: function setAuthorizer(address authorizer_, bool allowed_) external override onlyOwner {
  says: setAuthorizer header with the onlyOwner modifier
  for:
  - action
  - justification
- id: setauth-write
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 118
  has: authorizers[authorizer_] = allowed_;
  says: setAuthorizer writes the authorizers mapping
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  fn: owner()(address)
  is: '0x8b975f5fd2afe9d61a916812a0d825e00af877d8'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-code
  code: '0x8b975f5fd2afe9d61a916812a0d825e00af877d8'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: guard-owner
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  data: '0x672d832600000000000000000000000052637588ce07a8897f3e5dda63103ac6c6bda7060000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8b975f5fd2afe9d61a916812a0d825e00af877d8'
  reverts: false
  says: setAuthorizer called from the owner does not revert
  for:
  - action
  - justification
- id: guard-stranger
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  data: '0x672d832600000000000000000000000052637588ce07a8897f3e5dda63103ac6c6bda7060000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: BVG:NOT_OWNER
  says: setAuthorizer called from another account reverts with BVG:NOT_OWNER
  for:
  - action
  - justification
- id: diff-own
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  data: '0x506a9cee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001beb52b656521d0a96a00571aadd4c4afde4c234898c086ceda0810ebc7ca2ac3316569e6c41c1a250feda851f9b27b9d0700445b049a1081924e7d60dac14872d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0x839ccf10b870025e81790130b58311de6c32da98':
      stateDiff:
        '0x8470e1212e65b5ea6631234a7408e592bb6c620a0e8572a69a43199f3e0ca040': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: BVG:D:TRANSFER_FROM_FAIL
  says: with a throwaway key marked as authorizer, its signature passes the check and the call fails later at the
    transfer
  for:
  - what
- id: diff-unmarked
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  data: '0x506a9cee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001beb52b656521d0a96a00571aadd4c4afde4c234898c086ceda0810ebc7ca2ac3316569e6c41c1a250feda851f9b27b9d0700445b049a1081924e7d60dac14872d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: BVG:A:NOT_AUTHORIZER
  says: the same call without the override reverts at the authorizer check
  for:
  - what
- id: diff-other
  call: '0x839ccf10b870025e81790130b58311de6c32da98'
  data: '0x506a9cee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b23401401a6c2a8e0b7611702f9c856d5d335d0846e5e2785fd09e3b12e16e3dc5db89e947341bd05dd58010d7dc55d018b251217094e8fe5e3804c358b4f722500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0x839ccf10b870025e81790130b58311de6c32da98':
      stateDiff:
        '0x8470e1212e65b5ea6631234a7408e592bb6c620a0e8572a69a43199f3e0ca040': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: BVG:A:NOT_AUTHORIZER
  says: with the same override, another key's signature over the same digest fails the authorizer check
  for:
  - what
- id: name
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 50
  has: contract ByzanlinkVaultGateway is IByzanlinkVaultGateway {
  says: the contract's declaration
  for:
  - name
- id: guard227
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 227
  has: require(!authorizationRequired || isAuthorized[onBehalf_], "BVG:D:NOT_AUTHORIZED");
  says: _deposit requires the receiver to be authorized unless authorizationRequired is false
  for:
  - what
- id: deposit171
  source: '0x839ccf10b870025e81790130b58311de6c32da98'
  file: contracts/ByzanlinkVaultGateway.sol
  line: 171
  has: function deposit(address onBehalf_, uint256 amount_, bytes32 clientData_) external override returns (uint256
    shares_) {
  says: deposit takes the receiver, an amount and client data, with no signature argument
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x839ccf10, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the owner can change authorizers with setAuthorizer, so an authorizer
    can be replaced first. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines show depositWithAuthorization -> _authorize -> ecrecover + authorizers mapping; authorizationRequired reads false; line 227 and deposit line 171 read; the override pair (marked key passes to TRANSFER_FROM_FAIL, unmarked and other key revert NOT_AUTHORIZER) ties the check to the mapping; setAuthorizer is onlyOwner (owner passes, stranger reverts NOT_OWNER), owner has no code. Authorizer membership is stated as an open question."
  claims: "a2d472958f854c25657aeb1a494a0f5a7db7c31eb4e346334763d52a003cf314"
related: []
---

## What happens

depositWithAuthorization needs a recovered signer marked as authorizer. authorizationRequired reads false; line 227 requires an authorized receiver when true; deposit (line 171) takes no signature. Authorizer accounts were not read, so a signature's outcome now is not established.

## Evidence

- [depositWithAuthorization](https://etherscan.io/address/0x839ccf10b870025e81790130b58311de6c32da98#code) passes its signature to _authorize, which recovers it and requires a marked authorizer.

## Reviewer notes

### Mechanism

hdr and calls-auth: the signed deposit function calls _authorize. recover and require-auth: it recovers with ecrecover and requires the account in authorizers. diff-own, diff-unmarked, diff-other tie the check to the mapping with one variable changed at a time. setauth-hdr, setauth-write, guard-owner, guard-stranger, owner: the owner sets the mapping.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: sel1271 and fn-authorize show no isValidSignature selector in the code and ecrecover in the whole _authorize function.

### Questions

- Which accounts are marked as authorizers at the block is not read: the mapping has no list, and the AuthorizerSet logs of the contract's life exceed the gateway's log window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
