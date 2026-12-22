---
id: notdeployedhunter-8eadde50-fixed-signer
format: 2
title: Public minting stops if the fixed mint signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The mint signer key is fixed at deployment; if its account takes real code, recovery fails and buyers
  cannot mint.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  name: NotDeployedHunter
  code: verified
  code_url: https://etherscan.io/address/0x8eadde503126c735f7c9527fe14d4a0ec6ddf604#code
  copies: 1
  upgradeable: 'no'
  admin: '0xadce9ba4523ceaabafe47df7020d6a84311d6439'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the public mint signer's account free of real code, or deploy a new sale contract with a new signer,
  before it migrates.
evidence_level: source
checks:
- id: entry
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: contracts/new.sol
  lines:
  - 200
  - 208
  has: function publicMint(uint256 _amount, uint _nonce, bytes memory _signature)
  says: publicMint is payable, checks the public state, calls verifySignature and mints to the sender
  for:
  - evidence-1
  - what
- id: recover
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: contracts/new.sol
  lines:
  - 212
  - 217
  has: require(hashedSignature.recover(_signature) == publicMintSigner, "invalid access");
  says: verifySignature recovers the voucher with ECDSA and requires it to equal publicMintSigner
  for:
  - evidence-1
  - justification
  - what
- id: bound
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: contracts/new.sol
  line: 213
  has: bytes32 hashedSignature = keccak256(abi.encodePacked(msg.sender, _nonce)).toEthSignedMessageHash();
  says: the signed message includes the caller's address and the nonce
  for:
  - what
- id: direct
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: contracts/new.sol
  line: 83
  has: require(msg.sender == tx.origin, "Not allowed origin");
  says: publicMint takes only a call sent directly by the buying account
  for:
  - action
  - justification
  - what
- id: signer-set
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: contracts/new.sol
  lines:
  - 103
  - 112
  has: publicMintSigner = _signer;
  says: the constructor sets publicMintSigner at deployment
  for:
  - action
  - evidence-1
  - justification
- id: signer-value
  call: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: publicMintSigner()(address)
  is: '0x8f251944ebd1dd0016b984d8a58b6a6f60aaa262'
  says: publicMintSigner is 0x8f251944ebd1dd0016b984d8a58b6a6f60aaa262 at the block
  for:
  - action
- id: signer-code
  code: '0x8f251944ebd1dd0016b984d8a58b6a6f60aaa262'
  is: empty
  says: the signer account has no deployed code at the block, so recovery works today
  for:
  - action
  - justification
- id: signer-nonce
  nonce: '0x8f251944ebd1dd0016b984d8a58b6a6f60aaa262'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: mint-state
  call: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: mintState()(uint8)
  is: 1
  says: the contract is in its private state at the block, so public minting is closed
  for:
  - evidence-2
  - what
- id: open
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: contracts/new.sol
  lines:
  - 170
  - 172
  has: function mintPublic() public onlyOwner
  says: the owner can switch the sale to public by calling mintPublic
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: owner()(address)
  is: '0xadce9ba4523ceaabafe47df7020d6a84311d6439'
  says: the owner at the block is 0xadce9ba4523ceaabafe47df7020d6a84311d6439
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xadce9ba4523ceaabafe47df7020d6a84311d6439'
  is: 33
  says: the owner account has sent 33 transactions by the block, so it is live
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: totalSupply()(uint256)
  is: 7
  says: 7 tokens are minted at the block
  for:
  - evidence-2
- id: cap
  call: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: maxSupply()(uint256)
  is: 10000
  says: the supply cap is 10,000, far above the 7 minted
  for:
  - evidence-2
- id: no-proxy
  storage: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-2
- id: no-upgrade
  selector: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: upgradeTo(address)
  absent: true
  says: the deployed code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: no-setter
  selector: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: setPublicMintSigner(address)
  absent: true
  says: the deployed code has no setPublicMintSigner function
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 signature check
  for:
  - what
- id: revert
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0))
  says: an empty ecrecover result is rejected as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when the signature is invalid
  for:
  - justification
  - what
