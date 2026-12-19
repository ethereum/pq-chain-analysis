---
id: berezkawithdraw-ce90d38b-rotate-signer-before-migrating
format: 2
title: Berezka withdrawals stop if the oracle's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle's account takes real code, and the owner can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  name: BerezkaWithdraw
  code: verified
  code_url: https://etherscan.io/address/0xce90d38b084aad57bc26c5c66f377d6df7882846#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb268f5751f51c462907addd4814eb8305664cf59'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setOracleAddress with a new key before the oracle's account takes real code.
evidence_level: source
checks:
- id: gate
  source: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  file: contracts/Withdraw.sol
  line: 51
  has: withValidOracleData(
  says: withdraw runs the oracle-signature modifier before paying out
  for:
  - what
- id: ecdsa
  source: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  file: contracts/common/BerezkaOracleClient.sol
  line: 95
  has: address signer = ecrecover(signedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  file: contracts/common/BerezkaOracleClient.sol
  line: 77
  has: return recover(_price, _timestamp, _token, _signature) == oracleAddress;
  says: the recovered address must equal the stored oracle address
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  file: contracts/common/BerezkaOracleClient.sol
  lines:
  - 145
  - 147
  has: function setOracleAddress(address _oracleAddres) public onlyOwner {
  says: the owner can replace the stored oracle address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  fn: owner()(address)
  is: '0xb268f5751f51c462907addd4814eb8305664cf59'
  says: the owner who can call setOracleAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerplain
  code: '0xb268f5751f51c462907addd4814eb8305664cf59'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - action
  - evidence-2
- id: oracle
  call: '0xce90d38b084aad57bc26c5c66f377d6df7882846'
  fn: oracleAddress()(address)
  is: '0x3abdb13b060cd4259a5ae63ffeb689f7bd799cde'
  says: the stored oracle key
  for:
  - evidence-3
  - what
- id: oracleplain
  code: '0x3abdb13b060cd4259a5ae63ffeb689f7bd799cde'
  is: empty
  says: the oracle key has no code
  for:
  - evidence-3
- id: oraclenonce
  nonce: '0x3abdb13b060cd4259a5ae63ffeb689f7bd799cde'
  is: 0
  says: the oracle key has sent no transaction
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ce90d38b, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Berezka withdrawals stop if the oracle''s account takes real code. BerezkaWithdraw swaps DAO tokens
    for stable coins at a price that the oracle''s key signs with ECDSA. If the oracle''s account takes real code,
    its signatures stop counting and withdrawals stop; an EIP-7702 delegation keeps working. The owner can set a
    new oracle key. Call setOracleAddress with a new key before the oracle''s account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

BerezkaWithdraw swaps DAO tokens for stable coins at a price that the oracle's key signs with ECDSA. If the oracle's account takes real code, its signatures stop counting and withdrawals stop; an EIP-7702 delegation keeps working. The owner can set a new oracle key.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xce90d38b084aad57bc26c5c66f377d6df7882846#code) compares the ecrecover result with the stored oracle address.
- [setOracleAddress](https://etherscan.io/address/0xce90d38b084aad57bc26c5c66f377d6df7882846#code) lets the owner, a plain account, replace the oracle key.
- The [oracle key](https://etherscan.io/address/0x3abdb13b060cd4259a5ae63ffeb689f7bd799cde) is a plain account today and has never sent a transaction.

## Reviewer notes

### Mechanism

withdraw (Withdraw.sol line 51) runs the modifier withValidOracleData, which requires isValidSignature. isValidSignature (BerezkaOracleClient.sol line 77) calls recover, which uses ecrecover (line 95) on the price, timestamp and token, and compares the result with the stored oracleAddress. There is no ERC-1271 branch and no other way to pass. setOracleAddress (line 145) is onlyOwner and replaces oracleAddress. Under EIP-8151, ecrecover returns nothing for an oracle account with real code, so the comparison fails and withdraw reverts until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: the source has none (no isValidSignature call on the signer, no code.length).
- Ruled out: a withdraw path without the oracle signature: withdraw is the only function that pays out and it carries the modifier (line 51).
- Ruled out: a rated issue: the replay of the last real call (tx 0x8e17...1b44) still succeeds under EIP-8151 alone, so nothing here breaks without the oracle moving to real code; the oracle key has sent no transaction (nonce 0) and the owner is a plain account that has sent transactions.
- Ruled out: copies: the family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
