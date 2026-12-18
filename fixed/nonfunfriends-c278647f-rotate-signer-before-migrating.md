---
id: nonfunfriends-c278647f-rotate-signer-before-migrating
format: 2
title: NFT mint voucher key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Voucher mints fail once the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  name: NONFUNFRIENDS
  code: verified
  code_url: https://etherscan.io/address/0xc278647ff7cdadda1d61ac03597eef5f2da6a70c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9dfc2ba3a5e0a3e448d2e68f7ffbfc56c514f02e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  file: NONFUNFRIENDS.sol
  line: 1656
  has: _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature)
  says: a voucher counts only if ECDSA recovers the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintfree
  source: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  file: NONFUNFRIENDS.sol
  line: 1603
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: the free mint requires a valid voucher
  for:
  - evidence-1
  - what
- id: mintallow
  source: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  file: NONFUNFRIENDS.sol
  line: 1625
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: the allowlist mint requires a valid voucher
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  file: NONFUNFRIENDS.sol
  lines:
  - 1659
  - 1661
  has: function setSigner(address _signer) external onlyOwner
  says: the owner can replace the signer
  for:
  - evidence-2
  - justification
- id: setflags
  source: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  file: NONFUNFRIENDS.sol
  lines:
  - 1668
  - 1679
  has: function setPublic(bool _status) external onlyOwner
  says: the owner switches the three sales on and off
  for:
  - what
- id: owner
  call: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  fn: owner()(address)
  is: '0x9dfC2BA3a5e0A3e448D2E68F7FfBFC56c514F02e'
  says: the owner is this address
  for:
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9dfc2ba3a5e0a3e448d2e68f7ffbfc56c514f02e'
  is: empty
  says: the owner has no code, so it can call
  for:
  - evidence-2
  - justification
- id: signerset
  storage: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  slot: '0xe'
  is: '0x00000000000000000074c16afc1153c577d2a3825daa8dee2e2ec61934000000'
  says: the stored signer is 0x74c1...1934, packed with the three sale flags, all zero
  for:
  - what
- id: signercode
  code: '0x74c16afc1153c577d2a3825daa8dee2e2ec61934'
  is: empty
  says: the signer is an account without code today
  for:
  - what
- id: free
  call: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  fn: isAllowlistFreeActive()(bool)
  is: 'false'
  says: the free sale is closed
  for:
  - what
- id: allow
  call: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  fn: isAllowlistActive()(bool)
  is: 'false'
  says: the allowlist sale is closed
  for:
  - what
- id: public
  call: '0xc278647ff7cdadda1d61ac03597eef5f2da6a70c'
  fn: isPublicActive()(bool)
  is: 'false'
  says: the public sale is closed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c278647f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the owner can call setSigner; the card should tell the team to rotate
    the voucher key with setSigner before its account takes real code'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT mint voucher key must be rotated before its account takes real code. Free and allowlist mints
    need a voucher signed by one stored key, checked with ECDSA. If that key''s account takes real code, vouchers
    stop working; an EIP-7702 delegation keeps working. All three sales are closed; the owner can reopen them. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a
    failing part: action: left empty although the owner can call setSigner; the card should tell the team to rotate
    the voucher key with setSigner before its account takes real code.'
related: []
---

## What happens

Free and allowlist mints need a voucher signed by one stored key, checked with ECDSA. If that key's account takes real code, vouchers stop working; an EIP-7702 delegation keeps working. All three sales are closed; the owner can reopen them.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xc278647ff7cdadda1d61ac03597eef5f2da6a70c#code) accepts a voucher only if ECDSA recovers the stored signer.
- [setSigner](https://etherscan.io/address/0xc278647ff7cdadda1d61ac03597eef5f2da6a70c#code) lets the owner, an account without real code, replace the key.

## Reviewer notes

### Mechanism

mintFree (line 1590) and mintAllowlist (line 1610) hash the caller's address and call _verifySignature(signer, hash, _voucher) (lines 1603, 1625). It returns true only if ECDSA.recover of the eth-signed hash equals the stored signer (line 1656). The signer is set to a constant at deployment (line 1539) and the owner replaces it with setSigner (line 1659). The recovered key holds no real code at the block. The stored key is the only one tried; there is no ERC-1271 branch. mintPublic needs no voucher but needs isPublicActive.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _verifySignature (lines 1655-1657) only compares the recovered address; no code-size branch exists.
- Ruled out: Path closed for good: the owner is an account without real code and setAllowlistFree, setAllowlist and setPublic (lines 1668-1679) reopen every sale.
- Ruled out: Direct path: mintPublic (line 1632) mints without a voucher but not the free or allowlist mints, and only while the public sale is open.
- Ruled out: Holdings: the contract holds no ETH at the block; the key holder is not named in the source, so the card names no action.
- Ruled out: The two calls in the last 90 days (setApprovalForAll, an aggregate call) are not mints and are not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
