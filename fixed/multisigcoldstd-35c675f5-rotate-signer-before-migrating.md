---
id: multisigcoldstd-35c675f5-rotate-signer-before-migrating
format: 2
title: Multisig managers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a manager moves to real code; the other managers can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35c675f5db3405a8c7d23b2acb7eceb03f298a88'
  name: MultiSigColdStd
  code: verified
  code_url: https://etherscan.io/address/0x4237a501098e299adba3416041583543a7c362f1#code
  proxy_of: '0x4237a501098e299adba3416041583543a7c362f1'
  copies: 3
  family: 27688d81e027f5a25c5c9593d8cd6682
  upgradeable: 'no'
  admin: '0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace a manager key with addManager and rmManager before moving that manager's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4237a501098e299adba3416041583543a7c362f1'
  file: MultiSig.sol
  line: 230
  has: currentOwner = ecrecover(getHashWithTimestamp(dataHash, t), v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x4237a501098e299adba3416041583543a7c362f1'
  file: MultiSig.sol
  line: 232
  has: if (currentOwner != managers[j]) revert InvalidSignature();
  says: the recovered address must equal the stored manager at the signature's index, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x4237a501098e299adba3416041583543a7c362f1'
  file: MultiSig.sol
  line: 134
  has: function addManager(
  says: addManager installs a manager when the current managers' signatures approve it
  for:
  - action
  - justification
  - what
- id: rm
  source: '0x4237a501098e299adba3416041583543a7c362f1'
  file: MultiSig.sol
  line: 157
  has: function rmManager(
  says: rmManager removes a manager when the current managers' signatures approve it
  for:
  - action
  - justification
  - what
- id: consume
  source: '0x4237a501098e299adba3416041583543a7c362f1'
  file: MultiSig.sol
  line: 59
  has: function _consumeMultisig(bytes memory signatures, bytes memory transactions) internal {
  says: the signature check used by the manager functions
  for:
  - what
- id: info
  call: '0x35c675f5db3405a8c7d23b2acb7eceb03f298a88'
  fn: getManagerInfo()(uint256,uint256,address[])
  args: []
  is:
  - '3'
  - '86400'
  - - '0x17c97333c6ce5d15aD5a47A806123FE45aB1c8aD'
    - '0x681818B36B58C00b8F4b0f900f8FCE2D4383bEf3'
    - '0xbd5FF3C117fD9578EeEf399020A1A8C32eb76C74'
    - '0xC6d8eaB8F1d8fD31B796afE1164F1BBeF181e68d'
  says: three signatures of the four stored managers are required
  for:
  - what
- id: code0
  code: '0x17c97333c6ce5d15ad5a47a806123fe45ab1c8ad'
  is: empty
  says: this manager's account has no code
  for:
  - notes
- id: code1
  code: '0x681818b36b58c00b8f4b0f900f8fce2d4383bef3'
  is: empty
  says: this manager's account has no code
  for:
  - notes
- id: code2
  code: '0xbd5ff3c117fd9578eeef399020a1a8c32eb76c74'
  is: empty
  says: this manager's account has no code
  for:
  - notes
- id: code3
  code: '0xc6d8eab8f1d8fd31b796afe1164f1bbef181e68d'
  is: empty
  says: this manager's account has no code
  for:
  - notes
- id: nonce2
  nonce: '0xbd5ff3c117fd9578eeef399020a1a8c32eb76c74'
  is: 3
  says: this manager has sent transactions
  for:
  - notes
- id: nonce3
  nonce: '0xc6d8eab8f1d8fd31b796afe1164f1bbef181e68d'
  is: 3
  says: this manager has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x35c675f5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: not all admin calls are signed by the four managers; setMultiSigAgentAddr uses only the
    managers of the second multisig multiSigUtc and setPrimAgentProfitPercAndFeeRate needs them too; the card should
    say most admin calls and name that second multisig (the card was edited after this answer)'
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: manager-signed admin calls of a 3-of-4 manager multisig verified by bare
    ecrecover (no ERC-1271 branch); a manager can be swapped by signature before its account takes code; the refuter''s
    objection (not every admin call is signed by these four managers) fixed by saying ''manager-signed admin calls''.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMultiSigSignature (MultiSig.sol:230-232) ecrecovers and compares each of managerNumber=3 signatures to managers[j]; getManagerInfo reads 3 and 4 managers; add/rmManager use _consumeMultisig."
  claims: "07dd9442d25a2fb37809cd3f4b95e5d2a7ee56b487b93a245bdb3e2ae6250c8e"
related: []
---

## What happens

The multisig runs its manager-signed admin calls when three of four stored managers sign with ECDSA. A manager whose account takes real code stops counting; managers can swap keys by signature.

## Evidence

- [verifyMultiSigSignature](https://etherscan.io/address/0x4237a501098e299adba3416041583543a7c362f1#code) compares each recovered address with the stored manager.

## Reviewer notes

### Mechanism

ecdsa and cmp show each signature recovered and compared with the stored manager; add and rm show the managers replace keys by signature; info shows the set read; code0 to code3 show no manager has code; nonce2 and nonce3 show two have sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for managers with code: cmp shows the only comparison is the recovered address against the stored manager.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its managers' own signatures change the set.
- 2026-12-28: re-read: the managers' signatures change only settings and sweeps; an operator moves funds to the hot pool by a direct call, so only the managers, whose own accounts can vouch, lose: covered, and it returns to fixed/.
