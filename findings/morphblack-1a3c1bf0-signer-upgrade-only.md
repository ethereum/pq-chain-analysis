---
id: morphblack-1a3c1bf0-signer-upgrade-only
format: 2
title: Morph Black mint refuses its signer once that key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  name: MorphBlack
  code: verified
  code_url: https://etherscan.io/address/0xbf019869e353ae768c81d1d76848d835dc8ba6f6#code
  proxy_of: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  copies: 2
  family: 34a8539d0fd142c1d414f2d17dc2e17a
  upgradeable: 'yes'
  admin: '0x12b822157236395e8cad525502a4f1843fd8b2a7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
unfixed: third-party
action: Upgrade the contract to a new signer key before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  file: contracts/MorphBlack.sol
  line: 194
  has: return ethSignedMessageHash.recover(signature) == signer;
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mintgate
  source: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  file: contracts/MorphBlack.sol
  line: 91
  has: require(_isValidSignature(msg.sender, nonce, signature), "Not whitelisted");
  says: mint requires a valid signature from the signer
  for:
  - evidence-1
  - what
- id: setonce
  source: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  file: contracts/MorphBlack.sol
  line: 67
  has: signer = _signer;
  says: the signer is written in initialize
  for:
  - action
  - evidence-1
  - what
- id: nosetter
  selector: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  fn: signer()(address)
  is: '0x7F656b0fA174537B441b1D18b07f85742EA9BAe8'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x7f656b0fa174537b441b1d18b07f85742ea9bae8'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: cap
  source: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  file: contracts/MorphBlack.sol
  line: 94
  has: require(nextTokenId <= maxSupply, "Max supply reached");
  says: mint stops once nextTokenId passes maxSupply
  for:
  - evidence-2
  - what
- id: next
  storage: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000bb9'
  says: nextTokenId is 3,001
  for:
  - evidence-2
  - what
- id: max
  call: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  fn: maxSupply()(uint256)
  is: '3000'
  says: the cap is 3,000
  for:
  - evidence-2
  - what
- id: config
  source: '0xbf019869e353ae768c81d1d76848d835dc8ba6f6'
  file: contracts/MorphBlack.sol
  lines:
  - 108
  - 114
  has: function setMintConfig(uint256 newPrice, uint256 newMaxSupply) external onlyOwner
  says: the owner can set a new price and a higher cap
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  fn: owner()(address)
  is: '0x31Cc3d3d1aaB68FF4F59B9fCf68b485dbF0E315A'
  says: the contract's owner
  for:
  - what
- id: ownerlive
  nonce: '0x31cc3d3d1aab68ff4f59b9fcf68b485dbf0e315a'
  is: 74
  says: the owner is an account that has sent 74 transactions
  for:
  - action
  - what
- id: padmin
  storage: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000012b822157236395e8cad525502a4f1843fd8b2a7'
  says: the proxy's admin is the ProxyAdmin at 0x12b8
  for:
  - action
  - justification
- id: padminowner
  call: '0x12b822157236395e8cad525502a4f1843fd8b2a7'
  fn: owner()(address)
  is: '0x31Cc3d3d1aaB68FF4F59B9fCf68b485dbF0E315A'
  says: the ProxyAdmin is owned by the contract's owner
  for:
  - action
  - justification
- id: upgrade
  source: '0x1a3c1bf0bd66eb15cd4a61b76a20fb68609f97ef'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 42
  has: function upgradeAndCall(
  says: the ProxyAdmin's owner can upgrade the proxy to new code
  for:
  - action
  - justification
- id: "who-sends"
  source: "0xbf019869e353ae768c81d1d76848d835dc8ba6f6"
  file: "contracts/MorphBlack.sol"
  line: 99
  has: "_safeMint(msg.sender, tokenId);"
  says: "mint acts for its sender: minters send it with the signature"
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
reviews:
- who: r-1a3c1bf0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Morph Black (upgradeable proxy): mint recovers an ECDSA signature and requires the signer stored
    by initialize; no setter replaces it (setMintConfig changes only price and cap), so only a proxy upgrade by
    the ProxyAdmin owner (an account without code, 74 transactions) can. Moved to signer-upgrade-only, PQ-17, INFORMATIONAL.
    Sold out at the block (3,000 of 3,000, minting on); the owner can raise the cap. Refuter agreed; no corrections
    by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MorphBlack.sol 191-195 compares the ECDSA-recovered address with signer, written only in initialize (line 67); nextTokenId 3,001 over maxSupply 3,000 states the sold-out mint"
  claims: "c8044107cd2d76397de634c298f3e43074222cbbaabca65ec4f46f8067d97d7a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only a reopened mint stops (3,000 of 3,000 minted); payments go straight to the receiver; signer set once, only an upgrade replaces it, so third-party."
  claims: "5ae77110f7b80f75f4fae26710a51e943a64c00df0248d877e06f08d78c5c4a5"
related: []
---

## What happens

Morph Black mints an NFT only with a signature from one stored signer key; only an upgrade can replace that key. All 3,000 tokens are minted; the owner can raise the cap and reopen the mint. If the signer's account takes real code, mints fail. Minters cannot make it vouch.

## Evidence

- [mint](https://etherscan.io/address/0xbf019869e353ae768c81d1d76848d835dc8ba6f6#code) requires that the signature recover to the stored signer, a key set only at initialization.
- [The code](https://etherscan.io/address/0xbf019869e353ae768c81d1d76848d835dc8ba6f6#code) caps mints at maxSupply, 3,000, all minted; the owner's setMintConfig can raise the cap.

## Reviewer notes

### Mechanism

mint (MorphBlack.sol lines 85-101) requires isMintingActive, then _isValidSignature (lines 191-195): it hashes the caller, this address, the chain id and a nonce, recovers the signer with ECDSA and compares it with the stored signer. signer is written only in initialize (line 67); the implementation has no setter, so only an upgrade of the proxy (its ProxyAdmin, owned by the same EOA as the contract) can change it. The mint is sold out: nextTokenId is 3,001 and maxSupply 3,000 (line 94), while minting stays active; the owner can raise maxSupply with setMintConfig (lines 108-114) and reopen it. Payment goes straight to paymentReceiver (line 95). Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old placement named setMintConfig as the signer's setter: it only sets the price and the cap (lines 108-114); no setSigner selector is in the implementation, so the root issue is an upgrade-only signer, not a rotation.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature uses ECDSA recover only (line 194).
- Ruled out: a closed path: the cap is reached, but the owner EOA (74 transactions) can raise it with setMintConfig, and minting is active.
- Ruled out: a direct mint without a signature: mint is the only minting function, and the owner has none.
- Ruled out: the signer key is set and is an EOA without code at the block; it recovered 3,022 times in the dossier's public table.
- Ruled out: the ETH balance is zero; token balances were not read, so the card says nothing of holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
