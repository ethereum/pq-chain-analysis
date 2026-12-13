---
id: trenchoracleregistry-5c7e3752-rotate-signer-before-migrating
format: 2
title: The quote signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Quotes count only from a stored signer; a signer that moves to real code is refused until the owner
  replaces its key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  name: TrenchOracleRegistry
  code: bytecode
  code_url: https://etherscan.io/address/0x5c7e3752d7d38dd56ba93425ad00747932904a1c#code
  proxy_of: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  copies: 4
  family: 746974709eabe1b1ce105ab21603e4af
  upgradeable: 'yes'
  admin: '0x1d6bb6d4137f9bda217b328d45c898895e655900'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 169
impact: liveness
action: Replace the signer key with setSigner before that signer's account takes real code; an EIP-7702 delegation
  still works.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  is: contract
  bytes: 704
  says: the address is a 704-byte proxy
  for:
  - notes
- id: impl-code
  code: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  is: contract
  bytes: 13698
  says: the code behind the proxy is 13,698 bytes
  for:
  - notes
- id: sel-setsigner
  selector: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  fn: setSigner(address,bool)
  says: the running code has setSigner(address,bool)
  for:
  - action
  - justification
  - what
- id: sel-issigner
  selector: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  fn: isSigner(address)
  says: the running code has isSigner(address)
  for:
  - notes
- id: ecdsa
  bytecode: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  has: '0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0'
  says: the secp256k1 half-order bound of OpenZeppelin's ECDSA.recover is in the code
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  has: '0x4176fec83739e565599d222b88f87d84e7bf78092c079219ded28dcc18eaadaf'
  says: the EIP-712 type hash of the signed quote is in the code
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  has: '0x60015afa'
  says: the recovery calls the ecrecover precompile with all gas forwarded
  for:
  - evidence-1
  - what
- id: signer-read
  bytecode: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  has: '0x6006915f52525f20541615'
  says: the recovered address is looked up in the signer mapping at slot 6
  for:
  - evidence-1
  - what
- id: no-erc1271
  selector: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check for a signer with code
  for:
  - evidence-1
  - what
- id: name-string
  bytecode: '0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d'
  has: '0x5472656e63684f7261636c655265676973747279'
  says: the code carries the EIP-712 name TrenchOracleRegistry
  for:
  - name
- id: issigner-true
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: isSigner(address)(bool)
  args:
  - '0x48168258594ae1309ffd08844320db8e9308483d'
  is: true
  says: the signer set holds the key setSigner added
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: owner()(address)
  is: '0xa144bdd11ef88edcf80d302477232328429d288e'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xa144bdd11ef88edcf80d302477232328429d288e'
  is: empty
  says: the owner is an account, not a contract
  for:
  - notes
- id: owner-nonce
  nonce: '0xa144bdd11ef88edcf80d302477232328429d288e'
  is: 2
  says: the owner has sent transactions, so it is live
  for:
  - notes
- id: signer-code
  code: '0x48168258594ae1309ffd08844320db8e9308483d'
  is: empty
  says: the signer is an account, not a contract
  for:
  - notes
- id: set-owner-only
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: setSigner(address,bool)
  args:
  - '0x48168258594ae1309ffd08844320db8e9308483d'
  - true
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: setSigner from an address that is not the owner reverts with OwnableUnauthorizedAccount
  for:
  - evidence-3
- id: set-by-owner
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  data: '0x31cb610500000000000000000000000048168258594ae1309ffd08844320db8e9308483d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa144bdd11ef88edcf80d302477232328429d288e'
  is: ''
  says: a setSigner call from the owner goes through
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-tx
  tx: '0x4ba3837a1148fd95450852a8fe03e3f4506297a4571b51b96edd8fb60f816832'
  to: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  ok: true
  says: setSigner added the key in a transaction to this address
  for:
  - evidence-2
- id: signer-log
  logs: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  topic: '0xfc4acb499491cd850a8a21ab98c7f128850c0f0e5f1a875a62b7fa055c2ecf19'
  from: 26102616
  to: 26102616
  has: 48168258594ae1309ffd08844320db8e9308483d
  says: the setSigner event of that block names the key
  for:
  - evidence-2
- id: core
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: core()(address)
  is: '0xcab3e0cec37f50f5d9f8973e1f46881435228ec1'
  says: the router the registry names as its core
  for:
  - what
- id: quote-admin
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: quoteAdmin()(address)
  is: '0xbeb76a70c82b09e30b2008eafa7f987987ec9e0b'
  says: the account that submits signed quotes
  for:
  - notes
- id: quote-admin-nonce
  nonce: '0xbeb76a70c82b09e30b2008eafa7f987987ec9e0b'
  is: 132
  says: the quote admin has sent transactions, so it is live
  for:
  - notes
