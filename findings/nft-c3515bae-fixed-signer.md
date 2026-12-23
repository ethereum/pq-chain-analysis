---
id: nft-c3515bae-fixed-signer
format: 2
title: World of Cats mints with a minter voucher fail if that minter takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a minter account moves to real code; buyers who submit its vouchers cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe6669056cc761d36b29e5a78cd0a8c3e7ffe06dd'
value:
  usd: 18
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeploy the contract with new minter addresses before a minter account takes real code; no function replaces
  the keys.
evidence_level: source
checks:
- id: code-self
  code: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  is: contract
  bytes: 8888
  says: the address holds its own 8,888-byte runtime code
  for:
  - notes
- id: wl-key
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1158
  has: address public wlMinter=0x7B7070B43B46E949d2A56D9905845AC2374718bD;
  says: wlMinter is declared and set to 0x7b7070b43b46e949d2a56d9905845ac2374718bd
  for:
  - action
  - evidence-1
  - what
- id: pb-key
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1159
  has: address public pbMinter=0xb3B9179dfb5C4A9285783Fc7E3ce48b2eC381ba7;
  says: pbMinter is declared and set to 0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7
  for:
  - action
  - evidence-1
  - what
- id: wl-check
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1195
  has: require(recoverSigner(message,sig)==wlMinter);
  says: awardItemWL requires the recovered signer to equal wlMinter
  for:
  - evidence-1
  - justification
  - what
- id: pb-check
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1213
  has: require(recoverSigner(message,sig)==pbMinter);
  says: awardItemPB requires the recovered signer to equal pbMinter
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1257
  has: return ecrecover(message, v, r, s);
  says: the contract recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: recover-pure
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  lines:
  - 1247
  - 1258
  has: function recoverSigner(bytes32 message, bytes memory sig) public pure returns (address) { uint8 v; bytes32
    r; bytes32 s; (v, r, s) = splitSignature(sig); return ecrecover(message, v, r, s); }
  says: recoverSigner is pure and only splits the signature and calls ecrecover
  for:
  - justification
  - what
- id: pay
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1194
  has: require(msg.value>=tokenCount*normalPrice);
  says: the caller pays the mint price in ETH with msg.value
  for:
  - justification
  - what
- id: pay-pb
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  line: 1212
  has: require(msg.value>=tokenCount*normalPrice);
  says: awardItemPB also requires the caller to pay the mint price in ETH
  for:
  - what
- id: claim
  source: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  file: NFT.sol
  lines:
  - 1229
  - 1231
  has: function claimBalance(uint128 withdrawAmount) external onlyOwner { payable(msg.sender).transfer(withdrawAmount);
    }
  says: only the owner can withdraw the contract's ETH, to itself
  for:
  - evidence-3
  - whose
- id: wl-get
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: wlMinter()(address)
  is: '0x7b7070b43b46e949d2a56d9905845ac2374718bd'
  says: wlMinter reads 0x7b7070b43b46e949d2a56d9905845ac2374718bd
  for:
  - evidence-2
  - what
- id: pb-get
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: pbMinter()(address)
  is: '0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7'
  says: pbMinter reads 0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7
  for:
  - evidence-2
  - what
- id: owner-get
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: owner()(address)
  is: '0xe6669056cc761d36b29e5a78cd0a8c3e7ffe06dd'
  says: the owner reads 0xe6669056cc761d36b29e5a78cd0a8c3e7ffe06dd
  for:
  - evidence-3
  - whose
- id: total
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: totalMint()(uint128)
  is: 1
  says: totalMint reads 1
  for:
  - evidence-2
  - justification
  - what
- id: max
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: maxMint()(uint128)
  is: 2500
  says: maxMint reads 2,500
  for:
  - evidence-2
  - justification
  - what
- id: open
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: publicMintOpen()(bool)
  is: true
  says: publicMintOpen reads true
  for:
  - evidence-2
  - justification
  - what
- id: price
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: normalPrice()(uint128)
  is: 10000000000000000
  says: normalPrice reads 0.01 ETH
  for:
  - what
- id: wl-code
  code: '0x7b7070b43b46e949d2a56d9905845ac2374718bd'
  is: empty
  says: wlMinter has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pb-code
  code: '0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7'
  is: empty
  says: pbMinter has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-nonce
  nonce: '0x7b7070b43b46e949d2a56d9905845ac2374718bd'
  is: 0
  says: wlMinter has sent no transaction; it signs off chain
  for:
  - notes
- id: pb-nonce
  nonce: '0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7'
  is: 0
  says: pbMinter has sent no transaction; it signs off chain
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH at the block
  for:
  - evidence-3
  - whose
- id: token0
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xe6669056cc761d36b29e5a78cd0a8c3e7ffe06dd'
  says: token 0 exists and is owned by the contract's owner
  for:
  - evidence-3
- id: no-set-wl
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: setWlMinter(address)
  absent: true
  says: the runtime has no setWlMinter(address) selector
  for:
  - action
  - what
- id: no-set-pb
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: setPbMinter(address)
  absent: true
  says: the runtime has no setPbMinter(address) selector
  for:
  - action
  - what
- id: no-set-minters
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: setMinters(address,address)
  absent: true
  says: the runtime has no setMinters(address,address) selector
  for:
  - action
  - what
