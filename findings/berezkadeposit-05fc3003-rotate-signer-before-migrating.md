---
id: berezkadeposit-05fc3003-rotate-signer-before-migrating
format: 2
title: Deposits stop if the oracle key moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle's account takes real code, and the owner can replace the oracle
  address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  name: BerezkaDeposit
  code: verified
  code_url: https://etherscan.io/address/0x05fc3003bb04b1163a1433f02dcbc35871de988e#code
  copies: 1
  admin: '0xf8a8d25049ebfaf36cf1dd7ff51ebd0777fc9b32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle address with setOracleAddress before the oracle's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  file: contracts/Deposit.sol
  line: 27
  has: contract BerezkaDeposit is
  says: the contract is named BerezkaDeposit
  for:
  - name
- id: dep
  source: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  file: contracts/Deposit.sol
  line: 72
  has: withValidOracleData(
  says: deposit runs the oracle data modifier
  for:
  - what
- id: ecdsa
  source: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  file: contracts/common/BerezkaOracleClient.sol
  line: 95
  has: address signer = ecrecover(signedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  file: contracts/common/BerezkaOracleClient.sol
  line: 77
  has: == oracleAddress;
  says: the recovered address is compared with oracleAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  file: contracts/common/BerezkaOracleClient.sol
  line: 145
  has: function setOracleAddress(address _oracleAddres) public onlyOwner {
  says: setOracleAddress replaces the oracle address and only the owner may call it
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  fn: owner()(address)
  is: '0xF8a8d25049eBFAF36Cf1Dd7fF51EBD0777fC9B32'
  says: the owner at the block
  for:
  - action
  - justification
- id: oracle
  call: '0x05fc3003bb04b1163a1433f02dcbc35871de988e'
  fn: oracleAddress()(address)
  is: '0x3AbDB13B060cD4259a5ae63fFeb689f7BD799Cde'
  says: the stored oracle address at the block
  for:
  - action
  - what
- id: oraclecode
  code: '0x3abdb13b060cd4259a5ae63ffeb689f7bd799cde'
  is: empty
  says: the oracle address holds no code
  for:
  - what
- id: oraclenonce
  nonce: '0x3abdb13b060cd4259a5ae63ffeb689f7bd799cde'
  is: 0
  says: the oracle address has sent no transaction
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
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks unless the oracle''s account takes real code, and the owner
    can replace the oracle address first.; the refuter was unsure, with these remarks the reader accepted as wording
    or stated limits: state: card shows 0 txs in 90 days but never says the contract looks dormant; rule requires
    a dormancy statement; owner is a contract; that it can still call setOracleAddress is not shown.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (BerezkaOracleClient.sol:77) returns recover(...) == oracleAddress, recover uses ecrecover (:95); setOracleAddress is onlyOwner (:145); oracle has no code, nonce 0."
  claims: "46bcabee3f2b71f9896bca9b2eda740fa92be73d8a9c412f4736843de92c50f6"
related: []
---

## What happens

Deposits need a price signed by the stored oracle address, recovered with ecrecover and compared to it. An oracle account that moves to real code stops matching. At the block that account has no code and has sent no transaction.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x05fc3003bb04b1163a1433f02dcbc35871de988e#code) compares the ecrecover result with oracleAddress.
- [setOracleAddress](https://etherscan.io/address/0x05fc3003bb04b1163a1433f02dcbc35871de988e#code) replaces that address and is guarded by onlyOwner.

## Reviewer notes

### Mechanism

dep: deposit runs the withValidOracleData modifier. ecdsa: recover uses ecrecover. compare: the result is compared with oracleAddress. setter: setOracleAddress is onlyOwner. owner and oracle: the reads at the block. oraclecode and oraclenonce: the oracle account's state at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an oracle with code: compare (isValidSignature) compares the ecrecover result alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
