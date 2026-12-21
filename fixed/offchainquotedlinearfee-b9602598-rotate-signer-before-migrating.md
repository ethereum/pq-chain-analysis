---
id: offchainquotedlinearfee-b9602598-rotate-signer-before-migrating
format: 2
title: Fee quotes are refused if the quote signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves its account to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  name: OffchainQuotedLinearFee
  label: 'deployed by KiiChain: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb96025987c0c10c751517fd2ccf5767245b027bc#code
  copies: 130
  family: c94bac45ba991530c522bbcc6f8cfac3
  upgradeable: 'no'
  admin: '0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new quote signer with addQuoteSigner and remove the old one before the signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 169
  has: address signer = ECDSA.recover(digest, signature);
  says: submitQuote recovers the quote's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  source: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  file: contracts/libs/AbstractOffchainQuoter.sol
  line: 170
  has: if (!isQuoteSigner(signer)) revert InvalidSigner();
  says: a recovered address outside the quote-signer set is refused
  for:
  - evidence-1
  - justification
  - what
- id: submit
  source: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  file: contracts/libs/AbstractOffchainQuoter.sol
  lines:
  - 84
  - 95
  has: _verifyQuoteSigner(sq, signature);
  says: submitQuote, the only way a quote enters, always verifies the signature
  for:
  - what
- id: add
  source: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  lines:
  - 144
  - 146
  has: function addQuoteSigner(address _signer) external onlyOwner {
  says: the owner can add a quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  lines:
  - 148
  - 150
  has: function removeQuoteSigner(address _signer) external onlyOwner {
  says: the owner can remove a quote signer
  for:
  - action
  - evidence-2
- id: fallback
  source: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  file: contracts/token/fees/OffchainQuotedLinearFee.sol
  line: 196
  has: return _singleQuote(_computeLinearFee(maxFee, halfAmount, _amount));
  says: with no valid quote, the fee falls back to the fixed linear fee set at deployment
  for:
  - what
- id: signers
  call: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  fn: isQuoteSigner(address)(bool)
  args:
  - '0x6bb7818bbe8d88094cf3620e58bc6bbed542b867'
  is: true
  says: 0x6bb7...b867 is in the quote-signer set
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x6bb7818bbe8d88094cf3620e58bc6bbed542b867'
  is: empty
  says: the quote signer has no code at the block
  for:
  - what
- id: owner
  call: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  fn: owner()(address)
  is: '0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e'
  says: the owner that can change the quote signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e'
  min: 1918
  says: the owner has sent 1,918 transactions, so its key is live
  for:
  - justification
- id: add-guard
  call: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  data: '0xb5727e6a000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one else can add a quote signer
  for:
  - evidence-2
- id: refuse-call
  call: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  data: '0x33ef6c650000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000006afd1d970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x815e1d64'
  says: a valid quote signed by a key outside the set reverts with InvalidSigner()
  for:
  - evidence-1
- id: add-call
  call: '0xb96025987c0c10c751517fd2ccf5767245b027bc'
  data: '0xb5727e6a000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e'
  is: 0x
  says: the owner can add a quote signer
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9602598, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hyperlane OffchainQuotedLinearFee (verified since the first reading; rewritten from source):
    a fee quote counts only with an ECDSA signature of its one stored quote signer (no code), with no ERC-1271 path;
    if refused, transfers pay the fixed fallback fee until the owner (live, owner-only add and remove) sets a new
    signer. Re-rated from LOW to INFORMATIONAL PQ-17. Candidate: which warp route uses it, and who holds the signer
    key, are open. Refuters agreed with both versions.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover then isQuoteSigner (AbstractOffchainQuoter.sol:169-170) gates submitQuote; quoteSigners() at the block returns only codeless 0x6bb7...b867; owner-only add/remove"
  claims: "aaab141f25a13aa5cab1649f80a05c66cda698efa0ff3d07b1b59a50b3cc8ce0"
related: []
---

## What happens

This fee contract accepts a signed fee quote only from a key in its stored quote-signer set, which holds one plain key. If that account takes real code, its quotes are refused and fees fall back to the fixed default until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0xb96025987c0c10c751517fd2ccf5767245b027bc#code) recovers a quote's signer with ECDSA and rejects any signer outside its quote-signer set.
- The [owner](https://etherscan.io/address/0x1cfd6a81e98de59e3eeb3ae35c3cb13fcb586e1e) can add and remove quote signers; one signer is set at this block.

## Reviewer notes

### Mechanism

Verified source (Hyperlane's AbstractOffchainQuoter mixin). submitQuote (AbstractOffchainQuoter.sol 84-109) checks expiry and submitter, then _verifyQuoteSigner (153-171) builds the EIP-712 digest, recovers the signer with OpenZeppelin ECDSA.recover (line 169, ecrecover with all gas) and reverts InvalidSigner unless isQuoteSigner (line 170). A valid quote is stored as transient or standing; quoteTransferRemote (OffchainQuotedLinearFee.sol) uses it, else falls back to the immutable LinearFee parameters (line 196). addQuoteSigner and removeQuoteSigner (144-150) are onlyOwner. At block 26,438,999 the set holds 0x6bb7...b867, which has no code; the owner 0x1cfd...6e1e has nonce 1,918 and can add a signer (eth_call). An eth_call with a quote signed by private key 1 reverts InvalidSigner. The contract holds no ETH and no priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyQuoteSigner only compares the ECDSA-recovered address (lines 153-171), and the code has no isValidSignature selector.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: the family's replay 0x117d218a...f690 calls a copy at 0xbb62726a...622d, not this address, and fails under EIP-8151 alone; it belongs to a sender-gas-limits row of that copy and is not cited here.
- Ruled out: a direct path for the signer: quotes enter only through submitQuote, which always recovers a signature; without one, transfers are charged the fixed fallback fee, a different fee from the signed one.

### Questions

- Which warp route, if any, uses this address as its fee contract? No transaction called it in the 90 days to the block (dossier lead); the answer needs logs or the router's configuration.
- Who holds the quote-signer key 0x6bb7818bbe8d88094cf3620e58bc6bbed542b867: the owner's team or a separate quote service?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
