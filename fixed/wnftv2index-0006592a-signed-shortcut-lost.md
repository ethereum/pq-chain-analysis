---
id: wnftv2index-0006592a-signed-shortcut-lost
format: 2
title: Envelop wallet holders lose signed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code; the holder keeps the direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0006592a9c0b8fb97384cb71793c355fb0dede2c'
  name: WNFTV2Index
  code: verified
  code_url: https://etherscan.io/address/0xe738cd578e1adc6c7da7f0796775f4cefb37d146#code
  proxy_of: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  copies: 54
  family: 63bc7a290163d49f4f07b4ca6a89487d
  upgradeable: 'no'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call executeEncodedTx directly once the holder's account takes real code; replace a trusted key with setSignerStatus
  before it does.
evidence_level: source
checks:
- id: recover
  source: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  file: src/impl/WNFTV2Envelop721.sol
  line: 412
  has: ECDSA.tryRecover(_restoreDigestWasSigned(_target, _value, _data, msg.sender), _signature);
  says: the signed call's signer is recovered with ECDSA over a digest that names the submitting sender
  for:
  - evidence-1
  - justification
  - what
- id: signer-status
  source: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  file: src/impl/WNFTV2Envelop721.sol
  line: 404
  has: return $.trustedSigners[_signer] || _signer == ownerOf(TOKEN_ID);
  says: the recovered address must be a stored trusted key or the holder of the wallet token
  for:
  - evidence-1
  - what
- id: bysig
  source: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 252
  - 260
  has: _isValidSigner(_target, _value, _data, _signature);
  says: executeEncodedTxBySignature runs the call only after the signature check
  for:
  - evidence-1
  - what
- id: direct
  source: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 222
  - 229
  has: r = _executeEncodedTx(_target, _value, _data);
  says: executeEncodedTx runs the same call for the holder without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-holder
  source: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  file: src/impl/Singleton721.sol
  lines:
  - 102
  - 105
  has: currOwner == _sender || isApprovedForAll(currOwner, _sender) || getApproved(TOKEN_ID) == _sender
  says: the direct functions are open to the token's owner or an address it approved
  for:
  - action
  - evidence-2
  - what
  - whose
- id: set-signer
  source: '0xe738cd578e1adc6c7da7f0796775f4cefb37d146'
  file: src/impl/WNFTV2Envelop721.sol
  lines:
  - 268
  - 273
  has: $.trustedSigners[_address] = _status;
  says: the holder adds or removes trusted keys with setSignerStatus
  for:
  - action
- id: holder
  call: '0x0006592a9c0b8fb97384cb71793c355fb0dede2c'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x5992Fe461F81C8E0aFFA95b831E50e9b3854BA0E'
  says: the wallet token is held by this account at the block
  for:
  - evidence-2
  - whose
- id: holder-eoa
  code: '0x5992fe461f81c8e0affa95b831e50e9b3854ba0e'
  is: empty
  says: the holder's account has no code at the block
  for:
  - whose
- id: direct-tx
  tx: '0x769e044ca4677416100b4e01e68b5a35a9a0e0b1ebe33d442892d2033251114e'
  to: '0x0006592a9c0b8fb97384cb71793c355fb0dede2c'
  ok: true
  says: the holder called this wallet's executeEncodedTx directly and it succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0006592a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WNFTV2Index wallet clone: the holder''s signed relayed call needs an ECDSA recovery equal to its
    own key (no ERC-1271), but the holder can do the same act directly through executeEncodedTx with no signature.
    Moved from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL, re-rated from
    the old LOW. The refuter agreed. 53 other addresses run this code, each its own wallet with its own holder and
    state; none is named in the dossier, so no rows are added.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeEncodedTxBySignature recovers with ECDSA only (WNFTV2Envelop721.sol:412) while executeEncodedTx (222-229) lets the holder act directly; no ERC-1271 path, same ifUnlocked on both."
  claims: "aaeb547def33b8fdff927f40a5e29ecfb7f11122988933358fa85c353395e5a4"
related: []
---

## What happens

This Envelop wallet runs calls for whoever holds its one token: directly, or by an ECDSA-signed call that a named sender submits. A holder or trusted key whose account takes real code loses the signed path; the holder's direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [executeEncodedTxBySignature](https://etherscan.io/address/0xe738cd578e1adc6c7da7f0796775f4cefb37d146#code) runs a call signed with ECDSA by the token holder or a key it trusts.
- [executeEncodedTx](https://etherscan.io/address/0xe738cd578e1adc6c7da7f0796775f4cefb37d146#code) runs the same call for the holder directly, as [this holder's call](https://etherscan.io/tx/0x769e044ca4677416100b4e01e68b5a35a9a0e0b1ebe33d442892d2033251114e) did.

## Reviewer notes

### Mechanism

The address is a minimal clone of WNFTV2Index, which extends WNFTV2Envelop721. executeEncodedTxBySignature (lines 252-260) calls _isValidSigner, which recovers the signer with ECDSA.tryRecover over an EIP-191 digest of chain id, msg.sender, that sender's nonce plus one, target, value and data (lines 407-435), and accepts it when _getSignerStatus is true: a stored trustedSigners entry or the current owner of token 1 (line 404). executeEncodedTx (lines 222-229) runs the same call (_executeEncodedTx) for the token's owner or an approved address (onlyWnftOwner, Singleton721 lines 102-105) with no signature. setSignerStatus (lines 268-273), owner only, adds or removes trusted keys. Under EIP-8151 a signer whose account has real code recovers nothing, so the signed path refuses it; the owner's direct call is unaffected. At the block the token's owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 54 addresses run this code.
- Ruled out: PQ-17 (the row's old issue): the key the code compares with is the token holder, who can make the same call directly with executeEncodedTx, so the loss is only the signed shortcut; trusted keys are optional and the holder replaces them with setSignerStatus.
- Ruled out: A 2,300-gas ETH exit: _executeEncodedTx pays with Address.sendValue or functionCallWithValue, which forward all gas (SmartWallet lines 36-46).
- Ruled out: A time lock blocking both paths: both functions share the ifUnlocked modifier, so the signed and direct paths are blocked or open together.
- Ruled out: Trusted keys at this address: Blockscout lists no EnvelopChangeSignerStatus event for it (a lead, not a check); the card does not claim any is set.
- Ruled out: Other addresses run the same code (the study counts 54); each is its own wallet with its own holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
