---
id: tenupethbridgev2-1268602a-signer-key
format: 2
title: "Tenup bridge pays TUP on one validator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws the TUP held; the owner account can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  name: "TenupETHBridgeV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1268602a133d88887366a60732bc59ccd4610b1d#code
  proxy_of: "0x5940782809f5edfff53862886be0bff4b5a032a2"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x31eaf184446bdadd28b856870ce5226eab739105"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each withdrawal."
evidence_level: source
checks:
- id: "recover"
  source: "0x5940782809f5edfff53862886be0bff4b5a032a2"
  file: "tupbridge.sol"
  line: 481
  has: "signAddress = recoverSigner(message, signature);"
  says: "withdrawTokens recovers the signer of the withdrawal message"
  for:
  - evidence-1
  - what
- id: "ecrecover"
  source: "0x5940782809f5edfff53862886be0bff4b5a032a2"
  file: "tupbridge.sol"
  line: 349
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the recovery is a plain ecrecover"
  for:
  - evidence-1
- id: "cmp"
  source: "0x5940782809f5edfff53862886be0bff4b5a032a2"
  file: "tupbridge.sol"
  line: 482
  has: "require(validator == signAddress, \"wrong signature\");"
  says: "the recovered address must equal the stored validator"
  for:
  - evidence-1
  - what
- id: "token"
  call: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  fn: "token()(address)"
  is: "0x7714f320adca62b149df2579361afec729c5fe6a"
  says: "token() returns the TUP token"
  for:
  - evidence-2
- id: "bal"
  call: "0x7714f320adca62b149df2579361afec729c5fe6a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1268602a133d88887366a60732bc59ccd4610b1d"]
  is: 105443965000000000000000
  says: "it holds 105,443.96 Tenup at the block"
  for:
  - evidence-2
  - whose
- id: "wl"
  storage: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  slot: 1
  is: "0x0000000000000000000000007714f320adca62b149df2579361afec729c5fe6a"
  says: "slot 1 holds the token address and a zero whiteListOn flag"
  for:
  - evidence-2
- id: "upgrade"
  source: "0x5940782809f5edfff53862886be0bff4b5a032a2"
  file: "tupbridge.sol"
  lines: [489, 493]
  has: "onlyOwner"
  says: "_authorizeUpgrade lets the owner upgrade the code"
  for:
  - evidence-3
  - justification
  - action
- id: "owner"
  call: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  fn: "owner()(address)"
  is: "0x31eaf184446bdadd28b856870ce5226eab739105"
  says: "owner() returns 0x31ea…9105"
  for:
  - evidence-3
  - justification
  - action
- id: "pay"
  source: "0x5940782809f5edfff53862886be0bff4b5a032a2"
  file: "tupbridge.sol"
  line: 485
  has: "token.transfer(_to, _amount);"
  says: "on a match the bridge transfers the amount to the recipient"
  for:
  - what
- id: "validator"
  call: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  fn: "validator()(address)"
  is: "0x2071742c864a8f9c73f53cdcd4432ef46a355dc3"
  says: "validator() returns 0x2071…5dc3"
  for:
  - what
- id: "initialized"
  storage: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  slot: "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the proxy is initialized at version 1"
  for:
  - notes
  - justification
  - evidence-3
- id: "owner-eoa"
  code: "0x31eaf184446bdadd28b856870ce5226eab739105"
  is: "empty"
  says: "the owner account has no code"
  for:
  - notes
  - justification
  - evidence-3
- id: "owner-nonce"
  nonce: "0x31eaf184446bdadd28b856870ce5226eab739105"
  says: "the owner account has sent 34 transactions"
  for:
  - notes
  - justification
  - evidence-3
  min: 34
- id: "validator-eoa"
  code: "0x2071742c864a8f9c73f53cdcd4432ef46a355dc3"
  is: "empty"
  says: "the validator account has no code"
  for:
  - notes
  - justification
  - evidence-3
- id: "impl"
  storage: "0x1268602a133d88887366a60732bc59ccd4610b1d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000005940782809f5edfff53862886be0bff4b5a032a2"
  says: "the proxy runs the TenupETHBridgeV2 implementation"
  for:
  - notes
  - justification
  - evidence-3
- id: "validator-nonce"
  nonce: "0x2071742c864a8f9c73f53cdcd4432ef46a355dc3"
  is: "0"
  says: "the validator account has sent no transaction from itself"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One validator key, whitelist off, TUP held, owner key can upgrade: all read at the block; MEDIUM per step 3."
  claims: "7eb223bd9932292134c5aa0af8e32df1ce5fdb8c9987735e62ecc098ffb75262"
related:
- tenupethbridgev2-1268602a-signer-upgrade-only
---

## What happens

This bridge pays TUP to a recipient who brings a message signed by one stored validator key, checked with ECDSA. A quantum attacker who derives that key can withdraw all the TUP the bridge holds.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0x5940782809f5edfff53862886be0bff4b5a032a2#code) recovers the signer with ecrecover and requires it to equal the stored validator.
- [The bridge](https://etherscan.io/address/0x1268602a133d88887366a60732bc59ccd4610b1d) holds 105,443.965 TUP, and its whitelist mode is off.
- [The upgrade](https://etherscan.io/address/0x5940782809f5edfff53862886be0bff4b5a032a2#code) is allowed to the owner.

## Reviewer notes

### Mechanism

withdrawTokens (lines 458-487) requires msg.sender to be the recipient _to, rebuilds the Ethereum-signed message from _from, _to, _amount and _nonce, recovers it with ecrecover (recover, line 349) and requires the result to equal the stored validator (line 482), then transfers _amount of the token to _to (line 485). validator is written in __Bridge_Init (line 309), reached only from initialize, which ran (initialized version 1). _authorizeUpgrade is onlyOwner (lines 489-493); owner() is an account without code that has sent 34 transactions. The validator is an account without code that has sent no transaction from itself. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 225 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5940782809f5edfff53862886be0bff4b5a032a2
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x31eaf184446bdadd28b856870ce5226eab739105
- the verified source of 0x5940782809f5edfff53862886be0bff4b5a032a2 can upgrade: _authorizeUpgrade in TenupETHBridgeV2 does not always revert
- Sourcify for 0x1268602a133d88887366a60732bc59ccd4610b1d: verified, name ERC1967Proxy
- Sourcify for 0x5940782809f5edfff53862886be0bff4b5a032a2: verified, name TenupETHBridgeV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the validator, the whitelist flag, the TUP held, the implementation and the owner read at the block; MEDIUM kept (exposure rubric, step 3: an upgrade by the owner).