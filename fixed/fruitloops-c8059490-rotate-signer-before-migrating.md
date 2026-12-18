---
id: fruitloops-c8059490-rotate-signer-before-migrating
format: 2
title: FruitLoops allowlist vouchers stop counting if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's signing account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  name: FruitLoops
  code: verified
  code_url: https://etherscan.io/address/0xc805949018f8e2e957bd462a0fb52aa76d83c838#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9c5b07c27f564caf40e546c1b7aff1df5ba9fef'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Set a new voucher signer with setSigner before the owner's account moves to real code, if the allowlist
  mint reopens.
evidence_level: source
checks:
- id: verify
  source: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  file: FruitLoops.sol
  line: 3142
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: mintAllowlist requires a voucher that verifies against the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  file: FruitLoops.sol
  line: 3196
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the voucher is recovered with ECDSA and compared with the signer, with no other way to verify
  for:
  - evidence-1
  - what
- id: mint-to
  source: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  file: FruitLoops.sol
  lines:
  - 3135
  - 3144
  has: require(msg.sender == _address, "Not your voucher");
  says: the voucher's buyer must be the caller, and the tokens are minted to that buyer
  for:
  - whose
- id: setsigner
  source: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  file: FruitLoops.sol
  lines:
  - 3200
  - 3202
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the voucher signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  slot: 18
  is: '0x000000000000000000000000e9c5b07c27f564caf40e546c1b7aff1df5ba9fef'
  says: the stored voucher signer is the owner's address
  for:
  - justification
  - what
- id: owner
  call: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  fn: owner()(address)
  is: '0xe9c5b07c27f564caf40e546c1b7aff1df5ba9fef'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xe9c5b07c27f564caf40e546c1b7aff1df5ba9fef'
  is: empty
  says: the owner and signer account has no code at the block, so it signs today
  for:
  - what
- id: owner-nonce
  nonce: '0xe9c5b07c27f564caf40e546c1b7aff1df5ba9fef'
  is: 60
  says: the owner key has sent transactions
  for:
  - justification
  - what
- id: allowlist-off
  call: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  fn: isAllowlistActive()(bool)
  is: false
  says: the allowlist mint is switched off at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  fn: totalSupply()(uint256)
  is: 5555
  says: the total supply is 5,555
  for:
  - evidence-2
  - what
- id: presale-cap
  source: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  file: FruitLoops.sol
  line: 3134
  has: require(ts + _tokenAmount <= MAX_SUPPLY_PRESALE, "Purchase would exceed max tokens in the presale");
  says: allowlist mints must keep the total supply within the presale cap
  for:
  - evidence-2
  - what
- id: presale-cap-value
  call: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  fn: MAX_SUPPLY_PRESALE()(uint256)
  is: 1111
  says: the presale cap is 1,111
  for:
  - evidence-2
  - what
- id: burn
  source: '0xc805949018f8e2e957bd462a0fb52aa76d83c838'
  file: FruitLoops.sol
  lines:
  - 3183
  - 3192
  has: function burnToken(uint256 token) external {
  says: burnToken lowers the supply once the owner enables burning
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c8059490, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FruitLoops NFT: allowlist vouchers are checked against a stored ECDSA signer, the owner''s own
    account (no code, nonce 60), which the owner replaces with setSigner. Dormant (allowlist off, supply past the
    presale cap) but not closed for good, since the owner can enable burning. PQ-17 migration notice, INFORMATIONAL
    (was LOW). Fix: set another signer before the owner''s account takes code. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the recovered signer is compared with one stored key or role a live admin replaces, so a PQ-17 migration notice, INFORMATIONAL"
  claims: "c47710be87a9ea6f7ad918466a3338af73898aab009c4900c166fe090517fb1b"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: vouchers verify against the owner's stored key only; the allowlist is off with supply 5,555 over the 1,111 cap, which the card states"
  claims: "c47710be87a9ea6f7ad918466a3338af73898aab009c4900c166fe090517fb1b"
related: []
---

## What happens

FruitLoops mints allowlist NFTs to buyers with a voucher signed by its owner's ECDSA key, which the owner can change. The allowlist is off and supply is 5,555, past its 1,111 cap: the path is dormant. If the owner's account takes real code, its vouchers fail; an EIP-7702 delegation keeps working.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xc805949018f8e2e957bd462a0fb52aa76d83c838#code) recovers the voucher with ECDSA and compares it with the stored signer, which setSigner replaces.
- [The code](https://etherscan.io/address/0xc805949018f8e2e957bd462a0fb52aa76d83c838#code) caps allowlist mints at a total supply of 1,111; supply is 5,555 and the allowlist is switched off.

## Reviewer notes

### Mechanism

mintAllowlist (lines 3129-3146) requires isAllowlistActive, total supply plus the amount within MAX_SUPPLY_PRESALE (1,111), msg.sender equal to the named buyer, then _verifySignature(signer, keccak256(buyer), voucher) (line 3142), which compares the stored signer with ECDSA.recover of the eth-signed hash (line 3196), and mints to the buyer. The signer sits in storage slot 18 and equals the owner, an account with no code and nonce 60 at the block. setSigner (onlyOwner, lines 3200-3202) replaces it. At the block isAllowlistActive is false and totalSupply is 5,555 against the 1,111 presale cap, which has no setter. totalSupply is minted minus burned (ERC721A, line 2119), so the cap check could pass again only after at least 4,445 burns: the owner can enable burnToken (setBurn, setBurnDependent, setBurnContract; burnToken lines 3183-3192) and then setAllowlist(true). The path is therefore dormant, not closed for good, as long as the owner key is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature only compares with ECDSA.recover (line 3196).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA, which calls ecrecover with all remaining gas; the scan records no gas constant.
- Ruled out: closed for good: the presale cap has no setter, but supply can fall through owner-enabled burns (burnToken lines 3183-3192), and the owner key is live (no code, nonce 60).
- Ruled out: a signature-free path beside the voucher: mintPresale (line 3150 onward) mints without a voucher under the same caps, but isPresaleActive is false at the block; the owner could switch it on instead of the allowlist.
- Ruled out: the three latest transactions to this address (selectors 0xe9ae5c53, 0xa22cb465, 0x42842e0e) made no recovery here; the recorded recoveries, all of the owner's address, date from blocks 16,427,625 to 16,428,330.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
