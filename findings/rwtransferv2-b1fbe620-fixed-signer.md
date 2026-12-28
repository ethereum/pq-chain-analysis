---
id: rwtransferv2-b1fbe620-fixed-signer
format: 2
title: 'Remarkable Women sale: its fixed whitelist signer must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  name: RWtransferV2
  project: house-of-first
  code: verified
  code_url: https://etherscan.io/address/0xb1fbe62078f1824ece46637ce26b78075988008e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x623e8ee5ffe6debfa1be7c58210f00241a34290c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code, or deploy a new sale contract with a replaceable
  signer first.
evidence_level: source
checks:
- id: recover
  source: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  file: RWtransferV2.sol
  lines:
  - 126
  - 135
  has: return recoverSigner(ethSignedMessageHash, signature) == WHITELIST_SIGNER;
  says: isWhitelisted recovers the signature with ecrecover and compares it with WHITELIST_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  file: RWtransferV2.sol
  line: 134
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - what
- id: constant
  source: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  file: RWtransferV2.sol
  line: 22
  has: address public constant WHITELIST_SIGNER = 0x8430e0B7be3315735C303b82E4471D59AC152Aa5;
  says: the signer is a constant fixed in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  file: RWtransferV2.sol
  lines:
  - 146
  - 149
  has: require(isWhitelisted(msg.sender, signature), "Address not whitelisted");
  says: the paid purchase requires the whitelist signature
  for:
  - evidence-1
  - what
- id: toggle
  source: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  file: RWtransferV2.sol
  lines:
  - 53
  - 55
  has: function toggleSalePause(bool _salePaused) onlyOwner external {
  says: the owner can pause or reopen the sale
  for:
  - what
- id: team
  source: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  file: RWtransferV2.sol
  line: 3
  has: House Of First
  says: the verified source names House Of First
  for:
  - project
- id: no-1271
  bytecode: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: signer
  call: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  fn: WHITELIST_SIGNER()(address)
  is: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  says: the fixed signer at the block
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x8430e0b7be3315735c303b82e4471d59ac152aa5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  fn: salePaused()(bool)
  is: 'true'
  says: the sale is paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  fn: owner()(address)
  is: '0x623e8ee5ffe6debfa1be7c58210f00241a34290c'
  says: the owner at the block
  for:
  - what
- id: owner-code
  code: '0x623e8ee5ffe6debfa1be7c58210f00241a34290c'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x623e8ee5ffe6debfa1be7c58210f00241a34290c'
  min: 68
  says: the owner has sent transactions and is a live key
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1fbe62078f1824ece46637ce26b78075988008e'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: supply
  call: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  fn: supply()(uint256)
  is: '28'
  says: 28 NFTs were bought
  for:
  - evidence-3
- id: transferred
  call: '0xb1fbe62078f1824ece46637ce26b78075988008e'
  fn: nftsTransferred()(uint256)
  is: '28'
  says: 28 NFTs were handed over
  for:
  - evidence-3
- id: "who-sends"
  source: "0xb1fbe62078f1824ece46637ce26b78075988008e"
  file: "RWtransferV2.sol"
  line: 149
  has: "require(isWhitelisted(msg.sender, signature), \"Address not whitelisted\");"
  says: "whitelistMintNFT acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-b1fbe620, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RWtransferV2 (House Of First, Remarkable Women) sells vault NFTs only with a whitelist signature
    from the constant signer 0x8430..2aa5, also the signer of the Giraffles card; no setter or ERC-1271. PQ-17 notice,
    INFORMATIONAL from MEDIUM: breaks only if that key moves to real code; paused, but the live owner can reopen
    it; 28 outside buyers owed nothing. Team name from the verified source''s banner, with a source check for project.
    Refuter agrees. To be linked in related with giraffles-eab0992b-fixed-signer when filed.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist purchase requires constant 0x8430..2aa5; paused, owner live; line 3 names House Of First"
  claims: "86f8d5b8d6b9dd449ee10198b609729b23b03d2c312ea37d7399c1c8bf57be41"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist purchase needs a constant signer; sale paused, owner reopens; contract holds 0 ETH and all 28 sold NFTs were delivered; only a purchase is refused"
  claims: "12669d756c40ab80639301afeae1d766c47e929ef16988995130f947304ebd3a"
related: [giraffles-eab0992b-fixed-signer]
---

## What happens

This sale contract sells Remarkable Women NFTs only to buyers holding a whitelist signature from one signer fixed at deployment. If that signer's account takes real code, every whitelist signature is refused. Allowlisted buyers cannot make it vouch. The sale is paused; its owner can reopen it.

## Evidence

- [whitelistMintNFT](https://etherscan.io/address/0xb1fbe62078f1824ece46637ce26b78075988008e#code) requires isWhitelisted, which recovers the signature with ECDSA and compares it with a constant signer.
- The signer is a [constant](https://etherscan.io/address/0xb1fbe62078f1824ece46637ce26b78075988008e#code), 0x8430…2aa5, an account without code at the block.
- The sale is [paused](https://etherscan.io/address/0xb1fbe62078f1824ece46637ce26b78075988008e#readContract) at the block and holds no ETH; 28 NFTs were sold and all 28 handed over.

## Reviewer notes

### Mechanism

whitelistMintNFT (lines 146-158) is the only function that sells; it requires !salePaused, payment, and isWhitelisted(msg.sender, signature). isWhitelisted (lines 126-130) hashes the buyer's address, applies the eth_sign prefix, recovers with ecrecover (line 134) and compares with WHITELIST_SIGNER, a constant on line 22 (0x8430…2aa5, no code, nonce 1 at the block). No function writes it, and neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing if that account has real code, so every whitelist purchase reverts. The owner (an account without code, nonce 68) can toggleSalePause (line 53) and set price, supply caps and allowances, but no owner function sells or mints for a buyer: setWhitelistPurchases only writes the purchase counter, and transferOwedNfts only delivers NFTs already owed from a purchase. withdraw (lines 191-199) sends the balance to the owner with all gas, needing no signature, so nothing is locked. Amended text: allowlisted buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for buyers: no other payable or owner function records a purchase for a buyer (lines 57-68 only set counters; 160-171 only deliver owed NFTs).
- Ruled out: locked funds: the contract holds 0 ETH, supply equals nftsTransferred (28), and withdraw needs only the owner's call.
- Ruled out: a closed path: the sale is paused, but toggleSalePause is owner-only and the owner is an account without code with nonce 68, so it can reopen it.
- Ruled out: an ERC-1271 or code-size branch for the signer: neither isValidSignature selector is in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
