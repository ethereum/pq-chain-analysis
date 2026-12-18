---
id: redstonepulloracle-470139ef-rotate-signer-before-migrating
format: 2
title: RedStone oracle must rotate a signer before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once signers take real code; the manager can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  name: RedStonePullOracle
  project: tokemak
  code: verified
  code_url: https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code
  copies: 2
  family: 703ac7e99a527772afedb0a03557ba82
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 107
impact: liveness
action: Before a RedStone signer moves its account to real code, have the oracle manager replace it with registerAuthorizedSigners.
evidence_level: source
checks:
- id: rec
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: lib/redstone-evm-connector/packages/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each package signer is recovered with ECDSA
  for:
  - justification
  - what
- id: idx
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  lines:
  - 192
  - 194
  has: revert SignerNotAuthorised(signerAddress);
  says: a recovered address outside the stored list is rejected
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  lines:
  - 173
  - 183
  has: public hasRole(Roles.ORACLE_MANAGER)
  says: the oracle manager replaces the signer list
  for:
  - action
  - evidence-1
  - justification
- id: set
  source: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  file: src/oracles/providers/RedStonePullOracle.sol
  line: 131
  has: customOracle.setPrices(baseTokens, values, queriedTimestamps, denominations);
  says: the prices go to the custom oracle
  for:
  - what
- id: thr
  call: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three distinct signers are required
  for:
  - what
- id: signers
  call: '0x470139efeee7c481d08eb0898af87ee9a8b0a0ea'
  fn: authorizedSigners()(address[])
  is:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  - '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  - '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  - '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  says: five stored signers
  for:
  - what
- id: mgr
  call: '0x37767cbff88cb623e9404e959560984f7d742df6'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xced6982f480260bdd8ad5cb18ff2854f0306d78d904ad6cc107e8f3a0f526c18'
  - '3'
  is: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  says: an ORACLE_MANAGER member
  for:
  - action
  - justification
- id: mgrnonce
  nonce: '0x123cc4afa59160c6328c0152cf333343f510e5a3'
  min: 4065
  says: the manager is a live account
  for:
  - action
  - justification
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer has no code
  for:
  - what
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer has no code
  for:
  - what
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer has no code
  for:
  - what
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer has no code
  for:
  - what
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-470139ef, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Tokemak oracle with RedStone signers: recovered signers must be in a stored list of 5 (threshold
    3), and the ORACLE_MANAGER role (0x123c...e5a3, live, 4,065 transactions) can replace them with registerAuthorizedSigners.
    Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL. The address''s sender-gas-limits card is separate.
    Refuter agreed with no objection.'
related: []
---

## What happens

This adapter sets Tokemak's custom oracle prices from RedStone packages signed with ECDSA by at least 3 of its 5 stored signers. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Once three of the five take real code, price updates fail.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x470139efeee7c481d08eb0898af87ee9a8b0a0ea#code) rejects any recovered address not in the stored list; registerAuthorizedSigners replaces the list for the oracle manager.

## Reviewer notes

### Mechanism

updatePriceWithFeedId (CUSTOM_ORACLE_EXECUTOR only) extracts the RedStone payload; each data package's signer is recovered with ecrecover (SignatureLib line 25, RedstoneConsumerBase line 233) and looked up in signerAddressToIndex (RedStonePullOracle 192-194), and the threshold (3) of distinct signers is required. The prices go to customOracle.setPrices (line 131). registerAuthorizedSigners (173-184) and setUniqueSignersThreshold (141-145) are guarded by ORACLE_MANAGER on the access controller; one member is an EOA with nonce 4065.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A caller path around the recovery: the executor role only submits the payload; no branch skips the signer check.
- Ruled out: An ERC-1271 path: the lookup takes only the ecrecover result.
- Ruled out: The sender-gas-limits finding on this address is filed separately.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
