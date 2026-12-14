---
id: skellys-97019ce3-signed-shortcut-lost
format: 2
title: Skellys buyers whose accounts take real code lose the whitelist mint
status: confirmed
severity: INFORMATIONAL
justification: A buyer loses only the signed mint, and only by moving to real code; the public mint stays open at
  the same price.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  name: Skellys
  code: verified
  code_url: https://etherscan.io/address/0x97019ce30750e19486f52e4eadd9130b10d3a8a4#code
  copies: 2
  family: 5664d9706a1146d3ae3fb5aed01a7976
  upgradeable: 'no'
  admin: '0xbb49abd639313c48da4be4e37cb2b6b4879e2fd5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the public mint open with setP, or gift tokens to whitelisted buyers whose accounts move to real code.
evidence_level: source
checks:
- id: wl-recover
  source: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  file: Skellys.sol
  line: 52
  has: require(check(name, signature) == msg.sender, "Signature Invalid");
  says: the whitelist mint requires the recovered signer to be the caller
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  file: Skellys.sol
  line: 103
  has: return ECDSA.recover(digest, signature);
  says: check recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: public-fn
  source: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  file: Skellys.sol
  lines:
  - 66
  - 72
  has: function mintPublic(uint256 _tokenAmount) public payable {
  says: mintPublic takes no signature
  for:
  - evidence-2
  - justification
  - what
- id: price-same
  source: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  file: Skellys.sol
  line: 72
  has: require(msg.value >= price * _tokenAmount, "ETH input is wrong");
  says: the public mint charges the same price variable as the whitelist mint (line 57)
  for:
  - evidence-2
  - justification
- id: public-on
  call: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  fn: publicStatus()(bool)
  is: true
  says: the public sale is open at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-on
  call: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  fn: whitelistStatus()(bool)
  is: true
  says: the whitelist sale is open at the block
  for:
  - what
- id: setp
  source: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  file: Skellys.sol
  line: 157
  has: function setP(bool _pstatus) public onlyOwner {
  says: the owner can switch the public sale on or off
  for:
  - action
- id: owner
  call: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  fn: owner()(address)
  is: '0xbb49abd639313c48da4be4e37cb2b6b4879e2fd5'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0xbb49abd639313c48da4be4e37cb2b6b4879e2fd5'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: no-1271
  bytecode: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: gift
  source: '0x97019ce30750e19486f52e4eadd9130b10d3a8a4'
  file: Skellys.sol
  line: 80
  has: function gift(uint[] calldata gifts, address[] calldata recipient) external onlyOwner{
  says: the owner can mint tokens to chosen recipients without a signature
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97019ce3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the contract is immutable, so ''add a whitelist path without a signature'' needs a new
    deployment; the card should say: keep the public mint open (setP), or gift tokens to whitelisted buyers whose
    accounts have code. (the card was edited after this answer)'
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Skellys (verified) lets whitelisted buyers mint with a signature that must recover to the caller
    (line 52), beside mintPublic, which mints at the same price with no signature and is open at the block. The
    recovered address is the caller, not the account the code runs at, so this is a lost signed shortcut (PQ-19,
    signed-shortcut-lost), INFORMATIONAL, moved from 7702-own-key-only. The refuter agreed on the pattern and objected
    only to the action: Skellys cannot be upgraded, so it cannot add an unsigned whitelist path. I corrected the
    action to keep the public mint open with setP, or gift tokens to whitelisted buyers (backed by a source check
    of gift, line 80). The refuter''s ETH-balance read failed during a node outage; submit re-ran every check afterwards.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Skellys.sol:52 requires check() (ECDSA.recover, line 103) to equal msg.sender, no 1271 selector; mintPublic (66-77) mints at the same price with no signature and publicStatus is true"
  claims: "912e3041678074d7754a4914e062148e76c8c15dc7339de011032b5c46cf0dcf"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and chain reads settle it: the whitelist mint recovers to msg.sender with no ERC-1271 fallback, both sales are open, and the public mint takes no signature at the same price."
  claims: "912e3041678074d7754a4914e062148e76c8c15dc7339de011032b5c46cf0dcf"
related: []
---

## What happens

Skellys mints NFTs to buyers. Its whitelist mint requires a signature that recovers to the caller itself. A buyer whose account takes real code can no longer use it; an EIP-7702 delegation keeps working. Both sales are open, and the public mint needs no signature.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x97019ce30750e19486f52e4eadd9130b10d3a8a4#code) requires the recovered signer to be the caller.
- [mintPublic](https://etherscan.io/address/0x97019ce30750e19486f52e4eadd9130b10d3a8a4#code) mints at the same price with no signature, and the public sale is open.

## Reviewer notes

### Mechanism

mintWhitelist (Skellys.sol lines 50-64) calls check(name, signature), which hashes an EIP-712 Web3Struct(name) and returns ECDSA.recover of it (lines 97-104); line 52 requires the result to equal msg.sender. Under EIP-8151 the recovery returns nothing for a caller whose account has real code, so OpenZeppelin's recover reverts and the whitelist mint is refused. mintPublic (lines 66-77) mints the same token at the same price variable with no signature, gated only by publicStatus, which is true at the block, as is whitelistStatus; 71 of 2,500 are minted. The owner (an account with no code) can switch the public sale off with setP (lines 157-159), which would leave a migrated buyer only the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: account logic of the account itself (the old root issue): the recovered address is compared with msg.sender, not with the address the code runs at (line 52), so this is a buyer's signed path, not EIP-7702 delegate code.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector.
- Ruled out: a rated issue: no fixed gas amount is given to the recovery (OpenZeppelin's recover uses the ecrecover builtin), and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: funds at stake: the contract holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
