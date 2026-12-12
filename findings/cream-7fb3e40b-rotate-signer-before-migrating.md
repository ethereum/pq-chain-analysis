---
id: cream-7fb3e40b-rotate-signer-before-migrating
format: 2
title: Cream allowlist vouchers stop working if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist signer moves its account to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  name: Cream
  code: verified
  code_url: https://etherscan.io/address/0x7fb3e40be693517e3b069e89d31a8e42dd155adc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf15a377f29abc5dc03ae4b983b79f987f95fb60d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Replace the allowlist signer with setSigner before reopening the mint if that signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  line: 3137
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the voucher's signer is recovered with ECDSA and compared with the stored signer, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  line: 3109
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: mintAllowlist requires a voucher from the stored signer
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  lines:
  - 3141
  - 3142
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
- id: setallow
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  lines:
  - 3146
  - 3147
  has: isAllowlistActive = _status;
  says: the owner turns the allowlist mint on and off
  for:
  - what
- id: setmelt
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  lines:
  - 3151
  - 3152
  has: isMeltActive = _status;
  says: the owner turns burning on
  for:
  - what
- id: melt
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  lines:
  - 3124
  - 3131
  has: _burn(token);
  says: when melt is on, a holder burns its token
  for:
  - what
- id: burnsupply
  source: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  file: Cream.sol
  line: 2119
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply subtracts burned tokens, so burns free room under MAX_SUPPLY
  for:
  - what
- id: signer-slot
  storage: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  slot: 11
  is: '0x0000000000000000000000009178080862bb0b4ddf91ec3c3db2a184c068180a'
  says: the stored signer is 0x9178...180a
  for:
  - what
- id: signer-code
  code: '0x9178080862bb0b4ddf91ec3c3db2a184c068180a'
  is: empty
  says: the signer's account has no code, so its vouchers still count
  for:
  - what
- id: active
  call: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  fn: isAllowlistActive()(bool)
  is: false
  says: the allowlist mint is off
  for:
  - what
- id: supply
  call: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  fn: totalSupply()(uint256)
  is: 2222
  says: 2,222 tokens exist
  for:
  - what
- id: max
  call: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  fn: MAX_SUPPLY()(uint256)
  is: 2222
  says: the cap is 2,222, already reached
  for:
  - what
- id: owner
  call: '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  fn: owner()(address)
  is: '0xf15a377f29abc5dc03ae4b983b79f987f95fb60d'
  says: the owner who can replace the signer and reopen the mint
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0xf15a377f29abc5dc03ae4b983b79f987f95fb60d'
  min: 76
  says: the owner has sent transactions; it is a live key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xf15a377f29abc5dc03ae4b983b79f987f95fb60d'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7fb3e40be693517e3b069e89d31a8e42dd155adc'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fb3e40b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Cream allowlist mint vouchers need one stored signer; dormant (allowlist
    off, at cap), owner can reopen and setSigner; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Cream allowlist vouchers stop working if the signer's account takes real code: all 16 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card"
  claims: "8df6556a573cd134c2ba90c71a298f5486761384cfcd54ba3c3599b0c54a7b30"
related: []
---

## What happens

Cream's allowlist mint needs a voucher that one stored key signs, checked with ECDSA. The mint is closed: the allowlist is off and all 2,222 tokens exist, but the owner can reopen it. If the signer's account takes real code, vouchers stop counting; a 7702 delegation keeps working.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0x7fb3e40be693517e3b069e89d31a8e42dd155adc#code) checks the voucher's ECDSA signer against the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

mintAllowlist (Cream.sol 3097-3113) requires isAllowlistActive, the per-transaction and per-wallet caps, totalSupply + amount <= MAX_SUPPLY, msg.sender == _address == tx.origin, then _verifySignature(signer, keccak256(address), voucher), which compares the stored signer (slot 11, 0x9178...180a, no code, nonce 0 at the block) with ECDSA.recover of the eth-signed hash (line 3137). setSigner (3141) is onlyOwner. At block 26,438,999 isAllowlistActive is false and totalSupply equals MAX_SUPPLY (2,222), which has no setter. The path is dormant, not closed: the owner (EOA 0xf15a...b60d, nonce 76, no code) can call setAllowlist(true) and setMelt(true); holders then burn with melt, and totalSupply subtracts burned tokens (line 2119), so the cap opens again. If the signer's account had real code, recover would return nothing and every voucher would fail until the owner calls setSigner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code branch for the signer: _verifySignature only compares the recovered address (line 3137).
- Ruled out: closed for good: MAX_SUPPLY is reached, but melt burns lower totalSupply and the owner, a live EOA, can turn the allowlist and melt back on.
- Ruled out: a signature relied on later (rated): vouchers are checked in the same call that mints, nothing is paid against them, and the owner can void them with setSigner.
- Ruled out: a direct path for users: reserve mints without a voucher but only for the owner; users have no other mint.
- Ruled out: a gas issue: OpenZeppelin ECDSA uses the ecrecover builtin with all gas; the dossier lists no replays and no recoveries in the latest traced transactions (setApprovalForAll and redeemDelegations calls).
- Ruled out: money at stake: the contract holds no ETH at the block and the mint is free, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
