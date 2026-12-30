---
id: dutchauction-1bc736a2-rotate-signer-before-migrating
format: 2
title: Dutch auction mint passes fail if a signer a token sets moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code without ERC-1271; the token can set a new reserve with
  another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  name: DutchAuction
  project: fxhash
  code: verified
  code_url: https://etherscan.io/address/0x1bc736a2b144096a4752534c557d7e6c311ccaf1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 11
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a mint-pass signer moves to real code, give that code an ERC-1271 answer or set a new reserve with
  another signer.
evidence_level: source
checks:
- id: author
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/DutchAuction.sol
  line: 19
  has: '@author fx(hash)'
  says: the verified source names fx(hash) as its author
  for:
  - project
  - what
- id: mintpass
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/extensions/MintPass.sol
  lines:
  - 115
  - 116
  has: if (!signer.isValidSignatureNow(hash, _signature)) revert InvalidSignature();
  says: the mint pass is checked against the stored signing authority of the reserve
  for:
  - evidence-1
  - what
- id: oz-version
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 2
  has: last updated v4.9.0
  says: the checker is OpenZeppelin v4.9.0
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 25
  - 28
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: ECDSA recovery is tried first; ERC-1271 is asked only when it does not match
  for:
  - action
  - evidence-2
  - justification
  - what