- id: price-core-only
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: price(address,bytes)(uint256,uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xdc96dfde'
  says: price reverts unless the caller is the core
  for:
  - what
- id: price-core
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: price(address,bytes)(uint256,uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0x
  from: '0xcab3e0cec37f50f5d9f8973e1f46881435228ec1'
  is:
  - 1000000000000000000
  - 0
  says: the core gets an answer for USDC from its stored quote
  for:
  - what
- id: price-unquoted
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  fn: price(address,bytes)(uint256,uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0x
  from: '0xcab3e0cec37f50f5d9f8973e1f46881435228ec1'
  reverts_with: '0x70cc4d39000000000000000000000000000000000000000000000000000000000000dead'
  says: price reverts QuoteUnknown for a token with no quote
  for:
  - what
- id: quote-usdc
  call: '0x5c7e3752d7d38dd56ba93425ad00747932904a1c'
  data: '0xc23cb92a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000006abf42e3000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the registry returns a stored quote for USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c7e3752, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified code, so the card is a candidate on bytecode evidence: the proxy 0x5c7e3752 runs implementation
    0x77dc6f63, which recovers a quote signature with ecrecover into a signer set read as SLOAD(keccak(signer, 6));
    the signer 0x48168258 has no code and nonce 0, and setSigner from owner() succeeds at the block. The core 0xcab3
    holds this registry and calls price(). The signed path last ran at block 26,251,386, and ownership moved from
    the old owner and quote admin 0xbeb76a to 0xa144 (nonce 2) just after; the new owner''s setSigner call succeeds
    at the pinned block, but the refuter notes it should be confirmed as the team. The registry keeps a per-token
    source config, so the signer only gates tokens whose source is the signed quote (USDC prices without a signature;
    a launch token with only that source reverts 0xa99530fc). The quote admin submitter has no ABI name. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The implementation recovers the quote signature with ecrecover and looks the address up in a storage signer set, setSigner from the owner succeeds, and a stranger's call reverts."
  claims: "7d0184c521d435d8617176d09722119e6f3b06f4883c124d25867fb0183bdee6"
related: []
---

## What happens

The registry keeps a price quote per token and accepts one only when its ECDSA signature recovers to a key in the owner's signer set. A signer whose account takes real code is no longer recovered, so its quotes are refused until the owner replaces its key. The core it names reads those quotes.

## Evidence

- [The registry's code](https://etherscan.io/address/0x77dc6f6361b7b99456fc3761ce5b7dda80d83f9d#code) recovers the quote's signer with ECDSA and looks the address up in the signer set kept in storage.
- [setSigner](https://etherscan.io/tx/0x4ba3837a1148fd95450852a8fe03e3f4506297a4571b51b96edd8fb60f816832) added the signer key, and the registry still counts it at the block.
- Only the [owner](https://etherscan.io/address/0xa144bdd11ef88edcf80d302477232328429d288e) can call setSigner; any other caller reverts.

## Reviewer notes

### Mechanism

Read through the proxy 0x5c7e3752...; the code that runs is the unverified implementation 0x77dc6f63..., so this card rests on bytecode and calls. The quote admin's submitter (selector 0x894f94e4) writes a quote per token into the mapping at slot 3 and calls the internal verifier at 0x229f. The verifier builds an EIP-712 digest (type hash 0x4176fec8..., the 0x1901 prefix, the domain separator of the name TrenchOracleRegistry), recovers the signer with OpenZeppelin's ECDSA (the secp256k1 half-order bound 0x7fff...20a0 is in the code) through the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL: all gas forwarded, no fixed amount), and requires SLOAD(keccak256(signer, 6)) & 0xff != 0, the mapping isSigner(address) reads. A false result reverts with 0x8be3b979. setSigner(address,bool) writes the same mapping behind OpenZeppelin's Ownable check (custom error 0x118cdaa7); the owner is 0xA144bDd1..., an EOA with nonce 2 at the block. isSigner(0x48168258...) is true at the block; setSigner added that key in block 26,102,616. price(address,bytes) reverts unless the caller is the core the registry names (0xCab3E0ce...), reverts QuoteUnknown for a token with no quote, and answers for USDC from its stored quote.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL), so the extra cost of the change does not fail the call.
- Ruled out: an ERC-1271 path for a signer with code: the verifier calls ecrecover and then reads the stored set; no isValidSignature call is on the path.
- Ruled out: the key unset: isSigner(0x48168258594ae1309ffd08844320db8e9308483d) is true at the block, and setSigner added it in block 26,102,616.
- Ruled out: the address not in use: getQuote(USDC) returns a stored quote, so the address is in use.
- Ruled out: the path closed: the quote admin (0xbeb76a70...) is an EOA with nonce 132 at the block and the owner can replace it, so signed quotes can still be submitted.
- Ruled out: the owner dead or renounced: 0xA144bDd1... is an EOA with nonce 2 at the block, and a setSigner call from it goes through.
- Ruled out: the three other addresses that run this code: this card is this address's own, and this address is in use.
- Ruled out: a sender's gas limit: the dossier holds no replay of a transaction of this address, so none is cited as failing on its sender's gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
