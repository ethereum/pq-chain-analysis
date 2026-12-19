---
id: cryptocareminter-a14b7684-rotate-signer-before-migrating
format: 2
title: CryptoCareMinter minting stops if its minter account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A minter whose account takes real code stops being accepted; the owner can replace the key with updateMinter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  name: CryptoCareMinter
  code: verified
  code_url: https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#code
  copies: 2
  family: 6001046d5a467d40f2000231c4258bd8
  upgradeable: 'no'
  admin: '0x9a3a91237b12bac057981f35da514a199502efd2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use updateMinter to replace any minter key before its account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  file: CryptoCareMinter.sol
  line: 1072
  has: address addr = ecrecover(prefixedHash, v, r, s);
  says: verifyMessage recovers the signer address with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  file: CryptoCareMinter.sol
  line: 1073
  has: bool verified = (addr == minterAddress);
  says: the recovered address is compared with the stored minter
  for:
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  file: CryptoCareMinter.sol
  line: 972
  has: require(verifyMessage(keccak256(abi.encodePacked(_to, _tokenURI, _beneficiaryId, _nonce, msg.value)), v,
    r, s));
  says: mintTo requires a signature that verifyMessage accepts
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  file: CryptoCareMinter.sol
  lines:
  - 1022
  - 1025
  has: function updateMinter(address _addr) public onlyOwner {
  says: updateMinter is onlyOwner and sets the stored minter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  file: CryptoCareMinter.sol
  line: 1024
  has: minterAddress = _addr;
  says: updateMinter writes minterAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  fn: owner()(address)
  is: '0x9a3a91237b12bac057981f35da514a199502efd2'
  says: the owner at the block is 0x9a3a91237b12bac057981f35da514a199502efd2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x9a3a91237b12bac057981f35da514a199502efd2'
  is: empty
  says: the owner has no code, so it is an account key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x9a3a91237b12bac057981f35da514a199502efd2'
  is: 57
  says: the owner has sent 57 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter
  call: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  fn: minterAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored minter is unset at the block
  for:
  - evidence-3
  - what
- id: token
  call: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  fn: tokenContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no token contract is set at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: no-1271
  bytecode: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: token-call
  call: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  fn: tokenOfOwnerByIndex(address,uint256)(uint256)
  args:
  - '0x9a3a91237b12bac057981f35da514a199502efd2'
  - 0
  reverts: true
  says: a call into the zero token contract reverts
  for:
  - notes
- id: mint-call
  source: '0xa14b7684e69def7005af3a1df99fccb71476cabc'
  file: CryptoCareMinter.sol
  line: 975
  has: CryptoCareToken(tokenContract).mintToken(_to, _tokenURI)
  says: mintTo mints the token through tokenContract
  for:
  - evidence-1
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
- who: r-a14b7684, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): CryptoCareMinter''s mintTo verifies an ECDSA
    signature with ecrecover against the stored minterAddress, which updateMinter (owner-only) replaces; no ERC-1271
    selector is in the code. At block 26,438,999 minterAddress and tokenContract are zero, paused is false, it holds
    0 ETH, and the owner (code-less live EOA, nonce 57) can set the minter, so the signed path is dormant. A minter
    account taking real code stops recovering until replaced, a 7702 delegation keeps working. Refuter agreed; no
    correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: mintTo recovers ecrecover and compares minterAddress replaceable by onlyOwner updateMinter; minter and token zero at block so dormant; owner code-less live EOA; no ERC-1271."
  claims: "feb1d4e05473190ee11270c63397cda94949cc99d5defba57414d1ea61364748"
related: []
---

## What happens

CryptoCareMinter mints a token when an ECDSA signature recovers the stored minter. The stored minter is unset at the block, so it is dormant; the owner can set one with updateMinter. If the minter's account takes real code, minting stops until it is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#code) recovers the signer with ecrecover in mintTo and compares it with the stored minter address.
- The [owner](https://etherscan.io/address/0x9a3a91237b12bac057981f35da514a199502efd2) can call updateMinter to replace the stored minter.
- At the block [minterAddress and tokenContract](https://etherscan.io/address/0xa14b7684e69def7005af3a1df99fccb71476cabc#readContract) both return zero.

## Reviewer notes

### Mechanism

mintTo (CryptoCareMinter.sol 965-981) requires verifyMessage on keccak256(abi.encodePacked(_to, _tokenURI, _beneficiaryId, _nonce, msg.value)) at line 972 and then calls tokenContract.mintToken at line 975. verifyMessage (1069-1075) prefixes the hash, recovers the signer with ecrecover at 1072 and compares the recovered address with minterAddress at 1073. updateMinter (1022-1025, onlyOwner) writes minterAddress and has no pause gate; updateTokenContract (1031-1033, onlyOwner) writes tokenContract. At block 26,438,999 minterAddress is zero, tokenContract is zero and paused is false; the owner is 0x9a3a91237b12bac057981f35da514a199502efd2, an account with no code and nonce 57. The signed path is dormant; the live owner can set a minter with updateMinter at any time. Once a minter is set, an account with real code recovers as nothing under EIP-8151, so its signatures fail the comparison at 1073 and mintTo reverts at 972; an EIP-7702 delegation still recovers. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a proxy or upgradeable: EIP-1967 slots are empty and there is no DELEGATECALL (tool facts); the code at the address is CryptoCareMinter.
- Ruled out: No ERC-1271 path: the isValidSignature selector is absent from the runtime code (no-1271).
- Ruled out: The key is unset at the block (minterAddress() returns zero), but the path is not closed for good: the owner is a live account (no code, nonce 57) and updateMinter is onlyOwner with no pause gate, so a minter can be set again; the contract is dormant, not retired.
- Ruled out: minterAddress is zero, so ecrecover's zero output compares equal to it; tokenContract is also zero, so the external call at line 975 reverts (token-call), and mintTo cannot complete.
- Ruled out: The row records 2 addresses in the code family; the dossier has no copy leads, so this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
