---
id: qart-a3664d9b-fixed-signer
format: 2
title: QaRt mints stop if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the fixed signer's account takes real code; minters then cannot mint and no
  function replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  name: QaRt
  code: verified
  code_url: https://etherscan.io/address/0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4db9f44ef11ac71b67ecc1cb272f4ccafce0058c'
value:
  usd: 5
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new collection whose signer can be replaced before the signer's account moves to real code.
evidence_level: source
checks:
- id: signer-decl
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  line: 18
  has: address public signerAddress = 0x3436eCCECD9B0c75eaD5e763c73c6871F95ec394;
  says: signerAddress is declared with the fixed address 0x3436eCCECD9B0c75eaD5e763c73c6871F95ec394
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-getter
  call: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: signerAddress()(address)
  is: '0x3436eccecd9b0c75ead5e763c73c6871f95ec394'
  says: signerAddress at the block is 0x3436eccecd9b0c75ead5e763c73c6871f95ec394
  for:
  - evidence-2
  - what
- id: mint-check
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  lines:
  - 25
  - 34
  has: signerAddress == keccak256(abi.encodePacked(msg.sender)).recover(_signature),
  says: mint recovers the signer with ECDSA over keccak256(msg.sender) and requires it to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: pepe-check
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  lines:
  - 41
  - 49
  has: signerAddress == keccak256(abi.encodePacked(msg.sender, quantity)).recover(_signature),
  says: PepeMint recovers the signer with ECDSA over keccak256(msg.sender, quantity) and requires it to equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: oz-recover
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 92
  has: _throwError(error);
  says: ECDSA.recover reverts when the recovery returns an error
  for:
  - evidence-1
  - what