- id: no-set-signer
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) selector
  for:
  - action
  - what
- id: no-upgrade
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - what
- id: eip1967-impl
  storage: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - action
- id: eip1967-admin
  storage: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero at the block
  for:
  - action
- id: eip1967-beacon
  storage: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is zero at the block
  for:
  - action
- id: no-1271
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: wrong-sig
  call: '0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853'
  data: '0xd21a840900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a mint call with a zero signature reverts
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3515bae, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: World of Cats NFT 0xc3515bae: awardItemWL and awardItemPB mint only when ecrecover recovers one of
    two fixed minter keys (wlMinter, pbMinter), set at declaration with no setter, owner write or upgrade path;
    both mint paths are live at the block (totalMint 1 of 2,500, publicMintOpen true, price 0.01 ETH) and both minter
    accounts have no code. Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): if a minter''s
    account takes real code its mint vouchers stop, and buyers who submit them lose while the minter does not. The
    held 0.01 ETH is the owner''s, withdrawn by claimBalance. Fix: keep the minter accounts EOAs or EIP-7702 delegations,
    or deploy a new NFT with new minters before they take real code. Author and refuter agree; no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: awardItemWL/PB recover ecrecover to the fixed wlMinter or pbMinter, no setter or upgrade, both paths live and minters code-free; third-party loss is shown"
  claims: "6388b26f1c7c048cc58f8a9c83f10a8b1164b62e28ba083852775240c0e41ea9"
related: []
---

## What happens

Mints need ecrecover to recover wlMinter or pbMinter, two keys fixed at declaration with no setter. Both paths are live and both minters have no code. Under EIP-8151, real code at a minter makes recovery return nothing, so mints revert; buyers submit the vouchers and cannot make the minter vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853#code) recovers the signer with ecrecover and requires wlMinter or pbMinter, both set at declaration.
- [wlMinter](https://etherscan.io/address/0x7b7070b43b46e949d2a56d9905845ac2374718bd) and [pbMinter](https://etherscan.io/address/0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7) have no code; totalMint is 1 of maxMint 2,500 and publicMintOpen is true, so both paths are live.
- The [contract](https://etherscan.io/address/0xc3515bae9e6e2e07715898e3e8e27d2ae2c1b853) holds 0.01 ETH, withdrawable only by its owner, and one token exists (ownerOf 0 is the owner).

## Reviewer notes

### Mechanism

Verified NFT.sol (8,888 bytes, no proxy) is an ERC-721 token. awardItemWL (lines 1193-1209) and awardItemPB (lines 1211-1227) are public payable: each requires msg.value >= tokenCount * normalPrice, recovers the signer from (message, sig) with ecrecover (recoverSigner, lines 1247-1258) and requires it to equal wlMinter (line 1195) or pbMinter (line 1213). They mint tokenCount tokens to player and increment totalMint; awardItemPB also requires publicMintOpen (line 1215). wlMinter and pbMinter are state variables set at declaration (lines 1158-1159); no function assigns them, and the owner functions (changePrice, changeBaseURI, claimBalance, adminMint, safeMint) do not write them. At the block wlMinter is 0x7b7070b43b46e949d2a56d9905845ac2374718bd and pbMinter is 0xb3b9179dfb5c4a9285783fc7e3ce48b2ec381ba7, both with no code and nonce 0; totalMint is 1, maxMint 2,500, publicMintOpen true, normalPrice 0.01 ETH. Under EIP-8151 real code at a minter recovers nothing, so the comparison fails and the mint reverts. The buyer sends the voucher and pays; the contract only compares the recovered address and never calls the minter, so its code cannot vouch. No function replaces the keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime; the recovered address is compared directly with the key (wl-check, pb-check, no-1271, no-1271-legacy).
- Ruled out: replacing the keys: no setWlMinter, setPbMinter, setMinters, setSigner or upgradeTo selector; EIP-1967 slots zero; keys set only at declaration (wl-key, pb-key, no-set-wl, no-set-pb, no-set-minters, no-set-signer, no-upgrade, eip1967-impl, eip1967-admin, eip1967-beacon).
- Ruled out: a fixed gas amount: ecrecover forwards all remaining gas (ecrecover).
- Ruled out: a closed path: totalMint 1 of maxMint 2,500, publicMintOpen true, both minters have no code and nonce 0, token 0 exists (total, max, open, wl-code, pb-code, wl-nonce, pb-nonce, token0).
- Ruled out: a direct mint without a signature: both mint functions require a minter signature; adminMint and safeMint are onlyOwner (wl-check, pb-check).
- Ruled out: a later re-check: the signature is checked in the same call that mints (wl-check, pb-check).
- Ruled out: EIP-7702: a delegation at a minter still recovers; only real code stops the mint.
- Ruled out: the amended vouch: the buyer sends the voucher and pays, and the contract never calls the minter, so its account does not run and cannot vouch; the buyer loses the mint, the minter loses nothing (unfixed third-party).
- Ruled out: other copies: none; this address alone (copies 1).
- Ruled out: another root issue: gas is forwarded, the signature is used in the same call, and the recovered address is compared with fixed keys (PQ-17).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
