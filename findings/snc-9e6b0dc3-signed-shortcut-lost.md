---
id: snc-9e6b0dc3-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed entry; the same call stays open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  name: SNC
  code: verified
  code_url: https://etherscan.io/address/0x9e6b0dc3562494be0b18400ff4f8853cec28801d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send setApprovalForAll directly instead of through executeMetaTransaction once your account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  file: SNC.sol
  line: 2449
  has: contract SNC is
  says: the contract is declared SNC
  for:
  - name
- id: entry
  source: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  file: SNC.sol
  line: 2346
  has: function executeMetaTransaction(
  says: the signed entry
  for:
  - action
  - evidence-1
  - what
- id: ecrec
  source: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  file: SNC.sol
  line: 2411
  has: signer ==
  says: the signer must equal the recovered address, line 2412 calls ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  fn: totalSupply()(uint256)
  is: '1077'
  says: total supply reads 1077
  for:
  - what
- id: valid
  call: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xb922c27e28010a647ca61956e86ee951174b6e53e0c88c711b39cbc6dd1fe01d'
  - '0x4cba87efb7ac7039d1faa083ca96065c9070bab406fae7d2083d4f2eb61cfe89'
  - 28
  is: 0x
  says: a valid signature from a key whose account holds the stub code runs the call
  override:
    '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: stubbad
  call: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x4482087bc3a495ff23a5a2e554f8d2ea1d54d5c7b3db3692e8fe2903f559035c'
  - '0x5cbc2e78b999b31fe30b200758738e79c8490f2ac65dfddc19c61d814f83d1d3'
  - 28
  reverts_with: Signer and signature do not match
  says: a bad signature is refused although the signer account answers the magic value
  override:
    '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: stubbad-nostub
  call: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x4482087bc3a495ff23a5a2e554f8d2ea1d54d5c7b3db3692e8fe2903f559035c'
  - '0x5cbc2e78b999b31fe30b200758738e79c8490f2ac65dfddc19c61d814f83d1d3'
  - 28
  reverts_with: Signer and signature do not match
  says: the same bad signature is refused with no code at the account
  for:
  - notes
- id: direct
  call: '0x9e6b0dc3562494be0b18400ff4f8853cec28801d'
  from: '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b'
  override:
    '0x123abaf7a75fe084f7f5bf8dd7e3e6d9e6027b3b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the account with the stub code calls setApprovalForAll itself
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9e6b0dc3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() at SNC.sol:2411-2417 is signer == ecrecover(...); no isValidSignature in source; stubbad reverts like no-stub; valid runs at block; direct call succeeds"
  claims: "7e0ce8e748f6eff9c6273380eeaf6dd67dd6f9ff2d940ce99898c47646d1ee17"
related: []
---

## What happens

executeMetaTransaction runs a call for an account only if ecrecover returns that account. An account that answers the ERC-1271 magic value with a bad signature is still refused. A valid signature runs today, with 1077 tokens in supply. The account can call setApprovalForAll itself.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9e6b0dc3562494be0b18400ff4f8853cec28801d#code) accepts the call only when the signer equals ecrecover's result.

## Reviewer notes

### Mechanism

entry shows the signed entry; ecrec shows its signer check is an equality with ecrecover. stubbad and stubbad-nostub revert alike, so no ERC-1271 branch exists; valid accepts a good signature; direct shows the unsigned call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stubbad refuses a bad signature although the account answers the magic value, as the same call without code does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
