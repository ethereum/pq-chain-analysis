---
id: anc-f853b0f7-rotate-signer-before-migrating
format: 2
title: Ape Night Club's whitelist key must be rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Private-mint passes stop working if the signing key takes real code; the owner can set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  name: ANC
  code: verified
  code_url: https://etherscan.io/address/0xf853b0f7bc806d6067e42aeaa90d35c114adabfa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee9eee69614258db09e39e0fda3d73f75edaa8ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Set a new whitelist key with setWhitelistSigningAddress before the owner's account takes real code, if the
  private sale reopens.
evidence_level: source
checks:
- id: privmint
  source: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  file: contracts/ANC_reserved_airdrops.sol
  lines:
  - 91
  - 95
  has: requiresWhitelist(signature)
  says: privateMint requires the whitelist signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 67
  - 68
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored whitelist key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile with all gas
  for:
  - what
- id: setter
  source: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 47
  - 49
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner replaces the whitelist key by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: key
  storage: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  slot: '0x9'
  is: '0x000000000000000000000000ee9eee69614258db09e39e0fda3d73f75edaa8ef'
  says: the whitelist key at the block is 0xee9eee69...a8ef
  for:
  - action
  - what
- id: layout
  call: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x8499ced522e49ec530f7d7bdee3f93e3ddb286893095d7a80bc5e6983cee51de'
  says: DOMAIN_SEPARATOR equals slot 10, so slot 9 is whitelistSigningKey
  for:
  - what
- id: layout10
  storage: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  slot: '0xa'
  is: '0x8499ced522e49ec530f7d7bdee3f93e3ddb286893095d7a80bc5e6983cee51de'
  says: slot 10 holds the domain separator
  for:
  - notes
- id: owner
  call: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  fn: owner()(address)
  is: '0xee9eee69614258db09e39e0fda3d73f75edaa8ef'
  says: the owner is the same address as the whitelist key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xee9eee69614258db09e39e0fda3d73f75edaa8ef'
  is: empty
  says: the owner and key holder has no code at the block
  for:
  - action
- id: ownernonce
  nonce: '0xee9eee69614258db09e39e0fda3d73f75edaa8ef'
  min: 93
  says: the owner account has sent transactions and is live
  for:
  - notes
- id: price
  call: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  fn: privatePrice()(uint256)
  is: 0
  says: the private price is zero at the block
  for:
  - what
- id: pubprice
  call: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  fn: publicPrice()(uint256)
  is: 0
  says: the public price is zero at the block
  for:
  - notes
- id: pricereq
  source: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  file: contracts/ANC_reserved_airdrops.sol
  line: 98
  has: require(price > 0, "Private sale has not begun yet");
  says: privateMint reverts while the private price is zero
  for:
  - what
- id: setprice
  source: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  file: contracts/ANC_reserved_airdrops.sol
  line: 146
  has: function setPrivatePrice(uint256 privatePrice_) external onlyOwner {
  says: the owner can set the private price and reopen the sale
  for:
  - what
- id: supply
  call: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  fn: totalSupply()(uint256)
  is: 2222
  says: 2,222 tokens are minted
  for:
  - notes
- id: size
  call: '0xf853b0f7bc806d6067e42aeaa90d35c114adabfa'
  fn: collectionSize()(uint256)
  is: 8888
  says: the collection size is 8,888, so supply remains
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-f853b0f7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Ape Night Club private mint accepts only passes from the stored
    whitelist key (the owner), owner setWhitelistSigningAddress. Dormant: prices 0, live owner can reopen. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: private mint ECDSA vs stored key (slot 9, the owner), owner setWhitelistSigningAddress; state stated: price zero, owner can reopen"
  claims: "22aedf898e687c4776826d7644d07bcc377a77deac89e71a00c1d65447beb391"
related: []
---

## What happens

The private mint accepts a buyer only with an ECDSA signature from a stored key, which is the owner's own address. The sale is closed: its price is zero, and the owner can reopen it. If that account takes real code its passes stop working; an EIP-7702 delegation keeps working.

## Evidence

- [requiresWhitelist](https://etherscan.io/address/0xf853b0f7bc806d6067e42aeaa90d35c114adabfa#code) recovers the buyer's pass with ECDSA and requires it to equal the stored whitelist key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0xf853b0f7bc806d6067e42aeaa90d35c114adabfa#code) lets the owner replace that key at any time.

## Reviewer notes

### Mechanism

privateMint (ANC_reserved_airdrops.sol lines 91-105) runs requiresWhitelist (EIP712Whitelisting.sol lines 51-70): it requires a non-zero whitelistSigningKey, builds the EIP-712 digest of Minter(msg.sender), recovers it with OpenZeppelin ECDSA (the ecrecover builtin, all gas forwarded) and requires the result to equal whitelistSigningKey. That key is storage slot 9 (slot 10 is DOMAIN_SEPARATOR, which matches the getter), and at the block it holds 0xee9eee69...a8ef, the same address as owner(), an EOA without code and with nonce 93. setWhitelistSigningAddress (lines 47-49) is onlyOwner, a direct call needing no signature, so the owner can install a new key before or even after its account takes real code; passes signed by the old key would then need re-issuing. At the block privatePrice and publicPrice are both 0, so privateMint reverts with 'Private sale has not begun yet' (line 98) and publicMint is closed too; setPrivatePrice (line 146) is onlyOwner, so the sale is dormant and can be reopened. totalSupply is 2,222 of a collection size of 8,888.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin (ECDSA.sol line 171), which forwards all available gas.
- Ruled out: An ERC-1271 path for a signer with code: requiresWhitelist only compares the recovered address (EIP712Whitelisting.sol lines 67-68).
- Ruled out: Path closed for good: the private sale is closed at the block (privatePrice 0) but the live owner can reopen it with setPrivatePrice; supply is 2,222 of 8,888.
- Ruled out: Direct paths: the owner mints without a signature through airdrop (lines 107-118), and publicMint needs no signature once publicPrice is set; neither replaces the whitelist pass for a buyer.
- Ruled out: setAirdropRole, named in the old note, sets airdrop allowances and involves no signature.
- Ruled out: An unused address: not a proxy or implementation; the dossier lists no copies or proxies and 21 calls in the 90 days to the block (NFT transfers).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
