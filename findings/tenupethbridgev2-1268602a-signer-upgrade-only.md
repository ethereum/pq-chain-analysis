---
id: tenupethbridgev2-1268602a-signer-upgrade-only
format: 2
title: "Tenup bridge users' tokens stay locked if its validator takes real code"
status: confirmed
severity: HIGH
justification: "Users' TUP would be locked: only the validator's signature releases it, unless the live owner upgrades the bridge."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  name: TenupETHBridgeV2
  code: verified
  code_url: https://etherscan.io/address/0x5940782809f5edfff53862886be0bff4b5a032a2#code
  proxy_of: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31eaf184446bdadd28b856870ce5226eab739105'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Replace the validator key by an upgrade before the validator account moves to real code."
evidence_level: source
checks:
- id: recover
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  line: 481
  has: signAddress = recoverSigner(message, signature);
  says: withdrawTokens recovers the signer of the withdrawal message
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  line: 349
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
- id: cmp
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  line: 482
  has: require(validator == signAddress, "wrong signature");
  says: the recovered address must equal the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  line: 485
  has: token.transfer(_to, _amount);
  says: on a match the bridge transfers the amount to the recipient
  for:
  - what
- id: caller
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  line: 475
  has: require(msg.sender == _to, "Irrelevant receiver");
  says: the caller of withdrawTokens must be the recipient
  for:
  - what
- id: init
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  lines:
  - 305
  - 311
  has: validator = _validator;
  says: the validator is written in the onlyInitializing setup
  for:
  - action
  - justification
  - what
- id: initialized
  storage: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized at version 1
  for:
  - justification
  - what
- id: upgrade
  source: '0x5940782809f5edfff53862886be0bff4b5a032a2'
  file: tupbridge.sol
  lines:
  - 489
  - 493
  has: onlyOwner
  says: _authorizeUpgrade lets the owner upgrade the code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  fn: owner()(address)
  is: '0x31eaf184446bdadd28b856870ce5226eab739105'
  says: owner() returns 0x31ea…9105
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x31eaf184446bdadd28b856870ce5226eab739105'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-3
- id: owner-nonce
  nonce: '0x31eaf184446bdadd28b856870ce5226eab739105'
  is: 34
  says: the owner account has sent 34 transactions
  for:
  - action
- id: validator
  call: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  fn: validator()(address)
  is: '0x2071742c864a8f9c73f53cdcd4432ef46a355dc3'
  says: validator() returns 0x2071…5dc3
  for:
  - what
- id: validator-eoa
  code: '0x2071742c864a8f9c73f53cdcd4432ef46a355dc3'
  is: empty
  says: the validator account has no code
  for:
  - what
- id: token
  call: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  fn: token()(address)
  is: '0x7714f320adca62b149df2579361afec729c5fe6a'
  says: token() returns the TUP token
  for:
  - evidence-2
  - what
- id: bal
  call: '0x7714f320adca62b149df2579361afec729c5fe6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1268602a133d88887366a60732bc59ccd4610b1d'
  is: 105443965000000000000000
  says: the bridge holds 105,443.965 TUP (18 decimals)
  for:
  - evidence-2
- id: wl
  storage: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  slot: 1
  is: '0x0000000000000000000000007714f320adca62b149df2579361afec729c5fe6a'
  says: slot 1 holds the token address and a zero whiteListOn flag
  for:
  - evidence-2
- id: impl
  storage: '0x1268602a133d88887366a60732bc59ccd4610b1d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005940782809f5edfff53862886be0bff4b5a032a2'
  says: the proxy runs the TenupETHBridgeV2 implementation
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1268602a, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tenup bridge proxy; PQ-17, INFORMATIONAL, unfixed: third-party. Recipients send withdrawals signed
    by one validator key they cannot make vouch, and only the owner''s upgrade replaces it. It holds 105,443.965
    TUP, unpriced, so whose stays empty. The refuter agreed; no correction.'
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawTokens checks ecrecover against the stored validator; only the owner can upgrade; 105,443.965 TUP held; all checks match."
  claims: "5add9d35d9712b01d013b09f9a5a12832938f886d7efd71c4a2408a209290f34"
related: []
---

## What happens

This bridge holds users' TUP tokens and pays them out only on a message signed by its stored validator key. If the validator's account takes real code, every withdrawal fails, and no function replaces the key. The tokens stay locked until the owner upgrades the code.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0x5940782809f5edfff53862886be0bff4b5a032a2#code) recovers the signer with ecrecover and requires it to equal the stored validator.
- [The bridge](https://etherscan.io/address/0x1268602a133d88887366a60732bc59ccd4610b1d) holds 105,443.965 TUP, and its whitelist mode is off.
- [The upgrade](https://etherscan.io/address/0x5940782809f5edfff53862886be0bff4b5a032a2#code) is allowed to the owner, an account without code.

## Reviewer notes

### Mechanism

The proxy delegates to TenupETHBridgeV2. withdrawTokens (lines 458-487) requires msg.sender to be the recipient _to, rebuilds the Ethereum-signed message from _from, _to, _amount and _nonce, recovers it with ecrecover (recover, line 349) and requires the result to equal the stored validator (line 482), then transfers _amount of the token to _to (line 485). validator is written in __Bridge_Init (line 309), reached only from initialize, which ran (initialized version 1). _authorizeUpgrade is onlyOwner (lines 489-493); owner() is an account without code that has sent 34 transactions. The validator is an account without code that has sent no transaction from itself. Guards at the block: whitelist off (slot 1 holds only the token address), per-nonce and per-hash replay flags. An update exists, the live owner's upgrade, and only it prevents the lock: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a validator with code: withdrawTokens has none (lines 458-487).
- Ruled out: a direct path: no other function in the implementation transfers the token out; depositTokens only pulls tokens in (lines 424-441).
- Ruled out: the signer sending the call itself: withdrawTokens requires msg.sender == _to, the recipient (line 475), so the validator does not send it and cannot vouch in it.
- Ruled out: an unused implementation: the proxy's implementation slot points to the verified code and the proxy itself is initialized and holds TUP.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: INFORMATIONAL to HIGH: withdrawals need the validator's signature, and only an upgrade frees the tokens (the census's rule on #6055, #6070).
