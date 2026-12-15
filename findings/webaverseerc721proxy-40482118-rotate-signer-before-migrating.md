---
id: webaverseerc721proxy-40482118-rotate-signer-before-migrating
format: 2
title: NFT withdrawals stop if this gateway's signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and it can name a new key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  name: WebaverseERC721Proxy
  code: verified
  code_url: https://etherscan.io/address/0x40482118ac550e7f7e6dbf5d75924d05a1f14c06#code
  copies: 3
  family: cd5de4aab99944d584c0400aee39f594
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  file: browser/WebaverseERC721Proxy.sol
  line: 42
  has: require(ecrecover(prefixedHash, v, r, s) == signer, "invalid signature");
  says: withdraw requires the ECDSA recovery to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  file: browser/WebaverseERC721Proxy.sol
  lines:
  - 52
  - 56
  has: parent.mintTokenId(contractAddress, tokenId);
  says: withdraw mints a token id not deposited here through the NFT contract and transfers it to the recipient
  for:
  - what
- id: setsigner
  source: '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  file: browser/WebaverseERC721Proxy.sol
  lines:
  - 29
  - 32
  has: require(msg.sender == signer, "new signer can only be set by old signer");
  says: the current signer replaces the signer by a direct call
  for:
  - action
  - evidence-1
  - justification
- id: signer-slot
  storage: '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  slot: '0x0'
  is: '0x000000000000000000000000d7523103ba15c1dfcf0f5ea1c553bc18179ac656'
  says: slot 0 holds the signer 0xd752...c656
  for:
  - action
  - justification
- id: signer-eoa
  code: '0xd7523103ba15c1dfcf0f5ea1c553bc18179ac656'
  is: empty
  says: the signer's account has no code
  for:
  - action
- id: parent-slot
  storage: '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  slot: '0x2'
  is: '0x000000000000000000000000d534fd04cabc22bbbee4f43897e274ba82241559'
  says: slot 2 holds the NFT contract this one manages, 0xd534...1559
  for:
  - what
- id: parent-symbol
  call: '0xd534fd04cabc22bbbee4f43897e274ba82241559'
  fn: symbol()(string)
  is: ASSET
  says: the managed NFT contract is ASSET
  for:
  - what
- id: minter
  call: '0xd534fd04cabc22bbbee4f43897e274ba82241559'
  fn: isAllowedMinter(address)(bool)
  args:
  - '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  is: 'true'
  says: this contract may mint ASSET
  for:
  - what
- id: supply
  call: '0xd534fd04cabc22bbbee4f43897e274ba82241559'
  fn: totalSupply()(uint256)
  is: '0'
  says: ASSET has no tokens
  for:
  - what
- id: nft-bal
  call: '0xd534fd04cabc22bbbee4f43897e274ba82241559'
  fn: balanceOf(address)(uint256)
  args:
  - '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  is: '0'
  says: the contract holds no ASSET
  for:
  - what
- id: eth-here
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x40482118ac550e7f7e6dbf5d75924d05a1f14c06'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-40482118, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WebaverseERC721Proxy: withdraw accepts only an ecrecover signature from the stored signer (line
    42), with no ERC-1271 path. The signer has no code and nonce 0 (presumed live) and can call setSigner itself.
    Holders of withdrawal signatures do not make it a rated PQ-15 finding, since the signer can already void them
    without migrating. A migration notice: LOW re-rated INFORMATIONAL. Two same-deployer copies are counted in runs.tsv,
    but no data file names them. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: withdraw (WebaverseERC721Proxy.sol:42) needs ecrecover == stored signer; setSigner (l.29-32) lets that signer rotate; signer has no code, nonce 0; contract is a live ASSET minter; no duplicate."
  claims: "0af006e9b956a468fcc34c958eabe4c870ac58f6528558519578950763c3b0eb"
related: []
---

## What happens

This contract mints or releases ASSET NFTs for withdrawals its stored signer signs with ECDSA. If the signer's account takes real code, withdrawals stop; an EIP-7702 delegation still works. ASSET has no tokens yet, and the contract holds no ETH and no ASSET.

## Evidence

- [withdraw](https://etherscan.io/address/0x40482118ac550e7f7e6dbf5d75924d05a1f14c06#code) requires ecrecover to return the stored signer; setSigner lets that signer name a new one.

## Reviewer notes

### Mechanism

withdraw (lines 39-57) hashes to, tokenId, timestamp and chainId under the Ethereum signed-message prefix, requires ecrecover to equal the stored signer (slot 0, 0xd752...c656, an account without code that has sent no transaction), marks the hash used, mints the token id to itself through the ASSET ERC-721 (slot 2, 0xd534...1559) when it was not deposited, and transfers it to the recipient. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; zero never equals the stored nonzero signer, so withdraw reverts with invalid signature. setSigner (lines 29-32) and setERC721Parent check msg.sender == signer, so the signer rotates by a direct call from its own account. At the block ASSET has a total supply of 0, this contract is an allowed minter, and it holds no ETH and no ASSET; the path is open to any withdrawal the signer signs.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: withdraw has none (lines 39-57).
- Ruled out: a rated issue: ecrecover is called with all gas, and nothing fails with nobody migrating.
- Ruled out: a closed path: the signer is an account without code and this contract is still an allowed ASSET minter, so a signed withdrawal can run.
- Ruled out: an unset key: slot 0 holds a nonzero signer.
- Ruled out: a proxy: the address runs its own code (no DELEGATECALL, no upgrade function).
- Ruled out: the two other addresses running this code: their addresses are not in the dossier, so they are not judged here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
