---
id: aggregatorv2-447c3ee8-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer sell validator NFTs here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a seller moves its own account to real code; the buyer sends the trade, so the seller
  cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x447c3ee829a3b506ad0a66ff1089f30181c42637'
  name: AggregatorV2
  code: verified
  code_url: https://etherscan.io/address/0x2dad78e21bb2315d77a4ca07cb000fd8e4523449#code
  proxy_of: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  copies: 1
  upgradeable: 'yes'
  admin: '0x01d0be6a499f91a4572f78f042d0f7a1fde1ebce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell sellers to sell before moving their account to real code; the seller's listings cannot be filled here
  afterwards.
evidence_level: source
checks:
- id: impl
  storage: '0x447c3ee829a3b506ad0a66ff1089f30181c42637'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002dad78e21bb2315d77a4ca07cb000fd8e4523449'
  says: the EIP-1967 implementation slot holds 0x2dad...3449, the verified AggregatorV2
  for:
  - evidence-3
- id: recover
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 59
  has: address signer = ecrecover(prefixedHash, v, r, s);
  says: signercheck recovers the signature with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 61
  has: require(signer == signer_, "Not authorized");
  says: the recovered address must equal the expected signer or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller-owner
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 88
  has: require(nftContract.ownerOf(tokenId) == signer, "Not owner");
  says: the seller encoded in the listing must own the token
  for:
  - evidence-2
  - what
- id: seller-sig
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 95
  has: signercheck(bytes32(data[320 + i * 224:352 + i * 224]), bytes32(data[288 + i * 224:320 + i * 224]), uint8(bytes1(data[372
    + i * 224])), hash, signer);
  says: each listing's signature is checked against the seller encoded in the data
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyer-sender
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 73
  has: require(address(bytes20(data[12:32])) == msg.sender, "Not allowed to make this trade");
  says: the buyer encoded in the data must be the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: authority-check
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 113
  has: signercheck(bytes32(data[64:96]), bytes32(data[32:64]), uint8(bytes1(data[1])), authHash, vault.authority());
  says: the trade also requires the vault authority's signature
  for:
  - evidence-2
  - what
- id: eth32-auth
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 140
  has: signercheck(bytes32(data[256:288]), bytes32(data[288:320]), uint8(bytes1(data[1])), hash, vault.authority());
  says: the 32 ETH deposit route also requires the vault authority's signature
  for:
  - notes
- id: prefix
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/Aggregator.sol
  line: 23
  has: bytes1 private constant NODE_TRADE_STRATEGY = 0x06;
  says: the trade strategy prefix is 0x06
  for:
  - what
- id: stake-route
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/Aggregator.sol
  lines:
  - 66
  - 67
  has: '} else if (prefix == NODE_TRADE_STRATEGY) { total_ether += super.tradeRoute(data[i]);'
  says: stake sends a 0x06 item to tradeRoute
  for:
  - evidence-2
  - what
- id: transfer-after
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 106
  has: nftContract.safeTransferFrom(signer, msg.sender, tokenId);
  says: the NFT moves from the seller to the caller after the signature check
  for:
  - what
- id: pay-after
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/routes/ValidatorNftRouter.sol
  line: 105
  has: payable(signer).transfer(userPrice);
  says: the seller is paid after the signature check
  for:
  - notes
- id: no-1271
  selector: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - evidence-3
- id: no-1271-magic
  bytecode: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the implementation's code
  for:
  - notes
- id: paused
  call: '0x447c3ee829a3b506ad0a66ff1089f30181c42637'
  fn: paused()(bool)
  is: false
  says: the aggregator is not paused at the block
  for:
  - evidence-3
- id: total-supply
  call: '0x40cd77d9aa9e0b2d485259415ea05486b201c514'
  fn: totalSupply()(uint256)
  is: 151
  says: 151 validator NFTs exist at the block
  for:
  - notes
- id: nonce0
  call: '0x447c3ee829a3b506ad0a66ff1089f30181c42637'
  fn: nonces(uint256)(uint64)
  args:
  - 0
  is: 0
  says: the listing nonce for token 0 is zero at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x447c3ee829a3b506ad0a66ff1089f30181c42637'
  is: 0
  says: the aggregator holds no ETH at the block
  for:
  - notes
- id: vault-authority
  call: '0xade4a1e54a0efa7c0557e8fdecc714f716ed0be6'
  fn: authority()(address)
  is: '0x2C21721627aad3F43606836FEC22142c5e1edEe2'
  says: the vault authority at the block is 0x2C21...eEe2
  for:
  - notes
- id: vault-owner
  call: '0xade4a1e54a0efa7c0557e8fdecc714f716ed0be6'
  fn: owner()(address)
  is: '0x01D0Be6a499F91a4572F78F042D0f7a1FdE1EbcE'
  says: the vault owner at the block is 0x01D0...EbcE
  for:
  - notes