- id: oz-zero
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: if (signer == address(0)) {
  says: an empty answer from ecrecover is returned as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: oz-revert
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'ECDSA reverts with the reason ECDSA: invalid signature'
  for:
  - what
- id: mint-open
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  line: 25
  has: function mint(bytes calldata _signature) external payable{
  says: mint is external and payable, so the minter sends the call and pays the price
  for:
  - what
- id: pepe-open
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  line: 41
  has: function PepeMint(uint256 quantity, bytes calldata _signature) external{
  says: PepeMint is external, so the minter sends the call
  for:
  - what
- id: caller-mint
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  line: 33
  has: _safeMint(msg.sender, 1);
  says: mint sends the token to msg.sender, the caller who supplies the signature
  for:
  - what
- id: caller-pepe
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  line: 48
  has: _safeMint(msg.sender, quantity);
  says: PepeMint sends the tokens to msg.sender, the caller who supplies the signature
  for:
  - what
- id: no-setter
  selector: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: setSigner(address)
  absent: true
  says: the deployed code has no setSigner selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-setter2
  selector: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: setSignerAddress(address)
  absent: true
  says: the deployed code has no setSignerAddress selector
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: upgradeTo(address)
  absent: true
  says: the deployed code has no upgradeTo selector
  for:
  - action
- id: no-upgrade2
  selector: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the deployed code has no upgradeToAndCall selector
  for:
  - action
- id: no-1271
  bytecode: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the runtime code
  for:
  - evidence-2
- id: no-1271-legacy
  bytecode: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent from the runtime code
  for:
  - evidence-2
- id: set-renderer
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  lines:
  - 58
  - 60
  has: function setRenderer(address renderer_) external onlyOwner{
  says: the owner's other setter only changes the renderer, not signerAddress
  for:
  - notes
- id: signer-code
  code: '0x3436eccecd9b0c75ead5e763c73c6871f95ec394'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x3436eccecd9b0c75ead5e763c73c6871f95ec394'
  is: 0
  says: the signer has sent no transaction at the block
  for:
  - evidence-2
- id: owner
  call: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: owner()(address)
  is: '0x4db9f44ef11ac71b67ecc1cb272f4ccafce0058c'
  says: the owner at the block is 0x4db9f44ef11ac71b67ecc1cb272f4ccafce0058c
  for:
  - evidence-3
  - whose
- id: owner-code
  code: '0x4db9f44ef11ac71b67ecc1cb272f4ccafce0058c'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x4db9f44ef11ac71b67ecc1cb272f4ccafce0058c'
  is: 70
  says: the owner has sent 70 transactions at the block
  for:
  - notes
- id: withdraw
  source: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  file: contracts/QArt.sol
  lines:
  - 35
  - 38
  has: function withdraw() external onlyOwner{
  says: withdraw is owner-only and sends the whole ETH balance to the owner
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  is: '3000000000000000'
  says: the contract holds 0.003 ETH at the block
  for:
  - evidence-3
  - whose
- id: supply
  call: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: totalSupply()(uint256)
  is: 1
  says: one token is minted at the block
  for:
  - action
  - evidence-3
- id: max-public
  call: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: maxPublicMint()(uint256)
  is: 800
  says: the public allowlist mint cap is 800
  for:
  - action
  - evidence-3
- id: max-supply
  call: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: maxSupply()(uint256)
  is: 2000
  says: the whitelist mint cap is 2000
  for:
  - action
  - evidence-3
- id: mint-price
  call: '0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e'
  fn: mintPrice()(uint256)
  is: '3000000000000000'
  says: the public mint price is 0.003 ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa3664d9b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: QaRt mints through mint and PepeMint only when ecrecover recovers the fixed signerAddress set at
    declaration (no setter, no ERC-1271). Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed third-party:
    minters submit the vouchers and lose their mints if the signer''s account takes real code; the signer loses
    nothing and cannot vouch in the minter''s call. Both mints are open at the block (totalSupply 1; caps 800 and
    2,000); the signer is an EOA with nonce 0, and the 0.003 ETH held is the owner''s. The refuter agreed; no corrections
    by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and PepeMint recover the minter-bound voucher with ECDSA and require it to equal signerAddress fixed at declaration; no setter, upgrade or ERC-1271 exists, so once the signer takes real code minters lose their mints while the signer loses nothing (unfixed third-party)."
  claims: "829e4ef544b4747b6d1d73d0c37900b1f21fef896eb893bf3e49037a58585c60"
related: []
---

## What happens

QaRt mints NFTs on ECDSA signatures from one signer address, fixed at deployment with no setter. If the signer's account takes real code, recovery fails and minters lose their mints; warming the signer only changes gas, and minters cannot make it vouch. An EIP-7702 delegation still recovers.

## Evidence

- [QArt.sol](https://etherscan.io/address/0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e#code) sets signerAddress at deployment and both mint and PepeMint require the recovered ECDSA signer to equal it.
- [The deployed code](https://etherscan.io/address/0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e#code) has no signer setter and no ERC-1271 path; the signer [0x3436…c394](https://etherscan.io/address/0x3436eCCECD9B0c75eaD5e763c73c6871F95ec394) has no code.
- [Read state](https://etherscan.io/address/0xa3664d9b78bfa3d5de635f25d450b5d8655a2b2e#readContract): totalSupply is 1 against caps of 800 and 2,000, and the contract holds 0.003 ETH, paid out only by the owner's withdraw.

## Reviewer notes

### Mechanism

QArt.sol is the whole verified contract, not a proxy. signerAddress is declared with 0x3436eCCECD9B0c75eaD5e763c73c6871F95ec394 (line 18); nothing else writes it. mint (lines 25-34) requires signerAddress to equal keccak256(abi.encodePacked(msg.sender)).recover(_signature) (line 27); PepeMint (lines 41-49) the same over keccak256(abi.encodePacked(msg.sender, quantity)) (line 43). Both call ECDSA.recover (ECDSA.sol lines 88-92), which calls ecrecover (line 152) and reverts on a zero answer (lines 153-155, 27). On a match mint checks the public cap (line 30), price (line 31) and one mint per address (line 32), then mints to msg.sender (line 33); PepeMint checks the total cap (line 46) and one mint per address (line 47), then mints quantity to msg.sender (line 48). No owner function writes signerAddress. At the block totalSupply is 1, maxPublicMint 800, maxSupply 2000, balance 0.003 ETH; the signer has no code and nonce 0; the owner is an EOA with nonce 70. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.recover reverts and both mints fail for every minter. The voucher hashes msg.sender, so only that minter can submit it; the minter sends the call and receives the token, the signer's code cannot run first in that transaction, and the minter cannot make it vouch. Warming the signer only changes the recovery gas. The signer loses nothing; the minters lose their mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the deployed code, and both mints call ECDSA.recover (QArt.sol lines 27 and 43).
- Ruled out: a function that replaces signerAddress: the source writes it only at line 18, no setSigner or setSignerAddress selector is in the code, and it is not a proxy.
- Ruled out: a direct mint without a signature: only mint and PepeMint call _safeMint, and both start with the signer check (lines 25-34, 41-49); the others withdraw, set the renderer, approve or transfer.
- Ruled out: a closed path: totalSupply is 1, below maxPublicMint 800 and maxSupply 2000, so both mints are open.
- Ruled out: a signer already a contract: signerAddress 0x3436eCCECD9B0c75eaD5e763c73c6871F95ec394 has no code and nonce 0 at the block, so it is presumed live.
- Ruled out: a fixed-gas failure on activation day: both functions reach ecrecover through ECDSA.recover with no gas cap, so nothing fails unless the signer takes real code.
- Ruled out: a signature another party relied on and checked later: each voucher is checked in the same call that mints, and no other contract checks this signer.
- Ruled out: a copy or family: the dossier lists one address and no copies or dependents, and this address holds the ETH and has minted a token.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
