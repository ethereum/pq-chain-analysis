---
id: webaverseerc721proxy-40482118-signer-key
format: 2
title: "Webaverse gateway mints ASSET NFTs on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints ASSET NFTs and can name the next signer; no one else can change this contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x40482118ac550e7f7e6dbf5d75924d05a1f14c06"
  name: "WebaverseERC721Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x40482118ac550e7f7e6dbf5d75924d05a1f14c06#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw this contract's right to mint and move to one that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x40482118ac550e7f7e6dbf5d75924d05a1f14c06"
  file: "browser/WebaverseERC721Proxy.sol"
  line: 42
  has: "require(ecrecover(prefixedHash, v, r, s) == signer, \"invalid signature\");"
  says: "withdraw requires the ECDSA recovery to equal the stored signer"
  for:
  - evidence-1
  - what
- id: "setsigner"
  source: "0x40482118ac550e7f7e6dbf5d75924d05a1f14c06"
  file: "browser/WebaverseERC721Proxy.sol"
  lines: [29, 32]
  has: "require(msg.sender == signer, \"new signer can only be set by old signer\");"
  says: "the current signer replaces the signer by a direct call"
  for:
  - evidence-1
  - justification
  - action
- id: "minter"
  call: "0xd534fd04cabc22bbbee4f43897e274ba82241559"
  fn: "isAllowedMinter(address)(bool)"
  args: ["0x40482118ac550e7f7e6dbf5d75924d05a1f14c06"]
  is: "true"
  says: "this contract may mint ASSET"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "mint"
  source: "0x40482118ac550e7f7e6dbf5d75924d05a1f14c06"
  file: "browser/WebaverseERC721Proxy.sol"
  lines: [52, 56]
  has: "parent.mintTokenId(contractAddress, tokenId);"
  says: "withdraw mints a token id not deposited here through the NFT contract and transfers it to the recipient"
  for:
  - what
- id: "deployer-minter"
  call: "0xd534fd04cabc22bbbee4f43897e274ba82241559"
  fn: "isAllowedMinter(address)(bool)"
  args: ["0x08e242bb06d85073e69222af8273af419d19e4f6"]
  is: true
  says: "the token's deployer is also an allowed minter"
  for:
  - notes
  - action
- id: "remove-ok"
  call: "0xd534fd04cabc22bbbee4f43897e274ba82241559"
  data: "0xbad39b9600000000000000000000000040482118ac550e7f7e6dbf5d75924d05a1f14c06"
  from: "0x08e242bb06d85073e69222af8273af419d19e4f6"
  is: "0x"
  says: "the deployer can remove this contract's right to mint"
  for:
  - action
  - notes
- id: "remove-no"
  call: "0xd534fd04cabc22bbbee4f43897e274ba82241559"
  data: "0xbad39b9600000000000000000000000040482118ac550e7f7e6dbf5d75924d05a1f14c06"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "sender is not a minter"
  says: "an address that is not a minter cannot"
  for:
  - notes
- id: "deployer-live"
  nonce: "0x08e242bb06d85073e69222af8273af419d19e4f6"
  min: 307
  says: "the deployer key has sent 307 transactions"
  for:
  - notes
  - action
- id: "asset-supply"
  call: "0xd534fd04cabc22bbbee4f43897e274ba82241559"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "no ASSET token exists at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw mints ASSET on one stored ECDSA signer; a live minter of the token can remove this contract's right, so a post-quantum fix is a new gateway it adds: MEDIUM fits."
  claims: "0fc5603bbd663b1d72f0c49d2df45267c70a46880bb80fe2febd013be827098c"
related:
- webaverseerc721proxy-40482118-rotate-signer-before-migrating
---

## What happens

This Webaverse contract mints ASSET NFTs for a withdrawal from its other chain when one stored key has signed it with ECDSA. A quantum attacker who derives that key can mint ASSET NFTs with nothing given up, and make itself the signer for good.

## Evidence

- [withdraw](https://etherscan.io/address/0x40482118ac550e7f7e6dbf5d75924d05a1f14c06#code) requires ecrecover to return the stored signer; setSigner lets that signer name a new one.
- The token still [lets this contract mint](https://etherscan.io/address/0x40482118ac550e7f7e6dbf5d75924d05a1f14c06).

## Reviewer notes

### Mechanism

withdraw (lines 39-57) hashes to, tokenId, timestamp and chainId under the Ethereum signed-message prefix, requires ecrecover to equal the stored signer (slot 0, 0xd752...c656, an account without code that has sent no transaction), marks the hash used, mints the token id to itself through the ASSET ERC-721 (slot 2, 0xd534...1559) when it was not deposited, and transfers it to the recipient. setSigner (lines 29-32) and setERC721Parent check msg.sender == signer, so the signer rotates by a direct call from its own account. Any other allowed minter of ASSET can remove this contract's right to mint (removeAllowedMinter); its deployer 0x08e2...e4f6 is one, a key with 307 transactions. ASSET's supply is 0. Rated MEDIUM (exposure rubric, step 3): a new gateway that the token's minter adds.

### Checks

- eth_getCode at block 26,700,000: 2,555 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x40482118ac550e7f7e6dbf5d75924d05a1f14c06: verified, name WebaverseERC721Proxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: ASSET (0xd534...1559, verified on Sourcify) lets any allowed minter add or remove minters; its deployer is one and removeAllowedMinter from it succeeds, from another address reverts. ASSET's supply is 0 and the signer key has sent no transaction.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; named the minter that can withdraw this contract's right to mint.