- id: mint-selector
  selector: '0x8eadde503126c735f7c9527fe14d4a0ec6ddf604'
  fn: publicMint(uint256,uint256,bytes)
  says: the deployed code has publicMint
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8eadde50, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NotDeployedHunter is a PQ-17 migration notice (INFORMATIONAL, liveness): publicMint needs a voucher
    from publicMintSigner set in the constructor; the public sale is closed at the block and the live owner can
    open it. No setter, no ERC-1271; buyers send and cannot make the signer vouch, so unfixed third-party. Refuter
    agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint takes a voucher from the fixed publicMintSigner; the sale is closed at the block and the owner can open it; buyers cannot make the signer vouch, so unfixed third-party; checks pass."
  claims: "fc0e1e7e5a05c11dea69833f8fbbb8d036228deab5ee0b5ced5f423e87b362ca"
related: []
---

## What happens

Public minting takes a voucher from publicMintSigner over the buyer's address and nonce; the buyer sends the call. If the signer's account takes real code, recovery fails and buyers cannot mint or make that account vouch. The public sale is closed at this block; the owner can open it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8eadde503126c735f7c9527fe14d4a0ec6ddf604#code) sets publicMintSigner in the constructor and requires each public mint voucher to recover to it with ECDSA.
- [The deployed contract](https://etherscan.io/address/0x8eadde503126c735f7c9527fe14d4a0ec6ddf604#code) is not a proxy and has no signer setter or upgrade; at the block the public sale is closed with 7 of 10,000 tokens minted and the owner can open it.

## Reviewer notes

### Mechanism

publicMint (new.sol 200-208) is external payable, gated by onlyAccounts (msg.sender == tx.origin, line 83); it requires mintState == Public, calls verifySignature and mints to msg.sender. verifySignature (212-217) hashes keccak256(abi.encodePacked(msg.sender, _nonce)) with toEthSignedMessageHash (213), calls ECDSA.recover (215) and requires the result to equal publicMintSigner, else reverts "invalid access". publicMintSigner is assigned only in the constructor (110); no function writes it, no upgrade path, no ERC-1271 check. ECDSA.recover calls ecrecover (ECDSA.sol 152) and rejects address(0) as InvalidSignature (153-155), reverting with "ECDSA: invalid signature" (27). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so once the signer's account takes real code publicMint reverts for every buyer. The buyer sends the call and submits the signer's voucher; publicMint never calls the signer's account, so its code cannot run first and vouch. At block 26,438,999 mintState is Private (1), totalSupply is 7 of maxSupply 10,000, and owner 0xadce9ba4523ceaabafe47df7020d6a84311d6439 (nonce 33) can call mintPublic (170-172). Signer 0x8f251944ebd1dd0016b984d8a58b6a6f60aaa262 is an EOA with nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verifySignature calls ECDSA.recover directly; no isValidSignature selector exists.
- Ruled out: a replaceable key: publicMintSigner is assigned only in the constructor (110); no setPublicMintSigner or upgradeTo selector; not a proxy (EIP-1967 slot empty).
- Ruled out: a direct public mint without the voucher: publicMint is the only public sale entry; freeMint and privateMint need merkle proofs.
- Ruled out: the signer sending the call: the hash includes msg.sender (213) and onlyAccounts requires msg.sender == tx.origin (83); a voucher only mints in the buyer's own transaction.
- Ruled out: the signer's code vouching: publicMint and verifySignature never call the signer's account (200-217), so its code cannot run first; unfixed: third-party.
- Ruled out: an empty recovery passing: ECDSA.tryRecover rejects address(0) (153-155) and recover reverts (27).
- Ruled out: a fixed gas amount: verifySignature calls the ECDSA library normally; nothing caps gas.
- Ruled out: state: mintState Private (1); owner 0xadce9ba4523ceaabafe47df7020d6a84311d6439 (nonce 33) can call mintPublic; totalSupply 7 of 10,000; signer has no deployed code and nonce 0.
- Ruled out: an EIP-7702 delegation at the signer still recovers, so only an account with real code loses the path.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
