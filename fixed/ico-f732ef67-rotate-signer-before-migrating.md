---
id: ico-f732ef67-rotate-signer-before-migrating
format: 2
title: Nexolt sale signer key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves its account to real code; the owner, a plain account, can install
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  name: ICO
  project: nexolt
  code: verified
  code_url: https://etherscan.io/address/0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfdc5da529c43708e31d9cf60c7f96b5624dace48'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer key with updateSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  line: 211
  has: return (UtilityHelper.recoverSigner(message, _buyDetail.signature));
  says: the order's signer is recovered from its signature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/libraries/UtilityHelper.sol
  line: 23
  has: return ecrecover(message, v, r, s);
  says: recovery uses the ecrecover precompile with no other path
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 221
  - 224
  has: signerAddress == _verifyBuyDetail(_buyDetail),
  says: the recovered signer must equal the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 225
  - 228
  has: signerAddress == _msgSender(),
  says: the caller must also be the signer key
  for:
  - evidence-1
  - what
- id: credit
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 460
  - 480
  has: airDropedAmount[_userAddress].totalAllocation += _airDropTokens;
  says: a buy sends part of the tokens and records the rest as the buyer's allocation
  for:
  - what
- id: rotate
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 687
  - 690
  has: function updateSignerAddress(address _signerAddress) external onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nozero
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  line: 688
  has: require(_signerAddress != address(0), "Zero address passed.");
  says: the signer key cannot be set to zero
  for:
  - action
- id: owner
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: owner()(address)
  is: '0xfdc5da529c43708e31d9cf60c7f96b5624dace48'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xfdc5da529c43708e31d9cf60c7f96b5624dace48'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: signerAddress()(address)
  is: '0x62112047eec18438c223a43a681ac341c62a28aa'
  says: the stored signer key
  for:
  - evidence-1
  - what
- id: signereoa
  code: '0x62112047eec18438c223a43a681ac341c62a28aa'
  is: empty
  says: the signer key's account has no code
  for:
  - what
- id: phase
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: defaultPhase()(uint8)
  is: '1'
  says: the sale is in its first phase
  for:
  - evidence-3
  - what
- id: phases
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: totalPhases()(uint8)
  is: '15'
  says: the sale has 15 phases
  for:
  - evidence-3
  - what
- id: open
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  line: 231
  has: require(_phase <= totalPhases, "ICO is ended.");
  says: a buy needs the current phase to be within the total
  for:
  - what
- id: sold
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: totalTokenSold()(uint256)
  is: '0'
  says: no tokens have been sold
  for:
  - evidence-3
  - what
  - whose
- id: soldinc
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 449
  - 473
  has: totalTokenSold += _tokenAmount;
  says: every sale path adds a non-zero amount to totalTokenSold
  for:
  - what
  - whose
- id: tokeninst
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: tokenInstance()(address)
  is: '0x1191908bcd193543035dad65ad8b0d2c3a7d9aff'
  says: the token the sale delivers
  for:
  - evidence-3
  - project
  - whose
- id: tokname
  call: '0x1191908bcd193543035dad65ad8b0d2c3a7d9aff'
  fn: name()(string)
  is: Nexolt
  says: the token is Nexolt
  for:
  - project
- id: projsrc
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  line: 58
  has: IERC20Metadata public tokenInstance; /* Nexolt token instance */
  says: the source names the Nexolt token
  for:
  - project
  - what
- id: held
  call: '0x1191908bcd193543035dad65ad8b0d2c3a7d9aff'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  is: '882000000000000000000000000'
  says: the sale holds 882,000,000 NXLT
  for:
  - evidence-3
  - whose
- id: leftover
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 638
  - 649
  has: receiverAddress,
  says: unsold tokens of the last phase go to the receiver address
  for:
  - whose
- id: receiver
  call: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  fn: receiverAddress()(address)
  is: '0xfdc5da529c43708e31d9cf60c7f96b5624dace48'
  says: the receiver is the owner's account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  is: '0'
  says: the sale holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  is: '0'
  says: the sale holds no USDT
  for:
  - notes
