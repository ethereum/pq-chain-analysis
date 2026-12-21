---
id: wxtm-fd36fa88-signed-shortcut-lost
format: 2
title: wXTM holders lose signed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed transfers stop for a holder whose account takes real code; a direct transfer still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd36fa88bb3fea8d1264fc89d70723b6a2b56958'
  name: wXTM
  code: verified
  code_url: https://etherscan.io/address/0x26f8840435f4e0ac08ca5e801f2ba261cf142106#code
  proxy_of: '0x26f8840435f4e0ac08ca5e801f2ba261cf142106'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0bbd692f97a050287f44cfda9e665eb93a4c8e1c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed transfers stop once their account takes real code, and to send with transfer()
  instead.
evidence_level: source
checks:
- id: recover
  source: '0x26f8840435f4e0ac08ca5e801f2ba261cf142106'
  file: contracts/extensions/EIP3009.sol
  line: 181
  has: if (signer != ECDSA.recover(_hashTypedDataV4(dataHash), signature)) revert EIP3009_InvalidSignature();
  says: the recovered ECDSA signer must equal the holder named in the authorization
  for:
  - action
  - evidence-1
  - justification
  - what
- id: move
  source: '0x26f8840435f4e0ac08ca5e801f2ba261cf142106'
  file: contracts/extensions/EIP3009.sol
  line: 171
  has: _transfer(from, to, value);
  says: a valid authorization moves the holder's own tokens
  for:
  - what
  - whose
- id: twa
  source: '0x26f8840435f4e0ac08ca5e801f2ba261cf142106'
  file: contracts/wXTM.sol
  line: 66
  has: _transferWithAuthorization(from, to, value, validAfter, validBefore, nonce, v, r, s);
  says: transferWithAuthorization is an external entry for signed transfers
  for:
  - what
- id: rwa
  source: '0x26f8840435f4e0ac08ca5e801f2ba261cf142106'
  file: contracts/extensions/EIP3009.sol
  line: 108
  has: if (msg.sender != to) revert EIP3009_UnauthorizedCaller();
  says: receiveWithAuthorization is submitted by the recipient
  for:
  - what
- id: transfer
  source: '0x26f8840435f4e0ac08ca5e801f2ba261cf142106'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 126
  - 128
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfd36fa88bb3fea8d1264fc89d70723b6a2b56958'
  fn: totalSupply()(uint256)
  is: '1352564443138773000000000000'
  says: 'the token has holders: about 1.35 billion wXTM are in circulation'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fd36fa88, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The wXTM proxy (verified): transferWithAuthorization, receiveWithAuthorization and cancelAuthorization
    check the holder only with ECDSA, with no ERC-1271 path; transfer stays open. A PQ-19 migration notice, INFORMATIONAL
    (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed transfers need ECDSA.recover == from (EIP3009.sol:181, via wXTM.sol:52,66); transfer stays direct (ERC20Upgradeable:126-128); no ERC-1271 or permit path."
  claims: "963601778daec327db647427817f69085ce8338357ad8395a889ec648b6790be"
related: []
---

## What happens

The wXTM token lets a holder move tokens by an ECDSA-signed authorization that anyone, or the recipient, submits. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working, and a direct transfer stays open.

## Evidence

- [_requireValidSignature](https://repo.sourcify.dev/contracts/full_match/1/0x26f8840435f4e0ac08ca5e801f2ba261cf142106/) recovers the signer with ECDSA and requires it to be the holder.
- [transfer](https://etherscan.io/address/0x26f8840435f4e0ac08ca5e801f2ba261cf142106#code) moves the caller's own tokens without a signature.

## Reviewer notes

### Mechanism

The proxy runs wXTM. transferWithAuthorization and receiveWithAuthorization (wXTM.sol lines 52, 66) call EIP3009 _transferWithAuthorization, which checks the time window and nonce, then _requireValidSignature (EIP3009.sol line 181) requires ECDSA.recover of the EIP-712 digest to equal `from`, then _transfer(from, to, value) (line 171). cancelAuthorization uses the same check. Under EIP-8151 recovery returns nothing for a `from` with real code, so these calls revert for that holder. The holder still moves tokens with ERC20 transfer (ERC20Upgradeable lines 126-129), or approve and transferFrom.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: _requireValidSignature calls only ECDSA.recover (EIP3009.sol line 181).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover, which forwards the gas needed.
- Ruled out: a signature rechecked later: an authorization is executed in the same call it is checked; nothing is held by another party beyond the unexecuted signature.
- Ruled out: no permit: the contract has no EIP-2612 permit beside EIP-3009.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
