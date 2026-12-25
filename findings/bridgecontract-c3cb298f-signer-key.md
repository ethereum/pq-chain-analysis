---
id: bridgecontract-c3cb298f-signer-key
format: 2
title: "NFT bridge pays out a wallet's tokens on one fixed forgeable key"
status: confirmed
severity: LOW
justification: "One forged key takes the NFTs once approved; the hot wallet decides on that by one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  name: "BridgeContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc3cb298f39765c7356a918eda1b20a5b1bd26616#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Don't approve this bridge; use one that checks a post-quantum signature."
evidence_level: source
checks:
- id: "hotwallet"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  line: 15
  has: "address constant hotwallet = address(0x1B933949Ff99A9ce9f0Fe43a3C5Bf6a56c9eA705);"
  says: "the signer is the constant hot-wallet address 0x1B933949...eA705 fixed at line 15"
  for: [evidence-1, what, justification, notes]
- id: "recover"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  line: 38
  has: "address signer = ecrecover(_hash, _v, _r, _s);"
  says: "each signature is recovered with the ecrecover precompile"
  for: [evidence-1, what, justification, action, notes]
- id: "compare"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  line: 40
  has: "require(hotwallet == signer, \"bad-signer\");"
  says: "the recovered address must equal the constant hot-wallet address or the call reverts"
  for: [evidence-1, what, justification, action, notes]
- id: "withdraw"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  lines: [94, 104]
  has: "function withdraw("
  says: "withdraw runs the isSigned check and transfers a token from the hot wallet to the caller"
  for: [what, notes]
- id: "withdraw-transfer"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  line: 102
  has: "IERC721(contr).transferFrom(hotwallet, msg.sender, tokenID);"
  says: "withdraw calls the NFT contract to transfer the hot wallet's token to the caller"
  for: [evidence-2, what, notes]
- id: "lazywithdraw"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  lines: [106, 116]
  has: "function lazyWithdraw("
  says: "lazyWithdraw runs the isSigned check and mints a token to the caller"
  for: [what, notes]
- id: "lazywithdraw-mint"
  source: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  file: "contracts/Bridge.sol"
  line: 114
  has: "uint256 tokenID = IERC721(contr).mint(msg.sender, tokenURI);"
  says: "lazyWithdraw calls the NFT contract to mint a token to the caller"
  for: [what, notes]
- id: "code-constant"
  bytecode: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  has: "731b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705"
  says: "the runtime code embeds the hot-wallet address 0x1B933949...eA705 as a constant"
  for: [evidence-1, what]
- id: "no-proxy"
  storage: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is zero, so the address is not a proxy"
  for: [what, admin]
- id: "no-owner"
  selector: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  fn: "owner()"
  absent: true
  says: "the runtime has no owner() function"
  for: [what, justification, admin]
- id: "no-setter"
  selector: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  fn: "setSigner(address)"
  absent: true
  says: "the runtime has no setSigner(address) function"
  for: [what, justification, admin, notes]
- id: "no-upgrade"
  selector: "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"
  fn: "upgradeTo(address)"
  absent: true
  says: "the runtime has no upgradeTo(address) function"
  for: [what, justification, admin]
- id: "not-approved-all"
  call: "0x69db89ceb4a4c3f4240349d5ce98c16debc047e8"
  fn: "isApprovedForAll(address,address)(bool)"
  args: ["0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705", "0xc3cb298f39765c7356a918eda1b20a5b1bd26616"]
  is: false
  says: "the hot wallet has not approved the bridge to move all its NFTs"
  for: [evidence-2, what, notes]
- id: "contr-transfer-source"
  source: "0x69db89ceb4a4c3f4240349d5ce98c16debc047e8"
  file: "contracts/token.sol"
  lines: [414, 416]
  has: "require(_isApprovedOrOwner(msg.sender, tokenId), \"ERC721: transfer caller is not owner nor approved\");"
  says: "the NFT contract's transferFrom moves a token only for its owner or an approved operator"
  for: [what]
- id: "open-mint"
  source: "0x69db89ceb4a4c3f4240349d5ce98c16debc047e8"
  file: "contracts/token.sol"
  lines: [504, 506]
  has: "function mint(address to, string calldata tokenURI) external returns(uint256) {"
  says: "the NFT contract's mint has no caller restriction, so lazyWithdraw gives nothing a direct call does not"
  for: [notes]
- id: "nft-bal"
  call: "0x69db89ceb4a4c3f4240349d5ce98c16debc047e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc3cb298f39765c7356a918eda1b20a5b1bd26616"]
  is: 0
  says: "the bridge holds no CHORD NFT"
  for: [evidence-2]
- id: "eth-bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc3cb298f39765c7356a918eda1b20a5b1bd26616"]
  is: 0
  says: "the bridge holds no ETH"
  for: [evidence-2]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSigned (29-42) needs the constant hot wallet's ecrecover; withdraw's transferFrom fails without its approval (not-approved-all); the NFT's mint is open, so lazyWithdraw adds nothing; no key setter"
  claims: "df1048637bcf32d75189d9fff3a7029c693fda6a358ab49adb5f20f1f5c8ae8b"
related:
- bridgecontract-c3cb298f-fixed-signer
---

## What happens

A caller who shows an ECDSA signature of one fixed hot wallet key receives a CHORD NFT the hot wallet holds. The hot wallet hasn't approved the bridge now, so it reverts; one call approves it. A quantum attacker who derives that key can then take all of them.

## Evidence

- [The verified source](https://etherscan.io/address/0xc3cb298f39765c7356a918eda1b20a5b1bd26616#code) recovers each signature with ecrecover and requires it to equal the constant hot-wallet address.
- [The bridge](https://etherscan.io/address/0xc3cb298f39765c7356a918eda1b20a5b1bd26616) holds no ETH or CHORD NFTs; the hot wallet has not approved it to move them, so withdraw reverts at the block.

## Reviewer notes

### Mechanism

withdraw (94-104) and lazyWithdraw (106-116) run isSigned (29-42): ecrecover over the caller, the request and the token must return the constant hotwallet. withdraw then calls the NFT contract's transferFrom(hotwallet, caller), which reverts without an approval; lazyWithdraw mints, which that contract lets anyone do. Nothing replaces the key. Rated LOW (exposure rubric): one known operator changes a setting, the approval.

### Checks

- eth_getCode at block 26,700,000: 6,995 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xc3cb298f39765c7356a918eda1b20a5b1bd26616: verified, name BridgeContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: taking an NFT today: the hot wallet hasn't approved the bridge.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the transfer path is shut until the hot wallet approves, and the mint path gives nothing a direct mint does not; LOW stands.
