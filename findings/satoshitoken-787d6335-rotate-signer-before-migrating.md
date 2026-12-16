---
id: satoshitoken-787d6335-rotate-signer-before-migrating
format: 2
title: Trusted signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The check compares a recovered address with one stored signer, which an account with the admin role
  can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  name: SatoshiToken
  code: verified
  code_url: https://etherscan.io/address/0x787d6335e033fe9dec59db61a6a936b4cebbe839#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the trusted signer with setTrustedSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: hdr
  source: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  file: SatoshiToken.sol
  line: 1868
  has: function acceptRelayedCall(
  says: the approval function's header
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  file: SatoshiToken.sol
  line: 1894
  has: recover(approvalData) == _trustedSigner
  says: the recovered address is compared with the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: whole
  source: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  file: SatoshiToken.sol
  lines:
  - 1868
  - 1899
  has: == _trustedSigner
  says: the whole function body, which holds this comparison
  for:
  - notes
- id: hdr-set
  source: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  file: SatoshiToken.sol
  line: 2003
  has: function setTrustedSigner(address trustedSigner) public {
  says: the setter's header
  for:
  - action
  - evidence-2
- id: setter
  source: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  file: SatoshiToken.sol
  lines:
  - 2003
  - 2006
  has: require(hasRole(DEFAULT_ADMIN_ROLE, _msgSender()),
  says: the setter requires the admin role and then sets the signer
  for:
  - action
  - evidence-2
  - justification
- id: name
  source: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  file: SatoshiToken.sol
  line: 1956
  has: contract SatoshiToken is
  says: the contract's name
  for:
  - name
- id: slot
  storage: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  slot: '0x6'
  is: '0x000000000000000000000000919cbb0be55ba996a567107ea13f417be74e477a'
  says: slot 6 reads the address that diff-accept and diff-reject show is the compared signer
  for:
  - justification
  - what
- id: diff-accept
  call: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x1234'
  - 0
  - 0
  - 0
  - 0
  - '0xd7cfca2e575862dd6cc7707b4787cf90888e64db8628a84ff3d0ffb3c76906b60708d41c6d1dcb12dcacf93f0774a4caf2e893e8dabdd8df057bff757cb6dec31b'
  - 0
  is:
  - 0
  - 0x
  override:
    '0x787d6335e033fe9dec59db61a6a936b4cebbe839':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: with slot 6 set to the signing key's address the call returns 0
  for:
  - what
- id: diff-reject
  call: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)(uint256,bytes)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x1234'
  - 0
  - 0
  - 0
  - 0
  - '0xd7cfca2e575862dd6cc7707b4787cf90888e64db8628a84ff3d0ffb3c76906b60708d41c6d1dcb12dcacf93f0774a4caf2e893e8dabdd8df057bff757cb6dec31b'
  - 0
  is:
  - 11
  - 0x
  says: the same call with slot 6 as stored returns 11
  for:
  - what
- id: signer-code
  code: '0x919cbb0be55ba996a567107ea13f417be74e477a'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x919cbb0be55ba996a567107ea13f417be74e477a'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
- id: hub
  call: '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  fn: getHubAddr()(address)
  is: '0xD216153c06E857cD7f72665E0aF1d7D82172F494'
  says: the relay hub address
  for:
  - what
- id: hub-deposit
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: balanceOf(address)(uint256)
  args:
  - '0x787d6335e033fe9dec59db61a6a936b4cebbe839'
  is: 0
  says: the hub's deposit for this contract reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x787d6335, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The check compares a recovered address with one stored signer, which an
    account with the admin role can replace.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: cmp/whole read the signer comparison, setter reads the admin-only setTrustedSigner, slot/diff checks and signer-code/nonce/hub-deposit return the stated values."
  claims: "f6e044f5fa9413c81689831c0a85e34f589d9574504cdc09423dfa1bbcfaeba0"
related: []
---

## What happens

The contract accepts a relayed call when the address recovered from the approval signature equals its stored trusted signer. That signer is an address with no code that has sent no transaction. The relay hub's deposit for this contract reads 0.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0x787d6335e033fe9dec59db61a6a936b4cebbe839#code) returns approval when the recovered address equals the stored trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0x787d6335e033fe9dec59db61a6a936b4cebbe839#code) requires the admin role to replace it.

## Reviewer notes

### Mechanism

cmp: the recovered address is compared with the stored trusted signer. slot: the stored value read at the block. diff-accept and diff-reject: one call with the same throwaway-key signature returns 0 when the slot holds that key's address and 11 when it does not. setter: replacement needs the admin role. whole: the whole function body.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: whole: the approval function body, lines 1868-1899, read as one source check holding the comparison cmp.
- Ruled out: hub-deposit: the relay hub deposit reads 0, stated as a read value only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
