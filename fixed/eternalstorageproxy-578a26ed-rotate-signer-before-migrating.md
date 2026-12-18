---
id: eternalstorageproxy-578a26ed-rotate-signer-before-migrating
format: 2
title: USDC bridge validator must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the one validator moves to real code; the validator contract's owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x578a26ed597f89a05e0e163607f42c51c5015945'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x10244ea8d50818bc9805aea2c88b7092a6bba41e#code
  proxy_of: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
value:
  usd: 120
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the validator with addValidator and removeValidator before its account moves to real code.
evidence_level: source
checks:
- id: pimpl
  call: '0x578a26ed597f89a05e0e163607f42c51c5015945'
  fn: implementation()(address)
  is: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  says: the proxy runs the ForeignBridgeErcToErc code at 0x10244ea8
  for:
  - proxy_of
- id: upgrade
  source: '0x578a26ed597f89a05e0e163607f42c51c5015945'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can change the implementation
  for:
  - upgradeable
- id: upowner
  call: '0x578a26ed597f89a05e0e163607f42c51c5015945'
  fn: upgradeabilityOwner()(address)
  is: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  says: the upgradeability owner is 0xed565474
  for:
  - upgradeable
- id: exec
  source: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  file: ForeignBridgeErcToErc.sol
  line: 936
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures checks the validators' signatures before relaying
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  file: ForeignBridgeErcToErc.sol
  line: 228
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  file: ForeignBridgeErcToErc.sol
  line: 229
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  file: ForeignBridgeErcToErc.sol
  line: 1024
  has: return erc20token().transfer(_recipient, amount);
  says: a relayed message transfers the bridged token to the recipient
  for:
  - what
- id: locked
  source: '0x10244ea8d50818bc9805aea2c88b7092a6bba41e'
  file: ForeignBridgeErcToErc.sol
  lines:
  - 1012
  - 1013
  has: Since bridged tokens are locked at this contract
  says: the bridged token held here is users' locked deposits, which claimTokens cannot take
  for:
  - whose
- id: vc
  call: '0x578a26ed597f89a05e0e163607f42c51c5015945'
  fn: validatorContract()(address)
  is: '0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6'
  says: the bridge trusts the validator contract 0x8bbe8862
  for:
  - what
- id: token
  call: '0x578a26ed597f89a05e0e163607f42c51c5015945'
  fn: erc20token()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the bridged token is USDC
  for:
  - what
  - whose
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x578a26ed597f89a05e0e163607f42c51c5015945'
  is: '120000000'
  says: the bridge holds 120 USDC
  for:
  - whose
- id: req
  call: '0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature is required
  for:
  - justification
  - what
- id: list
  call: '0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6'
  fn: validatorList()(address[])
  is:
  - '0xf7818e1346fab95ac979ebea6f3571b275f6c775'
  says: the validator contract lists one validator, 0xf7818e13
  for:
  - what
- id: vcode
  code: '0xf7818e1346fab95ac979ebea6f3571b275f6c775'
  is: empty
  says: the validator's account has no code today
  for:
  - what
- id: vimpl
  call: '0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6'
  fn: implementation()(address)
  is: '0x8b2835027b653de74bc17bcf23f40b3cfc5560a1'
  says: the validator contract runs the BridgeValidators code at 0x8b283502
  for:
  - evidence-2
- id: add
  source: '0x8b2835027b653de74bc17bcf23f40b3cfc5560a1'
  file: BridgeValidators.sol
  lines:
  - 355
  - 358
  has: function addValidator(address _validator) external onlyOwner {
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x8b2835027b653de74bc17bcf23f40b3cfc5560a1'
  file: BridgeValidators.sol
  lines:
  - 360
  - 363
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner can remove a validator
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x8b2835027b653de74bc17bcf23f40b3cfc5560a1'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: onlyOwner admits only the owner
  for:
  - evidence-2
  - justification
- id: vowner
  call: '0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6'
  fn: owner()(address)
  is: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  says: the validator contract's owner is 0xed565474
  for:
  - action
  - justification
  - what
- id: ownercode
  nonce: '0xed56547402b8368a4bfde7ae55cd8395757eace3'
  min: 18
  says: the owner is an account that has sent 18 transactions, so a live key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-578a26ed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDC bridge proxy (implementation 0x10244ea8): withdrawals pay on one ECDSA signature from its
    only validator; the validator contract''s owner (also the proxy''s upgradeability owner, 18 txs) adds a new
    validator first. PQ-17, INFORMATIONAL (re-rated from LOW); proxy_of and upgradeable stated with checks. Refuter
    agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures needs requiredSignatures (1) ecrecover signers listed by isValidator (ForeignBridgeErcToErc.sol:200-232), no ERC-1271; live EOA owner can addValidator/removeValidator (BridgeValidators.sol:355-363)"
  claims: "2c39222f8452c1db814f87253b9191f196f3ed7287acf9c611556c6b08796a55"
related: []
---

## What happens

This bridge releases locked USDC when the validators of its validator contract sign the withdrawal with ECDSA; one signature of one validator is required. If that validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x10244ea8d50818bc9805aea2c88b7092a6bba41e#code) recovers each signature with ecrecover and requires the validator contract to list the signer.
- [addValidator and removeValidator](https://etherscan.io/address/0x8b2835027b653de74bc17bcf23f40b3cfc5560a1#code) let the validator contract's owner replace the validator.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy delegating to ForeignBridgeErcToErc at 0x10244ea8. executeSignatures (line 935) calls Message.hasEnoughValidSignatures (lines 200-232), which reads requiredSignatures from the validator contract 0x8bbe8862, recovers each signature with ecrecover (line 228) and requires isValidator of the recovered address (line 229), then onExecuteMessage transfers USDC (line 1024). The validator contract (proxy to BridgeValidators at 0x8b283502) requires 1 signature and lists one validator, 0xf7818e13, an account with no code and 14 transactions. Its owner 0xed565474 (an account with no code, 18 transactions) can addValidator and removeValidator (lines 355-363, onlyOwner at line 52). The same account is the bridge proxy's upgradeability owner and can upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures has none (lines 200-232); isValidator only checks the list (line 270-272).
- Ruled out: a rated issue: the recovery is a plain ecrecover call with all gas, no constant gas amount (line 228).
- Ruled out: a direct path without signature: relayTokens only deposits; claimTokens cannot take the bridged token (line 1013).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
