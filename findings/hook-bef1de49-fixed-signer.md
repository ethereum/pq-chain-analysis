---
id: hook-bef1de49-fixed-signer
format: 2
title: Hook Token claims stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the fixed signer''s account takes real code, claimants lose their claims; they cannot make it vouch or replace it.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  name: Hook
  code: verified
  code_url: https://etherscan.io/address/0xbef1de4954dd3010df857dcd831264bb7c6868ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0be648b69e2158ff153431bc95111d70808640a6'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Pay pending claims or call disableMint before moving the signer's account to real code; the signer cannot
  be replaced.
evidence_level: source
checks:
- id: cmp
  source: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  file: Hook.sol
  line: 538
  has: require((recoverSigner(message, sig) == _signerAddress), "SIGFAIL");
  says: mint accepts only a signature that recovers to _signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  file: Hook.sol
  line: 554
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover only
  for:
  - what
- id: pay
  source: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  file: Hook.sol
  line: 541
  has: _transfer(_signerAddress, _receiver, _amount);
  says: a claim is paid from the signer's own balance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signer-set
  source: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  file: Hook.sol
  line: 499
  has: _signerAddress = creator;
  says: the constructor sets the signer; no other line writes it
  for:
  - action
  - justification
  - what
- id: enabled-req
  source: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  file: Hook.sol
  line: 536
  has: require(_mintEnabled == true, "Mint disabled");
  says: mint runs only while _mintEnabled is set
  for:
  - what
- id: disable
  source: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  file: Hook.sol
  lines:
  - 638
  - 639
  has: function disableMint() external onlyOwner()
  says: the owner can turn mint off
  for:
  - action
- id: mint-on
  storage: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  slot: '0xd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000109'
  says: 'slot 13 packs decimals 9 and _mintEnabled = true: claims are open at the block'
  for:
  - what
- id: signer
  call: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  fn: _signerAddress()(address)
  args: []
  is: '0x0be648b69e2158ff153431bc95111d70808640a6'
  says: the signer at the block
  for:
  - notes
- id: owner
  call: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  fn: owner()(address)
  args: []
  is: '0x0be648b69e2158ff153431bc95111d70808640a6'
  says: the owner is the same account as the signer
  for:
  - action
- id: signer-code
  code: '0x0be648b69e2158ff153431bc95111d70808640a6'
  is: empty
  says: the signer is a plain account with no code at the block
  for:
  - what
- id: signer-bal
  call: '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0be648b69e2158ff153431bc95111d70808640a6'
  is: '950279131262674831887408'
  says: the signer holds about 95% of the 1e24 supply, the tokens claims pay out
  for:
  - justification
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbef1de4954dd3010df857dcd831264bb7c6868ac'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: "who-sends"
  source: "0xbef1de4954dd3010df857dcd831264bb7c6868ac"
  file: "Hook.sol"
  line: 534
  has: "function mint(uint256 _amount, address _receiver, bytes memory sig) public returns (bool) {"
  says: "mint is public: the claimant sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bef1de49, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Hook Token: mint pays a claim only with a plain-ecrecover signature from _signerAddress, set only
    in the constructor (Hook.sol 499, 538, 554), and pays from the signer''s own token balance (541); claims are
    open; the signer is also the owner, a live account without code. PQ-17 INFORMATIONAL, covered (no unfixed):
    the money paid is the operator''s own, per the owner''s PQ-17 ruling of 2026-12-19, whose operator. Refuter
    agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Hook Token: mint pays a claim only with a plain-ecrecover signature from _signerAddress, set only in the constructor (Hook.sol 499, 538, 554), and pays"
  claims: "146446a9c40ed02bc83b2dc6d539f974c0499d2349f8f7704fc175d8f789bb35"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is public and pays the claimant from the signer's balance; the claimant loses and cannot make the constructor-set signer vouch"
  claims: "10ce00e9ebdf73669c4c9bed46fa5fe3bf40351c968e4f23e459524187f4362c"
related: []
---

## What happens

Hook Token's mint pays a claim from the signer's own balance when the signer's ECDSA signature recovers to a key set at deployment. Claims are open. If the signer's account takes real code, claims fail: claimants lose them, the signer keeps its tokens, and they cannot make it vouch.

## Evidence

- [mint](https://sourcify.dev/#/lookup/0xbef1de4954dd3010df857dcd831264bb7c6868ac) requires the recovered address to equal _signerAddress, then transfers from the signer to the receiver.

## Reviewer notes

### Mechanism

mint (Hook.sol 534-543) requires the receiver has not claimed and _mintEnabled is true, hashes (amount, receiver), recovers the signer with ecrecover (recoverSigner, line 554) and requires it equal _signerAddress (line 538), then moves the amount from _signerAddress's own balance to the receiver (line 541). _signerAddress is written only in the constructor (line 499); no function writes it and the contract is not upgradeable. The signer 0x0be6...40a6 is also the owner, a plain account with no code, holding about 95% of the supply. _mintEnabled is set (storage slot 13 holds 0x0109: decimals 9 and the flag 1). Anyone can call mint, so claimants submit the signatures, but what they receive is the signer's own tokens: if the signer's account takes real code and does not vouch, the signer keeps its tokens and can still pay any claimant by a direct transfer. The one who loses is the claimant, who cannot make the signer vouch or pay: unfixed third-party. The owner can close claims with disableMint (line 638).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: recoverSigner uses ecrecover only (lines 545-555).
- Ruled out: a setter for _signerAddress: only the constructor writes it (line 499); the owner functions are disableMint, enableMint, excludeAccount, includeAccount and the Ownable ones.
- Ruled out: a signature another party already acted on (PQ-15): a claim is a gift from the signer's balance, which the signer can still pay directly.
- Ruled out: a failure with nobody migrating: the recovery gets all gas through the ecrecover builtin, no fixed amount.
- Ruled out: the signer key already being a contract: no code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4883, #4903).