- id: direct
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/ICO.sol
  lines:
  - 368
  - 371
  has: ) public nonReentrant onlyOwner {
  says: the owner can record an allocation without a signature
  for:
  - notes
- id: meta
  source: '0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1'
  file: contracts/utils/MetaTransaction.sol
  line: 94
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: the meta-transaction path recovers the user's signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f732ef67, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ICO (Nexolt sale) 0xf732ef67, verified. buyTokensAllocations recovers the order signer with raw
    ecrecover and requires it, and the caller, to equal signerAddress 0x6211...28aa (no code). A zero recovery never
    matches, so the call reverts once the signer''s account takes real code; an EIP-7702 delegation keeps working.
    Owner 0xfdc5...ce48 (no code) can replace the key with updateSignerAddress (onlyOwner, refuses zero). At block
    26438999 the sale is open: defaultPhase 1 of 15, it holds 882,000,000 NXLT, totalTokenSold 0, no ETH, no USDT.
    Rated INFORMATIONAL, liveness, PQ-17 rotate-signer-before-migrating. Buyer meta-tx path noted as a separate
    signed shortcut. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks confirm the live sale requires its replaceable signer's ECDSA signature; owner rotation supports PQ-17, and no duplicate exists."
  claims: "bdf35f0b4b90ad4a4e14104678e0772530822b53569243e75a1bec2f0478193e"
related: []
---

## What happens

This Nexolt sale credits a buyer who paid off-chain only when its signer key signs the order and sends it; its owner, a plain account, can replace that key. If the key's account takes real code, those orders fail; an EIP-7702 delegation keeps working. The sale is open and has sold nothing.

## Evidence

- [buyTokensAllocations](https://etherscan.io/address/0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1#code) requires the order's ECDSA signer and the caller both to be the stored signer key.
- The [owner](https://etherscan.io/address/0xfdc5da529c43708e31d9cf60c7f96b5624dace48), a plain account, can replace the signer key with updateSignerAddress.
- The [sale](https://etherscan.io/address/0xf732ef67382dda5f38f831f8e27bd0f60c2cf0d1#readContract) is in phase 1 of 15, holds 882,000,000 NXLT and has sold none.

## Reviewer notes

### Mechanism

buyTokensAllocations (ICO.sol lines 214-275) hashes the order (amount, currencyAmount, userAddress, currency, promoCode, orderId) with the personal-sign prefix and recovers its signer with the raw ecrecover precompile (UtilityHelper.recoverSigner, line 23; Solidity's ecrecover forwards all gas). It requires the recovered address to equal signerAddress (line 222) and _msgSender() to equal signerAddress too (line 226): the signer key sends the call itself, or through executeMetaTransaction with its own second ECDSA signature. Each signature is used once. It then sends 20% of the bought tokens to the buyer and records the rest as an allocation that airdrop pays later (lines 460-480). If the signer's account has real code, ecrecover returns zero, which never equals signerAddress (updateSignerAddress refuses zero, line 688), so the call reverts with Signature Invalid. updateSignerAddress (lines 687-690, onlyOwner) replaces the key. At block 26,438,999 the owner 0xfdc5...ce48 has no code, the signer 0x6211...28aa has no code, defaultPhase is 1 of 15, the sale holds 882,000,000 NXLT and totalTokenSold is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: buyTokensAllocations recovers with ecrecover only (ICO.sol line 211, UtilityHelper line 23).
- Ruled out: the same act by a direct call: the signer key calling directly still has to pass the signature check (line 222); the owner's tokensAllocation (line 371, onlyOwner) records an allocation without a signature, but by a different key, without a promo code and with a different event, so it is another act.
- Ruled out: a closed path: defaultPhase is 1 and totalPhases is 15, so the guard at line 231 passes, and the sale holds 882,000,000 NXLT to deliver.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin, which forwards all remaining gas.
- Ruled out: the buyers' executeMetaTransaction path (MetaTransaction.sol lines 35-68): a separate signed shortcut for buyers, who can call buyTokens directly; not this notice.
- Ruled out: holdings: the sale holds no ETH and no USDT; NXLT is unpriced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
