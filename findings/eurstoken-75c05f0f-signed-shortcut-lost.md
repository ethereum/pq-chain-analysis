---
id: eurstoken-75c05f0f-signed-shortcut-lost
format: 2
title: 'EURS token copy: signed transfers stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed transfer; its direct transfer
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  name: EURSToken
  code: verified
  code_url: https://etherscan.io/address/0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use transfer, not delegatedTransfer, once their account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  lines:
  - 188
  - 192
  has: address _from = ecrecover (
  says: delegatedTransfer takes the address whose tokens move from ecrecover over the signed transfer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  line: 194
  has: if (_from == address (0)) return false;
  says: a recovery that returns nothing makes the signed transfer fail
  for:
  - what
- id: move-from
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  lines:
  - 209
  - 213
  has: accounts [_from] = balance;
  says: the recovered address is debited and the recipient and the submitter are credited
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  lines:
  - 101
  - 111
  has: require (AbstractToken.transfer (_to, _value));
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: frozen-check
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  line: 186
  has: if (frozen) return false;
  says: delegatedTransfer does nothing while transfers are frozen
  for:
  - what
- id: not-frozen
  storage: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  slot: '5'
  is: '0'
  says: the frozen flag is off at the block
  for:
  - what
- id: supply
  call: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  fn: totalSupply()(uint256)
  args: []
  is: '6700'
  says: this address has its own token supply, 67.00 tokens at 2 decimals
  for:
  - what
- id: owner
  storage: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  slot: '2'
  is: '0x00000000000000000000000085317523f800a734dfcd7c4fb71feeb2feb47932'
  says: the owner that can freeze transfers
  for:
  - notes
- id: main-delegate
  storage: '0xdb25f211ab05b1c97d595516f45794528a807ad8'
  slot: '0xc'
  is: '0x00000000000000000000000025d772b21b0e5197f2dc8169e3aa976b16be04ac'
  says: the main EURS token delegates to another address, not this one
  for:
  - notes
- id: name
  call: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  fn: name()(string)
  args: []
  is: STASIS EURS Token
  says: the token at this address names itself STASIS EURS Token
  for:
  - what
- id: bound-submitter
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  line: 191
  has: thisAddress (), messageSenderAddress (), _to, _value, _fee, _nonce)),
  says: the signed hash includes the submitter's address, so only the relayer the holder named can submit it
  for:
  - what
- id: sender-is-caller
  source: '0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2'
  file: EURSToken.sol
  lines:
  - 381
  - 383
  has: return msg.sender;
  says: messageSenderAddress() is the caller of delegatedTransfer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-75c05f0f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the signature binds the submitter (msg.sender is in the signed hash), so not anyone can
    submit it; the card should say a relayer the holder names in the signature submits it (the card was edited after
    this answer)'
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: separate EURS deployment, delegatedTransfer ECDSA-only, transfer open, not frozen;
    67 tokens. LOW -> INFORMATIONAL. Refuter''s objection taken; corrected after refutation: what-1 now says only
    the relayer the holder names (line 191, msg.sender in the signed hash) can submit, backed by two source checks.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eurstoken-75c05f0f-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "ea4359e0d2fe470d1fe3a4d5e3b1fec6f7a7fa158182362341fada57a90f1751"
related: []
---

## What happens

This EURS token moves a holder's tokens on an ECDSA-signed transfer sent by the relayer the holder names in it. A holder whose account takes real code loses this signed path; an EIP-7702 delegation keeps it. The holder can still send its tokens with transfer. Transfers are not frozen at the block.

## Evidence

- [delegatedTransfer](https://etherscan.io/address/0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2#code) takes the sender of the tokens from ecrecover and debits that address.
- [transfer](https://etherscan.io/address/0x75c05f0f9ade03640674b7ce70ef41b21d40d2f2#code) moves the caller's own tokens with no signature.

## Reviewer notes

### Mechanism

delegatedTransfer (EURSToken.sol, lines 182-220) returns false when the contract is frozen (line 186), recovers _from with ecrecover over (this, msg.sender, _to, _value, _fee, _nonce) (lines 188-192), returns false when that is zero (194), when the nonce differs from nonces[_from] (196), when _from or _to is blacklisted (198-201) or when the balance is short (203-207); it then debits _from and pays _to and the fee to msg.sender (209-213). No ERC-1271 path. transfer (lines 101-114) moves msg.sender's own tokens under the same frozen and blacklist guards, and approve/transferFrom also work without a signature. At block 26,438,999 the frozen flag (slot 5) is 0, totalSupply is 6,700 units (67.00 tokens at 2 decimals), and the owner (slot 2) is 0x85317523f800a734dfcd7c4fb71feeb2feb47932, which can freeze transfers and blacklist addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: delegatedTransfer calls ecrecover as a Solidity built-in, which forwards all available gas (line 188).
- Ruled out: a signature another party relies on later: the signature is checked and used in the same call, so it is not a re-checked signature.
- Ruled out: an implementation behind the main EURS token: 0xdb25f211ab05b1c97d595516f45794528a807ad8 is not an EIP-1967 proxy and its delegate slot (12) holds 0x25d772b21b0e5197f2dc8169e3aa976b16be04ac, not this address; this address keeps its own supply (totalSupply 6,700).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