- id: vault-set-authority
  source: '0x4d03b2a09f754ae64160874a2d69081313478ba6'
  file: contracts/NodeRewardVault.sol
  line: 279
  has: function setAuthority(address authority_) external onlyOwner {
  says: the vault owner can replace the authority with setAuthority
  for:
  - notes
- id: agg-owner
  call: '0x447c3ee829a3b506ad0a66ff1089f30181c42637'
  fn: owner()(address)
  is: '0x01D0Be6a499F91a4572F78F042D0f7a1FdE1EbcE'
  says: the aggregator owner at the block is 0x01D0...EbcE
  for:
  - notes
- id: timelock-delay
  call: '0x01d0be6a499f91a4572f78f042d0f7a1fde1ebce'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the owner timelock delays executions by 86,400 seconds
  for:
  - notes
- id: authority-code
  code: '0x2c21721627aad3f43606836fec22142c5e1edee2'
  is: empty
  says: the vault authority is an account with no code at the block
  for:
  - notes
- id: authority-nonce
  nonce: '0x2c21721627aad3f43606836fec22142c5e1edee2'
  is: 0
  says: the vault authority has sent no transaction by the block
  for:
  - notes
- id: upgrade-auth
  source: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  file: contracts/Aggregator.sol
  line: 49
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
  for:
  - notes
- id: upgrade-sel
  selector: '0x2dad78e21bb2315d77a4ca07cb000fd8e4523449'
  fn: upgradeTo(address)
  says: the implementation has an upgrade function
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-447c3ee8, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is marked Fixed by: vouch, and the card''s own sentences say the buyer sends the
    trade so the seller''s code cannot run first to vouch; the card must state unfixed: no-vouch and stay in findings/
    instead of reading as covered by the amended text; action: ''an account with real code cannot fill listings
    here'' is wrong as worded, since the buyer fills a listing and is not signature-checked; say the seller''s listings
    cannot be filled here (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NodeDAO AggregatorV2 proxy: _tradeRoute fills a validator NFT listing only when signercheck''s ecrecover
    returns the seller named in the data and the vault authority also signs; the buyer encoded in the data sends
    the trade (line 73), so a seller whose account takes real code cannot sell through it and cannot vouch first.
    PQ-21 INFORMATIONAL migration notice, unfixed: no-vouch under the lead''s ruling of 2026-12-21 (#4194); the
    seller can sell before migrating. The trade path is open (not paused, 151 NFTs, owner timelock 1-day delay)
    and the vault authority 0x2C21... (no code, nonce 0) is replaceable by the vault owner''s setAuthority (separate
    rotation issue). Corrected after the refuter: added unfixed: no-vouch and reworded the action to say the seller''s
    listings cannot be filled here.'
- who: "reader-182"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tradeRoute checks the buyer is msg.sender (line 73) and recovers the seller (59, 95); vault authority also signs; not paused, 151 NFTs, no ERC-1271; PQ-21 no-vouch."
  claims: "75e36615540abae37a7aab2aca7d4f01bdb3cc6413b2e28cfa7730e9edfdccb5"
related: []
---

## What happens

The aggregator fills an NFT listing only if ECDSA recovers the seller and the vault authority signs. The buyer sends the trade, so a seller whose account takes real code cannot sell through it and its code cannot run first to vouch; the NFT stays in its wallet. An EIP-7702 delegation works.

## Evidence

- [signercheck](https://etherscan.io/address/0x2dad78e21bb2315d77a4ca07cb000fd8e4523449#code) recovers each signature with the ECDSA precompile and requires it to equal the expected signer.
- [tradeRoute](https://etherscan.io/address/0x2dad78e21bb2315d77a4ca07cb000fd8e4523449#code) requires the listing signer to own the token, makes the buyer in the data the caller, and has the vault authority sign the trade.
- [The aggregator](https://etherscan.io/address/0x447c3ee829a3b506ad0a66ff1089f30181c42637#code) is not paused at the block, and its implementation has no ERC-1271 signature check.

## Reviewer notes

### Mechanism

ValidatorNftRouter.signercheck (lines 56-63) hashes the 32-byte digest under the Ethereum signed-message prefix (57-58), recovers with Solidity's ecrecover precompile (59) and requires the result to equal the expected signer (61). Aggregator.stake routes a NODE_TRADE_STRATEGY item (prefix 0x06, Aggregator.sol line 23) to tradeRoute (66-67), which enters _tradeRoute (ValidatorNftRouter.sol lines 72-116). The caller must equal the buyer encoded at data[12:32] (73). For each listing, the seller encoded at data[352:372] must own the token (88), the nonce must match and is incremented (89-91), and signercheck verifies the listing signature against that seller over keccak256(tokenId, rebate, expiredHeight, nonce) (94-95). After the loop the helper checks the vault authority's signature over the listings, expiry and caller (112-113). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so signer == signer_ fails and the call reverts 'Not authorized'; an EIP-7702 delegation still recovers. The address is an ERC-1967 proxy to AggregatorV2 0x2dad78e2..., owned by TimelockController 0x01D0Be6a... (1-day delay), not paused, 151 NFTs minted. The vault authority 0x2C217216... is a separate stored key in the vault 0xade4A1e5..., replaceable by the vault owner's setAuthority (NodeRewardVault.sol line 279).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature selector or 1626ba7e magic value; signercheck compares only the ecrecover result (lines 59-62).
- Ruled out: a direct call for the same sale: the trade branch _tradeRoute checks the seller's signature (line 95); the NFT contract's safeTransferFrom moves the token but pays nothing.
- Ruled out: a signature checked later after another party relied on it: the buyer submits the listing and the check runs in the same call (lines 73, 95).
- Ruled out: a fixed gas amount: signercheck calls Solidity's ecrecover builtin, which forwards all remaining gas (line 59); no replay is listed.
- Ruled out: the amended text covering it: the buyer sends the trade (line 73) and the contract does not call the seller's code before the check (lines 95, 105-106), so the seller cannot vouch (unfixed: no-vouch).
- Ruled out: the vault authority check: the trade and the 32 ETH deposit route also need vault.authority()'s signature (lines 113, 140); the vault owner (TimelockController 0x01D0..., 1-day delay) can replace it with setAuthority (NodeRewardVault.sol line 279), a separate rotation issue.
- Ruled out: a closed path: stake is not paused at the block and 151 validator NFTs exist (totalSupply 151); listing nonce 0 is zero.
- Ruled out: funds here: no ETH at the block (getEthBalance 0); the trade moves the seller's NFT to the buyer and pays the seller from the caller's msg.value.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
