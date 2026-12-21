---
id: otoro-41078731-rotate-signer-before-migrating
format: 2
title: Otoro whitelist mints refuse its signing keys if they move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing key moves to real code; the operator can replace either key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  name: Otoro
  code: verified
  code_url: https://etherscan.io/address/0x4107873164d3f7ad5e22a186f70b6976183862ba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e8c4a42260dec6f19f6dde45f0b7938f18c73c0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Replace the whitelist and OG keys with setWhitelistSigningKey and setOgSigningKey before moving either to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/RequestSigning.sol
  line: 98
  has: return digest.recover(signature);
  says: the signer is recovered with ECDSA from an EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: wlcmp
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/RequestSigning.sol
  line: 69
  has: return getEIP712RecoverAddress(signature) == whitelistKey;
  says: a whitelist signature must recover to the stored whitelistKey
  for:
  - evidence-1
  - justification
  - what
- id: ogcmp
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/RequestSigning.sol
  line: 74
  has: return getEIP712RecoverAddress(signature) == ogKey;
  says: an OG signature must recover to the stored ogKey
  for:
  - evidence-1
  - justification
  - what
- id: oggate
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/Otoro.sol
  line: 128
  has: require(isOG(signature), "Not OG whitelisted.");
  says: mintOg requires an OG signature
  for:
  - what
- id: wlgate
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/Otoro.sol
  line: 189
  has: require(isWhiteListed(signature), "Not whitelisted.");
  says: mintToken in the private sale requires a whitelist signature
  for:
  - what
- id: setwl
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/RequestSigning.sol
  lines:
  - 50
  - 54
  has: whitelistKey = newSigningKey;
  says: setWhitelistSigningKey, operator only, replaces the whitelist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setog
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/RequestSigning.sol
  lines:
  - 58
  - 60
  has: ogKey = newSigningKey;
  says: setOgSigningKey, operator only, replaces the OG key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opmod
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/Roles.sol
  line: 19
  has: msg.sender == operatorAddress,
  says: onlyOperator admits the stored operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enable
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/BlockbasedSale.sol
  line: 220
  has: function enablePrivateSale() external onlyOperator {
  says: the operator can switch the sale back to the private phase
  for:
  - evidence-2
  - what
- id: blocks
  source: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  file: contracts/lib/BlockbasedSale.sol
  lines:
  - 123
  - 127
  has: privateSale = _privateSale;
  says: the operator can set new private sale blocks
  for:
  - evidence-2
  - what
- id: operator
  call: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  fn: operatorAddress()(address)
  is: '0x4e8c4a42260dec6f19f6dde45f0b7938f18c73c0'
  says: the operator at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opnonce
  nonce: '0x4e8c4a42260dec6f19f6dde45f0b7938f18c73c0'
  min: 44
  says: the operator is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: wlkey
  call: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  fn: whitelistKey()(address)
  is: '0xc7a7f91a6e542ee438ab11aff6f8e43118ab0e77'
  says: the whitelist key is set
  for:
  - what
- id: ogkey
  call: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  fn: ogKey()(address)
  is: '0xab633c14d4f04e22e98576820f110061d0031ec4'
  says: the OG key is set
  for:
  - what
- id: state
  call: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  fn: getStateName()(string)
  is: PublicSaleEnd
  says: the sale has ended at the block
  for:
  - evidence-2
  - what
- id: minted
  call: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  fn: totalPrivateSaleMinted()(uint256)
  is: 1684
  says: 1,684 tokens were minted in the private sale
  for:
  - what
- id: cap
  call: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  fn: privateSaleCapped()(uint256)
  is: 7760
  says: the private sale cap of 7,760 is not reached
  for:
  - what
- id: no1271
  bytecode: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: no1271s
  bytecode: '0x4107873164d3f7ad5e22a186f70b6976183862ba'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41078731, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Otoro: whitelist and OG mints accept a buyer only if ecrecover returns one of two stored keys (no
    ERC-1271); the operator, also the owner and a live account, can replace both keys and reopen the private sale
    (1,684 of 7,760 minted). Dormant at the block. PQ-17, INFORMATIONAL. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isOG/isWhiteListed compare ECDSA recovery with stored keys (RequestSigning.sol:69,74); operator can rotate keys and reopen private sale; state PublicSaleEnd read"
  claims: "1828e4378fe2c86801311fa43793b10e190ead325a63fba870273fb8e77e3a9c"
related: []
---

## What happens

Otoro's whitelist and OG mints accept a buyer only with an ECDSA signature from one of two stored keys. The sale has ended; its live operator can reopen a private sale and replace either key. A key whose account takes real code stops working; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x4107873164d3f7ad5e22a186f70b6976183862ba#code) recovers the buyer's signature with ECDSA and compares it with whitelistKey or ogKey.
- The [operator](https://etherscan.io/address/0x4e8c4a42260dec6f19f6dde45f0b7938f18c73c0) can set both keys and reopen the private sale, which shows as ended.

## Reviewer notes

### Mechanism

mintOg and mintToken, in the private sale state, require isOG or isWhiteListed. Both rebuild an EIP-712 digest over msg.sender and recover the signer with OpenZeppelin ECDSA, then compare it with the stored ogKey or whitelistKey. setOgSigningKey and setWhitelistSigningKey (onlyOperator) replace the keys; enablePrivateSale and setPrivateSaleBlocks (onlyOperator) reopen the private sale. The operator is an EOA that has sent 44 transactions, and is also the owner. At the block getState is PublicSaleEnd, the private sale cap of 7,760 is not reached (1,684 minted), so the signed path is dormant but can be reopened.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor its shifted form 0b135d3f appears in the runtime code.
- Ruled out: a closed path: the sale ended, but the operator EOA (nonce 44) can call enablePrivateSale and setPrivateSaleBlocks, and the private cap is not reached.
- Ruled out: a key already in code: both signing keys have no code and nonce 0 at the block.
- Ruled out: a break with nobody migrating: recovery goes through OpenZeppelin ECDSA with no fixed gas, and no replay is recorded for this code.
- Ruled out: a direct path: the public sale and airdrop mint without a signature, but neither gives the whitelist price or allocation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
