---
id: swagsociety-718c8e8f-rotate-signer-before-migrating
format: 2
title: Swag Society's whitelist signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  name: SwagSociety
  code: verified
  code_url: https://etherscan.io/address/0xa82f9f87626f3feea7edc97f9102ad4d3cdada31#code
  proxy_of: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  copies: 3
  family: 228f400c377c991ea675ece956637431
  upgradeable: 'yes'
  admin: '0xfb20100ff37456f0c56f8f61cc2219d917148454'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Call setDesignatedSigner with a new key before the backend signer's account moves to real code.
evidence_level: source
checks:
- id: sigcheck
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  line: 90
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: a whitelist mint needs a signature whose recovered address equals the stored designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/utils/SwagSocietyWhitelist.sol
  lines:
  - 52
  - 55
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the signer is recovered with ECDSA only, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  lines:
  - 137
  - 140
  has: function setDesignatedSigner(address _signer) external onlyOwner { require(_signer != address(0), "Invalid
    Address Provided"); designatedSigner = _signer; }
  says: the owner replaces the designated signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  fn: owner()(address)
  is: '0x3F15790e997C71bf48ef40deff860aDD070351c4'
  says: the owner that can replace the signer and reopen the sale
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x3f15790e997c71bf48ef40deff860add070351c4'
  is: 27
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  fn: designatedSigner()(address)
  is: '0x2141fc90F4d8114e8778447d7c19b5992F6A0611'
  says: the stored signer key
  for:
  - action
  - justification
- id: signercode
  code: '0x2141fc90f4d8114e8778447d7c19b5992f6a0611'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
- id: backend
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  line: 81
  has: backend signature for verification
  says: the signature comes from the team's backend
  for:
  - action
- id: window
  call: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  fn: whiteListMint()(uint256,uint256,uint256,uint256)
  is:
  - 1661878800
  - 1670518800
  - 1
  - 0
  says: the whitelist sale ran from 2022-08-30 to 2022-12-08 and has 0 tokens left
  for:
  - evidence-2
  - what
- id: windowcheck
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  lines:
  - 93
  - 101
  has: block.timestamp > whiteListMint.startTime && block.timestamp <= whiteListMint.endTime
  says: a mint needs the time inside the window and tokens left
  for:
  - what
- id: supply
  call: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  fn: totalSupply()(uint256)
  is: 1111
  says: 1,111 tokens exist
  for:
  - evidence-2
  - what
- id: max
  call: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  fn: maxSupply()(uint256)
  is: 1111
  says: the supply cap is reached
  for:
  - evidence-2
  - what
- id: paused
  call: '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: reopen-end
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  lines:
  - 171
  - 189
  has: function setWhiteListSupplyCap(uint256 _cap) external onlyOwner {
  says: the owner sets the sale's end time and its remaining tokens
  for:
  - what
- id: reopen-max
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  lines:
  - 146
  - 149
  has: function setMaxSupply(uint256 _supply) external onlyOwner {
  says: the owner raises the supply cap
  for:
  - what
- id: proxyadmin
  call: '0xfb20100ff37456f0c56f8f61cc2219d917148454'
  fn: owner()(address)
  is: '0x3F15790e997C71bf48ef40deff860aDD070351c4'
  says: the same owner controls the ProxyAdmin that can upgrade the proxy
  for:
  - notes
- id: mintto
  source: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  file: contracts/SwagSocietyMint.sol
  line: 106
  has: _mint(_whitelist.userAddress, _amount);
  says: a whitelist mint goes to the buyer
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: nowithdraw
  selector: '0xa82f9f87626f3feea7edc97f9102ad4d3cdada31'
  fn: withdraw()
  absent: true
  says: the implementation has no withdraw function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-718c8e8f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: wording only: dropped ''at the block'' from What happens; no claim changed; the refuter''s last
    answer (agree) stands'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Swag Society's whitelist signer must rotate before taking real code: all 19 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers thi"
  claims: "f708213298514a1c0704b59d3408f91381374c616e87ca3d99c328c90bbb9934"
related: []
---

## What happens

Whitelisted buyers mint when a stored signer key signs their address with ECDSA; a signer whose account takes real code stops counting, and the owner can replace the key. The sale is shut: it ended in December 2022 and all 1,111 tokens exist, but the owner can reopen it.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xa82f9f87626f3feea7edc97f9102ad4d3cdada31#code) requires the ECDSA signer to equal designatedSigner; the owner replaces it with setDesignatedSigner.
- On [the proxy](https://etherscan.io/address/0x718c8e8f639f97d9a9bd62f4fb9d6339dfedd851#readProxyContract) the sale's end time is 1670518800 with 0 tokens left, and totalSupply equals maxSupply, 1,111.

## Reviewer notes

### Mechanism

whitelistMint (SwagSocietyMint.sol, lines 84-107) is whenNotPaused, nonReentrant and checkSupply; it requires getSigner(_whitelist) == designatedSigner (line 90), the caller to be the whitelisted address, listType 1, the time inside whiteListMint's window, the per-wallet cap and remainingTokens, then mints to the buyer (line 106). getSigner hashes the EIP-712 whitelist struct and calls ECDSAUpgradeable.recover (SwagSocietyWhitelist.sol, lines 52-55), which uses ecrecover (line 157) and reverts on a zero result. setDesignatedSigner (lines 137-140, onlyOwner) replaces the key. Guards at block 26,438,999: paused false; window 1661878800 to 1670518800 (ended 2022-12-08); remainingTokens 0; buyLimitPerWallet 1; totalSupply 1,111 = maxSupply, ownerRemainingCap 0, so checkSupply fails too. The owner can reopen with setWhiteListEndTime, setWhiteListSupplyCap and setMaxSupply (lines 146-189). The owner 0x3f15...51c4 is an account without code with nonce 27; it also owns the ProxyAdmin 0xfb20...8454 that can upgrade the proxy.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner only calls ECDSAUpgradeable.recover (SwagSocietyWhitelist.sol, lines 52-55).
- Ruled out: a direct path for buyers without a signature: none; ownerMint (line 71) is owner-only and mints to the owner.
- Ruled out: path closed for good: no; the window, the supply cap and maxSupply all have owner setters, and the owner is a live account (nonce 27).
- Ruled out: the key state: designatedSigner 0x2141...0611 is an account without code (nonce 9), so the key is set and has not moved to code.
- Ruled out: a break with nobody migrating: the recovery forwards all gas through Solidity's ecrecover and the dossier lists no replay; no gas row applies here.
- Ruled out: the 2 other addresses running this code are not part of this card; their state was not read.
- Ruled out: the contract holds no ETH and has no withdraw function (selector 0x3ccfd60b absent from the implementation); the mint is not payable and tokens go to the buyers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