- id: storedsigner
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/DutchAuction.sol
  line: 187
  has: signingAuthorities[msg.sender][nextReserve] = signer;
  says: the calling token stores a signer for each new reserve it adds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-owner
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/DutchAuction.sol
  line: 253
  has: function pause() external onlyOwner {
  says: only the owner can pause
  for:
  - notes
- id: not-paused
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: owner-zero
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is zero, so nobody can pause it
  for:
  - what
- id: sel-buymintpass
  selector: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: buyMintPass(address,uint256,uint256,address,uint256,bytes)
  says: the signed path is in the deployed code
  for:
  - notes
- id: refund-line
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/DutchAuction.sol
  line: 162
  has: SafeTransferLib.safeTransferETH(_buyer, refundAmount);
  says: held ETH is refunded to buyers
  for:
  - whose
- id: withdraw-line
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/DutchAuction.sol
  line: 243
  has: SafeTransferLib.safeTransferETH(saleReceiver, proceeds);
  says: sale proceeds go to each token's primary receiver
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  is: 6100000000000000
  says: the contract holds 0.0061 ETH of sale proceeds and refunds
  for:
  - whose
- id: sig-ae4b-1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: the most recent token's valid reserve has no mint-pass signer
  for:
  - what
- id: first-ae4b
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: getFirstValidReserve(address)(uint256)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  is: 1
  says: reserve 1 is that token's first valid reserve
  for:
  - notes
- id: len-ae4b
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  - 2
  reverts: true
  says: that token has only reserves 0 and 1
  for:
  - notes
- id: sig-3c7e-0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x3c7e8b3b9a6874c323aa52cb5fff7736ea78ef9e'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: another recent token's only reserve has no signer
  for:
  - notes
- id: sig-347e-7
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: the valid reserve of the token with the most reserves has no signer
  for:
  - notes
- id: sig-34d8-6
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: the busiest token's valid reserve 6 has no signer
  for:
  - notes
- id: sig-34d8-7
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: the busiest token's valid reserve 7 has no signer
  for:
  - what
- id: reserves-all
  logs: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  topic: '0x016db178e090c3baca39d4bb6f5d001f2df1d151c52bf0b9e4dc3e7646ead983'
  from: 18763356
  count: 77
  says: 'every reserve set up here, from deployment to the block: 77 MintDetailsSet logs, each naming its mint-pass
    signer'
  for:
  - what
- id: emit-signer
  source: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  file: src/minters/DutchAuction.sol
  line: 202
  has: emit MintDetailsSet(msg.sender, nextReserve, _reserve, merkleRoot, signer, daInfo);
  says: each new reserve logs the signer it stores
  for:
  - what
- id: len1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xe4e52d3841c9556f6c7ce38ebd712a90fa3e4634'
  - 1
  reverts: true
  says: token 0xe4e52d38 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s1x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xe4e52d3841c9556f6c7ce38ebd712a90fa3e4634'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xe4e52d38 has no mint-pass signer
  for:
  - what
- id: len2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x0bb104c8a3ba07d1b9dae6c2eaced7f279314b9e'
  - 4
  reverts: true
  says: token 0x0bb104c8 has no reserve 4, so it has 4 reserves
  for:
  - what
- id: s2x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x0bb104c8a3ba07d1b9dae6c2eaced7f279314b9e'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x0bb104c8 has no mint-pass signer
  for:
  - what
- id: s2x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x0bb104c8a3ba07d1b9dae6c2eaced7f279314b9e'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x0bb104c8 has no mint-pass signer
  for:
  - what
- id: s2x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x0bb104c8a3ba07d1b9dae6c2eaced7f279314b9e'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0x0bb104c8 has no mint-pass signer
  for:
  - what
- id: s2x3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x0bb104c8a3ba07d1b9dae6c2eaced7f279314b9e'
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 3 of token 0x0bb104c8 has no mint-pass signer
  for:
  - what
- id: len3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x85ebaac23245f20d3bfb5980f093ebaf3eda1b99'
  - 2
  reverts: true
  says: token 0x85ebaac2 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s3x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x85ebaac23245f20d3bfb5980f093ebaf3eda1b99'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x85ebaac2 has no mint-pass signer
  for:
  - what
- id: s3x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x85ebaac23245f20d3bfb5980f093ebaf3eda1b99'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x85ebaac2 has no mint-pass signer
  for:
  - what
- id: len4
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x70137e2b5dbd67bd884a4577529b2329cd3f9417'
  - 2
  reverts: true
  says: token 0x70137e2b has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s4x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x70137e2b5dbd67bd884a4577529b2329cd3f9417'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x70137e2b has no mint-pass signer
  for:
  - what
- id: s4x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x70137e2b5dbd67bd884a4577529b2329cd3f9417'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x70137e2b has no mint-pass signer
  for:
  - what
- id: len5
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x1d4a0af64b17029b0a3742fe9b3349dd34d4c113'
  - 1
  reverts: true
  says: token 0x1d4a0af6 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s5x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x1d4a0af64b17029b0a3742fe9b3349dd34d4c113'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x1d4a0af6 has no mint-pass signer
  for:
  - what
- id: len6
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x97514cb55ed75e8bcfae82f6cfa3624ed39f73bf'
  - 3
  reverts: true
  says: token 0x97514cb5 has no reserve 3, so it has 3 reserves
  for:
  - what
- id: s6x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x97514cb55ed75e8bcfae82f6cfa3624ed39f73bf'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x97514cb5 has no mint-pass signer
  for:
  - what
- id: s6x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x97514cb55ed75e8bcfae82f6cfa3624ed39f73bf'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x97514cb5 has no mint-pass signer
  for:
  - what
- id: s6x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x97514cb55ed75e8bcfae82f6cfa3624ed39f73bf'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0x97514cb5 has no mint-pass signer
  for:
  - what
- id: len7
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x447dc7a76e597d02a5046b02b01fba4bf6baa305'
  - 1
  reverts: true
  says: token 0x447dc7a7 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s7x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x447dc7a76e597d02a5046b02b01fba4bf6baa305'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x447dc7a7 has no mint-pass signer
  for:
  - what
- id: len8
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xf4d3dd492bc90e515ebea96b660c97c499704bb7'
  - 1
  reverts: true
  says: token 0xf4d3dd49 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s8x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xf4d3dd492bc90e515ebea96b660c97c499704bb7'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xf4d3dd49 has no mint-pass signer
  for:
  - what
- id: len9
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xf7aba9496ab0d6b030a1e5a9bd4e379dcbb64064'
  - 2
  reverts: true
  says: token 0xf7aba949 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s9x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xf7aba9496ab0d6b030a1e5a9bd4e379dcbb64064'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xf7aba949 has no mint-pass signer
  for:
  - what
- id: s9x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xf7aba9496ab0d6b030a1e5a9bd4e379dcbb64064'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xf7aba949 has no mint-pass signer
  for:
  - what
- id: len10
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xc5e230c7d9f6a7f82bb393141aaf78ef6f163bb9'
  - 1
  reverts: true
  says: token 0xc5e230c7 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s10x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xc5e230c7d9f6a7f82bb393141aaf78ef6f163bb9'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xc5e230c7 has no mint-pass signer
  for:
  - what
- id: len11
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xd26de180c4c694d1290a0616385efbca3e14ab6d'
  - 2
  reverts: true
  says: token 0xd26de180 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s11x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xd26de180c4c694d1290a0616385efbca3e14ab6d'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xd26de180 has no mint-pass signer
  for:
  - what
- id: s11x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xd26de180c4c694d1290a0616385efbca3e14ab6d'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xd26de180 has no mint-pass signer
  for:
  - what
- id: len12
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 8
  reverts: true
  says: token 0x347ee363 has no reserve 8, so it has 8 reserves
  for:
  - what
- id: s12x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 3 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x4
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 4 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x5
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 5
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 5 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x6
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 6 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: s12x7
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 7 of token 0x347ee363 has no mint-pass signer
  for:
  - what
- id: len13
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 7
  reverts: true
  says: token 0x323a486b has no reserve 7, so it has 7 reserves
  for:
  - what
- id: s13x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: s13x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: s13x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: s13x3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 3 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: s13x4
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 4 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: s13x5
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 5
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 5 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: s13x6
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 6 of token 0x323a486b has no mint-pass signer
  for:
  - what
- id: len14
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x76e27d6c7b8324fd42fe21d63da5195551dc1cc4'
  - 1
  reverts: true
  says: token 0x76e27d6c has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s14x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x76e27d6c7b8324fd42fe21d63da5195551dc1cc4'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x76e27d6c has no mint-pass signer
  for:
  - what
- id: len15
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xdc7514c657ff7b6bd86e88068c80393d475fea89'
  - 1
  reverts: true
  says: token 0xdc7514c6 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s15x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xdc7514c657ff7b6bd86e88068c80393d475fea89'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xdc7514c6 has no mint-pass signer
  for:
  - what
- id: len16
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x390ca27c6617dd942dced8a981dd8b85db51b688'
  - 2
  reverts: true
  says: token 0x390ca27c has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s16x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x390ca27c6617dd942dced8a981dd8b85db51b688'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x390ca27c has no mint-pass signer
  for:
  - what
- id: s16x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x390ca27c6617dd942dced8a981dd8b85db51b688'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x390ca27c has no mint-pass signer
  for:
  - what
- id: len17
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 5
  reverts: true
  says: token 0xc6642e43 has no reserve 5, so it has 5 reserves
  for:
  - what
- id: s17x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xc6642e43 has no mint-pass signer
  for:
  - what
- id: s17x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xc6642e43 has no mint-pass signer
  for:
  - what
- id: s17x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0xc6642e43 has no mint-pass signer
  for:
  - what
- id: s17x3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 3 of token 0xc6642e43 has no mint-pass signer
  for:
  - what
- id: s17x4
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 4 of token 0xc6642e43 has no mint-pass signer
  for:
  - what
- id: len18
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x20445ac0f3bfeea0ba775dcc847d5b8b93d96cf0'
  - 2
  reverts: true
  says: token 0x20445ac0 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s18x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x20445ac0f3bfeea0ba775dcc847d5b8b93d96cf0'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x20445ac0 has no mint-pass signer
  for:
  - what
- id: s18x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x20445ac0f3bfeea0ba775dcc847d5b8b93d96cf0'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x20445ac0 has no mint-pass signer
  for:
  - what
- id: len19
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xad2db241a3e447a57a55e8a11bcfe00a3c36e369'
  - 2
  reverts: true
  says: token 0xad2db241 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s19x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xad2db241a3e447a57a55e8a11bcfe00a3c36e369'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xad2db241 has no mint-pass signer
  for:
  - what
- id: s19x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xad2db241a3e447a57a55e8a11bcfe00a3c36e369'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xad2db241 has no mint-pass signer
  for:
  - what
- id: len20
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xf15ac23ec0b96383c766bf4d0da3e3579b7e1204'
  - 2
  reverts: true
  says: token 0xf15ac23e has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s20x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xf15ac23ec0b96383c766bf4d0da3e3579b7e1204'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xf15ac23e has no mint-pass signer
  for:
  - what
- id: s20x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xf15ac23ec0b96383c766bf4d0da3e3579b7e1204'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xf15ac23e has no mint-pass signer
  for:
  - what
- id: len21
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xe24a22ef988b78085010f6f8498da9ca3b2b2ed2'
  - 1
  reverts: true
  says: token 0xe24a22ef has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s21x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xe24a22ef988b78085010f6f8498da9ca3b2b2ed2'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xe24a22ef has no mint-pass signer
  for:
  - what
- id: len22
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x7f4c7594f95badfb82a99257cd03f5c7b7fe5ab1'
  - 1
  reverts: true
  says: token 0x7f4c7594 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s22x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x7f4c7594f95badfb82a99257cd03f5c7b7fe5ab1'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x7f4c7594 has no mint-pass signer
  for:
  - what
- id: len23
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x1b80898bad0f98acf278e5f6db7bb98c0977444f'
  - 1
  reverts: true
  says: token 0x1b80898b has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s23x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x1b80898bad0f98acf278e5f6db7bb98c0977444f'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x1b80898b has no mint-pass signer
  for:
  - what
- id: len24
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xb7d3c649e701771a40430b0e6685aa759b3278c4'
  - 1
  reverts: true
  says: token 0xb7d3c649 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s24x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xb7d3c649e701771a40430b0e6685aa759b3278c4'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xb7d3c649 has no mint-pass signer
  for:
  - what
- id: len25
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xee57d04ed9c91418e984cfeafc5e888ad13fa0fa'
  - 2
  reverts: true
  says: token 0xee57d04e has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s25x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xee57d04ed9c91418e984cfeafc5e888ad13fa0fa'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xee57d04e has no mint-pass signer
  for:
  - what
- id: s25x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xee57d04ed9c91418e984cfeafc5e888ad13fa0fa'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xee57d04e has no mint-pass signer
  for:
  - what
- id: len26
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x87aace9cf995387e858b359c132c41e18fec81b1'
  - 3
  reverts: true
  says: token 0x87aace9c has no reserve 3, so it has 3 reserves
  for:
  - what
- id: s26x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x87aace9cf995387e858b359c132c41e18fec81b1'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x87aace9c has no mint-pass signer
  for:
  - what
- id: s26x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x87aace9cf995387e858b359c132c41e18fec81b1'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x87aace9c has no mint-pass signer
  for:
  - what
- id: s26x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x87aace9cf995387e858b359c132c41e18fec81b1'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0x87aace9c has no mint-pass signer
  for:
  - what
- id: len27
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x49c9ab7613b30ab4f20afef5d7b9c964a190b9c4'
  - 2
  reverts: true
  says: token 0x49c9ab76 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s27x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x49c9ab7613b30ab4f20afef5d7b9c964a190b9c4'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x49c9ab76 has no mint-pass signer
  for:
  - what
- id: s27x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x49c9ab7613b30ab4f20afef5d7b9c964a190b9c4'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x49c9ab76 has no mint-pass signer
  for:
  - what
- id: len28
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x19dbc1c820dd3f13260829a4e06dda6d9ef758db'
  - 1
  reverts: true
  says: token 0x19dbc1c8 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s28x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x19dbc1c820dd3f13260829a4e06dda6d9ef758db'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x19dbc1c8 has no mint-pass signer
  for:
  - what
- id: len29
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x8b5c1ed5e65fcd7d83a8d02a5738b5c2f7a53193'
  - 1
  reverts: true
  says: token 0x8b5c1ed5 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s29x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x8b5c1ed5e65fcd7d83a8d02a5738b5c2f7a53193'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x8b5c1ed5 has no mint-pass signer
  for:
  - what
- id: len30
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 8
  reverts: true
  says: token 0x34d827cf has no reserve 8, so it has 8 reserves
  for:
  - what
- id: s30x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 2 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 3 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x4
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 4
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 4 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x5
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 5
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 5 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x6
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 6 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: s30x7
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 7 of token 0x34d827cf has no mint-pass signer
  for:
  - what
- id: len31
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x63d37560d9c4a0d84e2ec94615f0a1e535e612e1'
  - 1
  reverts: true
  says: token 0x63d37560 has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s31x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x63d37560d9c4a0d84e2ec94615f0a1e535e612e1'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x63d37560 has no mint-pass signer
  for:
  - what
- id: len32
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xcd3a55ed2abf19f14c46257337008820f24bd41c'
  - 1
  reverts: true
  says: token 0xcd3a55ed has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s32x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xcd3a55ed2abf19f14c46257337008820f24bd41c'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xcd3a55ed has no mint-pass signer
  for:
  - what
- id: len33
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x6c8d3d8e8b9b62ec0fb7eb453f87f273c5f97413'
  - 1
  reverts: true
  says: token 0x6c8d3d8e has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s33x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x6c8d3d8e8b9b62ec0fb7eb453f87f273c5f97413'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x6c8d3d8e has no mint-pass signer
  for:
  - what
- id: len34
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x3c7e8b3b9a6874c323aa52cb5fff7736ea78ef9e'
  - 1
  reverts: true
  says: token 0x3c7e8b3b has no reserve 1, so it has 1 reserves
  for:
  - what
- id: s34x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0x3c7e8b3b9a6874c323aa52cb5fff7736ea78ef9e'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0x3c7e8b3b has no mint-pass signer
  for:
  - what
- id: len35
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  - 2
  reverts: true
  says: token 0xae4b3f70 has no reserve 2, so it has 2 reserves
  for:
  - what
- id: s35x0
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 0 of token 0xae4b3f70 has no mint-pass signer
  for:
  - what
- id: s35x1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: signingAuthorities(address,uint256)(address)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: reserve 1 of token 0xae4b3f70 has no mint-pass signer
  for:
  - what
- id: last1
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xe4e52d3841c9556f6c7ce38ebd712a90fa3e4634'
  - 0
  is:
  - 1702566000
  - 1702567500
  - 300
  says: token 0xe4e52d38 has a reserve 0, its last
  for:
  - what
- id: last2
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x0bb104c8a3ba07d1b9dae6c2eaced7f279314b9e'
  - 3
  is:
  - 1702573200
  - 1702575600
  - 0
  says: token 0x0bb104c8 has a reserve 3, its last
  for:
  - what
- id: last3
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x85ebaac23245f20d3bfb5980f093ebaf3eda1b99'
  - 1
  is:
  - 1702573200
  - 1702575600
  - 120
  says: token 0x85ebaac2 has a reserve 1, its last
  for:
  - what
- id: last4
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x70137e2b5dbd67bd884a4577529b2329cd3f9417'
  - 1
  is:
  - 1702573200
  - 1702575600
  - 120
  says: token 0x70137e2b has a reserve 1, its last
  for:
  - what
- id: last5
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x1d4a0af64b17029b0a3742fe9b3349dd34d4c113'
  - 0
  is:
  - 1702558800
  - 1702560600
  - 103
  says: token 0x1d4a0af6 has a reserve 0, its last
  for:
  - what
- id: last6
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x97514cb55ed75e8bcfae82f6cfa3624ed39f73bf'
  - 2
  is:
  - 1702571400
  - 1702572900
  - 0
  says: token 0x97514cb5 has a reserve 2, its last
  for:
  - what
- id: last7
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x447dc7a76e597d02a5046b02b01fba4bf6baa305'
  - 0
  is:
  - 1702575000
  - 1702580400
  - 156
  says: token 0x447dc7a7 has a reserve 0, its last
  for:
  - what
- id: last8
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xf4d3dd492bc90e515ebea96b660c97c499704bb7'
  - 0
  is:
  - 1702578600
  - 1702581600
  - 0
  says: token 0xf4d3dd49 has a reserve 0, its last
  for:
  - what
- id: last9
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xf7aba9496ab0d6b030a1e5a9bd4e379dcbb64064'
  - 1
  is:
  - 1702587660
  - 1702589160
  - 27
  says: token 0xf7aba949 has a reserve 1, its last
  for:
  - what
- id: last10
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xc5e230c7d9f6a7f82bb393141aaf78ef6f163bb9'
  - 0
  is:
  - 1702666800
  - 1702670400
  - 39
  says: token 0xc5e230c7 has a reserve 0, its last
  for:
  - what
- id: last11
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xd26de180c4c694d1290a0616385efbca3e14ab6d'
  - 1
  is:
  - 1703264400
  - 1703266380
  - 73
  says: token 0xd26de180 has a reserve 1, its last
  for:
  - what
- id: last12
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x347ee36390a8719c6925627c255ee926e146a341'
  - 7
  is:
  - 1721919600
  - 1721921100
  - 256
  says: token 0x347ee363 has a reserve 7, its last
  for:
  - what
- id: last13
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x323a486bd4141d817d4a0f1324bc7cb1d9dc49c9'
  - 6
  is:
  - 1702746000
  - 1702747500
  - 101
  says: token 0x323a486b has a reserve 6, its last
  for:
  - what
- id: last14
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x76e27d6c7b8324fd42fe21d63da5195551dc1cc4'
  - 0
  is:
  - 1702737000
  - 1702740300
  - 0
  says: token 0x76e27d6c has a reserve 0, its last
  for:
  - what
- id: last15
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xdc7514c657ff7b6bd86e88068c80393d475fea89'
  - 0
  is:
  - 1702918800
  - 1702920900
  - 64
  says: token 0xdc7514c6 has a reserve 0, its last
  for:
  - what
- id: last16
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x390ca27c6617dd942dced8a981dd8b85db51b688'
  - 1
  is:
  - 1703012400
  - 1703271600
  - 185
  says: token 0x390ca27c has a reserve 1, its last
  for:
  - what
- id: last17
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xc6642e43e8a1dc169636e0c586645ea970b943dd'
  - 4
  is:
  - 1703095200
  - 1703097180
  - 0
  says: token 0xc6642e43 has a reserve 4, its last
  for:
  - what
- id: last18
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x20445ac0f3bfeea0ba775dcc847d5b8b93d96cf0'
  - 1
  is:
  - 1703264400
  - 1703265600
  - 40
  says: token 0x20445ac0 has a reserve 1, its last
  for:
  - what
- id: last19
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xad2db241a3e447a57a55e8a11bcfe00a3c36e369'
  - 1
  is:
  - 1703264400
  - 1703265600
  - 2
  says: token 0xad2db241 has a reserve 1, its last
  for:
  - what
- id: last20
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xf15ac23ec0b96383c766bf4d0da3e3579b7e1204'
  - 1
  is:
  - 1702998000
  - 1702999200
  - 429
  says: token 0xf15ac23e has a reserve 1, its last
  for:
  - what
- id: last21
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xe24a22ef988b78085010f6f8498da9ca3b2b2ed2'
  - 0
  is:
  - 1703181600
  - 1703183580
  - 50
  says: token 0xe24a22ef has a reserve 0, its last
  for:
  - what
- id: last22
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x7f4c7594f95badfb82a99257cd03f5c7b7fe5ab1'
  - 0
  is:
  - 1703181600
  - 1703183400
  - 3
  says: token 0x7f4c7594 has a reserve 0, its last
  for:
  - what
- id: last23
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x1b80898bad0f98acf278e5f6db7bb98c0977444f'
  - 0
  is:
  - 1704556800
  - 1704562800
  - 183
  says: token 0x1b80898b has a reserve 0, its last
  for:
  - what
- id: last24
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xb7d3c649e701771a40430b0e6685aa759b3278c4'
  - 0
  is:
  - 1705082400
  - 1705085400
  - 57
  says: token 0xb7d3c649 has a reserve 0, its last
  for:
  - what
- id: last25
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xee57d04ed9c91418e984cfeafc5e888ad13fa0fa'
  - 1
  is:
  - 1706288400
  - 1706291400
  - 64
  says: token 0xee57d04e has a reserve 1, its last
  for:
  - what
- id: last26
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x87aace9cf995387e858b359c132c41e18fec81b1'
  - 2
  is:
  - 1707933780
  - 1707937080
  - 104
  says: token 0x87aace9c has a reserve 2, its last
  for:
  - what
- id: last27
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x49c9ab7613b30ab4f20afef5d7b9c964a190b9c4'
  - 1
  is:
  - 1707323400
  - 1707325080
  - 254
  says: token 0x49c9ab76 has a reserve 1, its last
  for:
  - what
- id: last28
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x19dbc1c820dd3f13260829a4e06dda6d9ef758db'
  - 0
  is:
  - 1718902800
  - 1718904000
  - 0
  says: token 0x19dbc1c8 has a reserve 0, its last
  for:
  - what
- id: last29
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x8b5c1ed5e65fcd7d83a8d02a5738b5c2f7a53193'
  - 0
  is:
  - 1732122000
  - 1732123500
  - 233
  says: token 0x8b5c1ed5 has a reserve 0, its last
  for:
  - what
- id: last30
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x34d827cffecd117c61bcdce797f3cd3993d0c409'
  - 7
  is:
  - 1738598400
  - 1738600200
  - 0
  says: token 0x34d827cf has a reserve 7, its last
  for:
  - what
- id: last31
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x63d37560d9c4a0d84e2ec94615f0a1e535e612e1'
  - 0
  is:
  - 1783243521
  - 1783243523
  - 1
  says: token 0x63d37560 has a reserve 0, its last
  for:
  - what
- id: last32
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xcd3a55ed2abf19f14c46257337008820f24bd41c'
  - 0
  is:
  - 1783243593
  - 1783243595
  - 1
  says: token 0xcd3a55ed has a reserve 0, its last
  for:
  - what
- id: last33
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x6c8d3d8e8b9b62ec0fb7eb453f87f273c5f97413'
  - 0
  is:
  - 1783243701
  - 1783243703
  - 1
  says: token 0x6c8d3d8e has a reserve 0, its last
  for:
  - what
- id: last34
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0x3c7e8b3b9a6874c323aa52cb5fff7736ea78ef9e'
  - 0
  is:
  - 1783243809
  - 1783243811
  - 1
  says: token 0x3c7e8b3b has a reserve 0, its last
  for:
  - what
- id: last35
  call: '0x1bc736a2b144096a4752534c557d7e6c311ccaf1'
  fn: reserves(address,uint256)(uint64,uint64,uint128)
  args:
  - '0xae4b3f704aa5980a65b08b32bcb90ced04b11846'
  - 1
  is:
  - 1783244901
  - 1783244903
  - 1
  says: token 0xae4b3f70 has a reserve 1, its last
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1bc736a2-b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: key-state: no reserve of any of the 35 tokens ever stored a mint-pass signer (all 77 MintDetailsSet
    events carry a zero signer, and every valid reserve reads signingAuthorities 0), and no pass was ever claimed,
    so there is no key holder to warn; what-1/what-2/title/justification/action: they describe live mint passes
    and signers that do not exist; the card should be removed as not affected, or at least state that no reserve
    has a signer and that a token choosing one later is the only way this ar (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fx(hash) DutchAuction (verified): mint passes are checked against the reserve''s stored signer
    with OpenZeppelin 4.9.0 SignatureChecker (ECDSA first, ERC-1271 fallback): INFORMATIONAL migration notice (PQ-17),
    re-rated from LOW. Not paused, owner zero. Reader corrections after the pre-filing checks: passes are dormant,
    shown by reading every reserve at the block (for each of 35 tokens its last reserve reads and the next reverts,
    77 reserves in all matching the 77 MintDetailsSet logs, and signingAuthorities is zero for every one); any token
    can add a reserve with a signer.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: last1-35 and len1-35 fix each of 35 tokens' reserve count (sum 77, matching reserves-all); all 77 signingAuthorities reads are zero, so dormant holds; not paused, owner zero."
  claims: "3e861e92a681e41ae3c3c57417f2e85498b06211951e4f47331c3806da36b0e7"
related: []
---

## What happens

fx(hash)'s Dutch auction checks mint passes against a signer a token stores per reserve. It is not paused and nobody can pause it. Passes are dormant: none of its 77 reserves has a signer, but a token can add one. A signer moved to real code with no ERC-1271 answer fails.

## Evidence

- [_claimMintPass](https://etherscan.io/address/0x1bc736a2b144096a4752534c557d7e6c311ccaf1#code) checks each pass against the reserve's stored signer with OpenZeppelin 4.9.0 SignatureChecker.
- [isValidSignatureNow](https://etherscan.io/address/0x1bc736a2b144096a4752534c557d7e6c311ccaf1#code) tries ECDSA recovery first and asks the signer through ERC-1271 only when that fails.
- [setMintDetails](https://etherscan.io/address/0x1bc736a2b144096a4752534c557d7e6c311ccaf1#code) lets a token add a new reserve with another signer.

## Reviewer notes

### Mechanism

buyMintPass (DutchAuction.sol 116-129, whenNotPaused) reads signingAuthorities[token][reserve] and calls _claimMintPass (MintPass.sol 104-120), which builds an EIP-712 hash and calls SignatureChecker.isValidSignatureNow (OpenZeppelin v4.9.0, lines 24-29): ECDSA.tryRecover first, and only if that fails or returns another address, a staticcall to the signer's ERC-1271 isValidSignature. Under EIP-8151 a signer whose account has real code recovers nothing, so its passes count only if its new code answers ERC-1271. The signer is set per reserve by the token contract (msg.sender) in setMintDetails (line 187); a token can add a new reserve with another signer, and a call in a new block moves firstValidReserve so older reserves stop being valid (lines 175-177, 394). There is no function that changes the signer of an existing reserve. owner() is zero at the block, so pause/unpause (onlyOwner, lines 253-262) cannot be called; paused() is false, so the path is open. Every reserve is created by setMintDetails, which logs its signer (line 202): the 77 MintDetailsSet logs from deployment (block 18,763,356) to the block, over 35 tokens, all carry the zero signer, so no reserve accepts mint passes at the block (buyMintPass reverts NoSigningAuthority); the latest reserves read directly agree. For each of the 35 tokens, its last reserve reads and one past it reverts, so the 77 reserves read are all there are, and signingAuthorities is zero for every one at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not affected through the ERC-1271 fallback: OpenZeppelin 4.9.0 tries ECDSA first and asks ERC-1271 only as a fallback, so a signer whose new code does not answer ERC-1271 loses the path (the earlier removal was wrong).
- Ruled out: buy and buyAllowlist recover no signature (buy requires no signer, buyAllowlist uses merkle proofs).
- Ruled out: A pause closing the path: paused() is false and owner() is zero, so nobody can pause or unpause.
- Ruled out: Breaks by itself: the dossier lists no replays and no recoveries in the trace window; the checker forwards all gas to the recovery, so nothing fixes a gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132. Holds.
