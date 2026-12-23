---
id: fananees-97f7b631-fixed-signer
format: 2
title: Fananees minting stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting needs the fixed signer's voucher; if that account takes real code, ECDSA recovery fails and
  mint reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  name: Fananees
  code: verified
  code_url: https://etherscan.io/address/0x97f7b6310e831e286087871c6aafc14b13152a87#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb3caafa5feaeae7582bafb5a3f1203b1961b15f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code (an EOA or an EIP-7702 delegation), or deploy a new collection
  with a new signer.
evidence_level: source
checks:
- id: immutable
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  line: 62
  has: address private immutable i_signerAddress;
  says: the trusted signer address is immutable in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  line: 81
  has: i_signerAddress = signerAddress;
  says: the constructor writes the signer once at deployment
  for:
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  lines:
  - 332
  - 337
  has: function _isTrustedSigner( bytes32 messageHash, bytes memory signature ) internal view returns (bool isTrustedSigner)
    { isTrustedSigner = i_signerAddress == ECDSA.recover(messageHash, signature); }
  says: the signer check recovers with ECDSA and never calls the signer account
  for:
  - what
- id: compare
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  line: 336
  has: isTrustedSigner = i_signerAddress == ECDSA.recover(messageHash, signature);
  says: a voucher passes only when its ECDSA recovery equals the fixed signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-public
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  lines:
  - 90
  - 93
  has: function mint( SaleSignaturePackage calldata signaturePackage, uint256 quantity ) external payable {
  says: mint is public and payable, so the minter sends the call
  for:
  - what
- id: hash-sender
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  lines:
  - 106
  - 107
  has: if (!_isCorrectMintOperationHash(signaturePackage, msg.sender, quantity)) revert Neutron__HashComparisonFailed();
  says: the voucher hash is checked against the caller, msg.sender
  for:
  - what
- id: hash-content
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  lines:
  - 311
  - 318
  has: bytes memory message = abi.encodePacked( i_hashSalt, mintTo, uint64(block.chainid), currentSaleStageIndex,
    uint64(quantity), signaturePackage.nonce );
  says: the signed message binds the minter, chain, stage, quantity and nonce
  for:
  - what
- id: mint-reverts
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  lines:
  - 108
  - 109
  has: if (!_isTrustedSigner(signaturePackage.messageHash, signaturePackage.signature)) revert Neutron__UntrustedSigner();
  says: a failed signer check reverts mint
  for:
  - justification
  - what
- id: ecrecover
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is an invalid signature, so recover reverts
  for:
  - justification
  - what
- id: no-setter
  selector: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: setSigner(address)
  absent: true
  says: no setSigner function in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-setter-address
  selector: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: setSignerAddress(address)
  absent: true
  says: no setSignerAddress function in the runtime code
  for:
  - evidence-2
- id: no-upgrade
  selector: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 function in the runtime code
  for:
  - evidence-2
- id: no-proxy
  storage: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - action
  - evidence-2
- id: signer-data
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: getSignatureData()(bytes8,address)
  is:
  - '0x01699bb5a7d67fb3'
  - '0x45873ec03f3b188668e55296f70fcce656254d3f'
  says: the contract returns signer 0x45873Ec0 and hash salt 0x01699bb5a7d67fb3
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x45873ec03f3b188668e55296f70fcce656254d3f'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: signer-nonce
  nonce: '0x45873ec03f3b188668e55296f70fcce656254d3f'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: owner
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: owner()(address)
  is: '0xb3caafa5feaeae7582bafb5a3f1203b1961b15f2'
  says: the owner is 0xb3caafa5 at the block
  for:
  - evidence-3
  - what
- id: is-manager
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: isManager(address)(bool)
  args:
  - '0xb3caafa5feaeae7582bafb5a3f1203b1961b15f2'
  is: true
  says: the owner is a manager
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0xb3caafa5feaeae7582bafb5a3f1203b1961b15f2'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - evidence-3
  - what
- id: stages-count
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: getSaleStagesCount()(uint256)
  is: 3
  says: three sale stages are configured
  for:
  - evidence-3
  - what
- id: stage-end
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: getSaleStageConfig(uint16)((uint32,uint32,uint16,uint16,uint256))
  args:
  - 2
  is:
  - 1679832000
  - 1679842800
  - 5294
  - 3
  - 80000000000000000
  says: the last sale stage ended at timestamp 1679842800 in March 2023
  for:
  - evidence-3
- id: current-stage
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: getCurrentSaleStageIndex()(uint16)
  reverts_with: '0x9fa2ea1c'
  says: no sale stage is open at the block
  for:
  - evidence-3
  - what
- id: add-stage
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  line: 140
  has: function addSaleStage(SaleStageConfig calldata config) external onlyManager {
  says: a manager can add a new sale stage
  for:
  - evidence-3
  - what
- id: manager-rule
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Manageable.sol
  lines:
  - 45
  - 48
  has: function isManager(address wallet) public view returns (bool) { if (owner() == wallet) return true; return
    s_managers[wallet]; }
  says: the owner always counts as a manager
  for:
  - what
- id: crossmint
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/Fananees.sol
  line: 54
  has: if (msg.sender != s_crossmintAddress) revert Fananees__NotAuthorized();
  says: crossmintMint is restricted to the crossmint address
  for:
  - notes
- id: airdrop
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  lines:
  - 124
  - 127
  has: function airdrop( address[] calldata airdropTo, uint256[] calldata quantity ) external onlyManager {
  says: airdrop is restricted to managers
  for:
  - notes
- id: total-supply
  call: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  fn: totalSupply()(uint256)
  is: 2000
  says: 2,000 tokens are minted at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97f7b6310e831e286087871c6aafc14b13152a87'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for an account with real code unless its own code vouched in that transaction
  for:
  - justification
  - what
- id: fananees-ctor
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/Fananees.sol
  line: 39
  has: Neutron("Fananees", "FUN", 0x01699bb5a7d67fb3, 0x45873Ec03F3B188668E55296f70Fcce656254D3F),
  says: Fananees passes this signer and salt to the Neutron constructor
  for:
  - evidence-1
  - what
- id: mint-to-sender
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: contracts/library/Neutron.sol
  line: 115
  has: _safeMint(msg.sender, quantity);
  says: a passing mint sends the tokens to the caller
  for:
  - what
- id: throw
  source: '0x97f7b6310e831e286087871c6aafc14b13152a87'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature on an invalid recovery'
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x97f7b631, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-197, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fananees''s mint recovers a msg.sender-bound voucher with ECDSA and requires it to equal the immutable
    signer set in the constructor; no setter, upgrade, proxy or ERC-1271 path exists. Kept as PQ-17 fixed-signer,
    INFORMATIONAL, impact liveness, unfixed third-party: minters submit the voucher and lose the mint if the signer''s
    account takes real code; the signer loses nothing and cannot vouch in the minter''s call. No sale stage is open
    at the block, but the owner (EOA nonce 18) can add one with addSaleStage. The refuter agreed; no corrections
    by the reader.'
- who: "reader-197"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers a msg.sender-bound voucher with ECDSA and requires it to equal the immutable signer set in the constructor; no setter, upgrade or ERC-1271 exists, so once the signer takes real code minters lose the mint while the signer loses nothing (unfixed third-party); no sale stage is open at the block but the live owner/manager can add one."
  claims: "14fc3f83ecded887d89f28b7aadf007af51bf99cfd8a3e7ac72f7c6c6252f55b"
related: []
---

## What happens

Fananees mint needs an ECDSA voucher from its fixed signer 0x45873Ec0. No sale stage is open; the owner can add one. If the signer takes real code, recovery fails, mint reverts: minters lose the mint and cannot make the signer vouch; a warm signer changes only gas. EIP-7702 delegations still work.

## Evidence

- [Neutron.sol](https://etherscan.io/address/0x97f7b6310e831e286087871c6aafc14b13152a87#code) sets the immutable signer in its constructor and checks each mint voucher's ECDSA recovery against it.
- [The deployed code](https://etherscan.io/address/0x97f7b6310e831e286087871c6aafc14b13152a87#code) has no signer setter, no upgrade function and no ERC-1271 path; the signer account has no code.
- [The sale](https://etherscan.io/address/0x97f7b6310e831e286087871c6aafc14b13152a87#code) has no open stage; its three stages ended in 2023 and the owner can add another.

## Reviewer notes

### Mechanism

Fananees passes signer 0x45873Ec0 and salt to Neutron's constructor (Fananees.sol 39); Neutron writes immutable i_signerAddress (Neutron.sol 62, 81). mint (90-116) is external payable, checks the stage and limits, then requires _isCorrectMintOperationHash(signaturePackage, msg.sender, quantity) (106-107); the hash covers salt, msg.sender, chainid, stage, quantity and nonce (311-321). Then _isTrustedSigner (108-109) requires i_signerAddress == ECDSA.recover(messageHash, signature) (336). ECDSA.recover calls ecrecover (ECDSA.sol 152) and treats a zero answer as InvalidSignature, reverting (153-155). Under EIP-8151 ecrecover returns nothing for an account with real code, so every mint reverts once the signer takes real code. i_signerAddress is immutable; not a proxy; no setter, upgrade or ERC-1271 path. At the block the three sale stages have ended and getCurrentSaleStageIndex reverts Neutron__NoSaleStageActive; owner 0xb3caafa5 is a live EOA (nonce 18) and a manager, so addSaleStage (140) can open a new stage. The signer has no code and nonce 0. Minters send mint; the voucher is bound to msg.sender and mints to msg.sender (115); the signer's code never runs in mint, so minters cannot make it vouch (PQ-17 rulings of 2026-12-19: users who submit the key's signatures are third-party); warming changes only the gas cost, not the empty answer for real code. The signer does not lose; minters lose the mint. No upgrade path: a new deployment is needed to change the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no isValidSignature selector, and _isTrustedSigner calls ECDSA.recover directly (Neutron.sol 336).
- Ruled out: A signer setter: i_signerAddress is immutable and assigned only in the constructor; setSigner and setSignerAddress are absent.
- Ruled out: An upgrade path: EIP-1967 slot zero, not a proxy, upgradeTo absent.
- Ruled out: A path closed for good: the stages ended 2023-03-26, but owner 0xb3caafa5 is a live EOA (nonce 18) and a manager, and addSaleStage is onlyManager, so a new stage can reopen mint.
- Ruled out: The signer holding code or being zero: code empty, nonce 0, getSignatureData returns 0x45873Ec0 (non-zero).
- Ruled out: Fixed gas: ECDSA.recover uses Solidity ecrecover with all gas; the dossier has no replay or scan lead.
- Ruled out: A signature rechecked later (PQ-15): the voucher is checked in the same mint call that uses it.
- Ruled out: A direct path for voucher holders: crossmintMint is restricted to s_crossmintAddress and airdrop to managers; neither uses the signer.
- Ruled out: Value and whose: value.usd is 0 and the contract holds 0 ETH; whose is empty.
- Ruled out: Other tokens: not read, so the card claims nothing about them.
- Ruled out: A replay: none in the dossier; no real transaction is cited.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
