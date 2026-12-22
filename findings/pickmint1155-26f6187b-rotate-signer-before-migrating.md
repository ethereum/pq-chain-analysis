---
id: pickmint1155-26f6187b-rotate-signer-before-migrating
format: 2
title: PickMint1155 minting stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops only if the signer account takes real code; the owner can replace the key, so a migration
  notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  name: PickMint1155
  code: verified
  code_url: https://etherscan.io/address/0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac#code
  proxy_of: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  copies: 1
  upgradeable: 'no'
  admin: '0x661722ddfb0e38b5394832812cfd9ef0388c904e'
value:
  usd: 1
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSignerAddress before the signer account takes real code.
evidence_level: source
checks:
- id: clone
  code: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  is: contract
  bytes: 45
  says: the address runs 45 bytes of code at the block
  for:
  - justification
  - what
- id: clone-target
  bytecode: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  has: 0de0aff8983a4eb9e13ad9a57502073d7f0fcaac
  says: the clone's code names the implementation it delegates to
  for:
  - justification
  - what
- id: mint-fn
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/mint/PickMint1155.sol
  lines:
  - 44
  - 52
  has: function mint( uint256[] memory _ids, uint256[] memory _amounts, uint256 _maxPerWallet, uint256 _pricePerToken,
    address _coinAddress, uint256 _feePerToken, bytes calldata _signature ) external payable
  says: mint is external and payable, taking the token ids, amounts, terms and signature
  for:
  - evidence-1
  - what
- id: mint-call
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/mint/PickMint1155.sol
  lines:
  - 53
  - 61
  has: validateSignature( abi.encodePacked( _maxPerWallet, _pricePerToken, _coinAddress, _feePerToken ), _signature
    );
  says: mint checks the signature over the packed terms before minting
  for:
  - evidence-1
  - what
- id: mint-out
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/mint/PickMint1155.sol
  line: 93
  has: erc1155Contract.mint(msg.sender, _ids, _amounts);
  says: a valid mint sends the tokens to the caller through the ERC-1155 contract
  for:
  - what
- id: validate-src
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 27
  - 31
  has: 'require( ECDSA.recover(generateHash(packedParams), signature) == signerAddress, "SignatureProtected: Invalid
    signature for the caller" );'
  says: a signature counts only when ECDSA recovers the stored signer address
  for:
  - evidence-1
  - justification
  - what
- id: hash-src
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 37
  - 42
  has: bytes32 _hash = keccak256( bytes.concat( abi.encodePacked(address(this), msg.sender), packedParams ) );
  says: the signed hash binds this contract, the caller and the packed terms
  for:
  - what
- id: signer-var
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/SignatureProtected.sol
  line: 11
  has: address public signerAddress;
  says: the trusted signer is a stored address variable
  for:
  - evidence-1
  - what
- id: rotate-src
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 19
  - 21
  has: function setSignerAddress(address _signerAddress) external onlyOwner { signerAddress = _signerAddress; }
  says: setSignerAddress replaces the stored signer and is onlyOwner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-src
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/SignatureProtected.sol
  lines:
  - 15
  - 17
  has: function initSignatureProtected(address _signerAddress) internal { signerAddress = _signerAddress; }
  says: the internal init helper is the only other writer of the signer
  for:
  - action
  - what
- id: init-closed
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: init(address,address,address,uint256[],(address,uint256)[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - []
  - []
  - '0x0000000000000000000000000000000000000004'
  reverts_with: Contract already initialized.
  says: init reverts as already initialized, so the init helper cannot run again
  for:
  - action
  - what
- id: onlyowner-src
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 48
  - 51
  has: modifier onlyOwner() { _checkOwner(); _; }
  says: onlyOwner runs the owner check before the call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: checkowner-src
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: function _checkOwner() internal view virtual { if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender());
    } }
  says: only the owner's own call passes the check
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: owner()(address)
  is: '0x661722ddfb0e38b5394832812cfd9ef0388c904e'
  says: the owner at the block is 0x661722ddfb0e38b5394832812cfd9ef0388c904e
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x661722ddfb0e38b5394832812cfd9ef0388c904e'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x661722ddfb0e38b5394832812cfd9ef0388c904e'
  is: 1430
  says: the owner account has sent 1,430 transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: signerAddress()(address)
  is: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  says: the stored signer at the block is 0xe16C1623c1AA7D919cd2241d8b36d9E79C1Be2A2
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: the signer account holds a 23-byte EIP-7702 delegation, which keeps working
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-zero
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: ECDSA.recover treats an empty recovery as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revert
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 163
  - 168
  has: 'function _throwError(RecoverError error, bytes32 errorArg) private pure { if (error == RecoverError.NoError)
    { return; // no error: do nothing } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: an invalid recovery reverts the call
  for:
  - justification
  - what
- id: no-1271
  selector: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no final ERC-1271 signature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 signature selector
  for:
  - notes
- id: mint-sel
  selector: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  fn: mint(uint256[],uint256[],uint256,uint256,address,uint256,bytes)
  says: the implementation's runtime code has the mint selector
  for:
  - evidence-1
- id: set-sel
  selector: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  fn: setSignerAddress(address)
  says: the implementation's runtime code has the setSignerAddress selector
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo selector
  for:
  - notes
- id: no-upgrade2
  selector: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned change returns nothing from ecrecover for an account with real code; a 7702 delegation still
    recovers
  for:
  - evidence-2
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account with real code vouch for a signature in the same transaction
  for:
  - justification
  - what
- id: pay
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/Payable.sol
  lines:
  - 92
  - 111
  has: 'function handleNativePayment( uint256 totalPrice, uint256 totalFee ) internal { uint total = totalPrice
    + totalFee; require( msg.value >= total, "Payable: Not enough Ether provided to mint" ); if (msg.value > total)
    { payable(msg.sender).transfer(msg.value - total); } if (totalFee > 0) { (bool success, ) = address(feeRecipient).call{value:
    totalFee}(""); require(success, "Payable: Transfer failed"); } }'
  says: mint keeps the price paid and forwards only the fee to the fee recipient
  for:
  - whose
- id: withdraw
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/Payable.sol
  lines:
  - 61
  - 67
  has: function withdraw(address _coinAddress) external onlyRecipient { if (_coinAddress == address(0)) { handleNativeWithdraw();
    } else { handleERC20Withdraw(_coinAddress); } }
  says: only a recipient can withdraw the contract's balance
  for:
  - whose
- id: onlyrecipient
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/Payable.sol
  lines:
  - 13
  - 28
  has: 'modifier onlyRecipient() { bool isRecipient = false; for (uint256 i = 0; i < recipients.length; i++) { if
    (recipients[i].addr == msg.sender) { isRecipient = true; break; } } require( isRecipient, "Payable: The caller
    is not an allowed withdrawer" ); _; }'
  says: the caller must be one of the configured recipients
  for:
  - whose
- id: native-withdraw
  source: '0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac'
  file: contracts/libraries/Payable.sol
  lines:
  - 131
  - 146
  has: 'function handleNativeWithdraw() internal { uint256 totalBalance = address(this).balance; _totalEarnings[address(0)]
    += totalBalance; for (uint256 i; i < recipients.length; i++) { (bool success, ) = address(recipients[i].addr).call{
    value: mulScale( totalBalance, recipients[i].percentage, BASIS_POINTS ) }(""); require(success, "Payable: Transfer
    failed"); } }'
  says: a withdrawal sends the whole ETH balance to the recipients by share
  for:
  - whose
- id: recipient0
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: recipients(uint256)(address,uint256)
  args:
  - 0
  is:
  - '0x661722ddfb0e38b5394832812cfd9ef0388c904e'
  - 10000
  says: the owner is the only recipient and takes 100% of sale proceeds
  for:
  - whose
- id: max-supply
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: maxSupply()(uint256)
  is: 200
  says: maxSupply is 200
  for:
  - notes
- id: available
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: getAvailableTokens()(uint256)
  is: 198
  says: 198 units remain available to mint
  for:
  - notes
- id: minted
  call: '0x86914f359e43f50ff26f99240d4356461152d3fc'
  fn: totalMinted()(uint256)
  is: 2
  says: the collection has minted 2 units
  for:
  - notes
- id: erc1155
  call: '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  fn: erc1155Contract()(address)
  is: '0x86914f359e43f50ff26f99240d4356461152d3fc'
  says: mint sends tokens through the configured ERC-1155 contract
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x26f6187bbb503679ee15d211953aec1ac0cf3fae'
  is: 800000000000000
  says: the contract holds 0.0008 ETH at the block
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26f6187b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended EIP-8151 (no unfixed): PickMint1155
    is an EIP-1167 clone of 0x0de0aff8 whose mint recovers the signer with ECDSA and compares it with the stored
    signer 0xe16c1623 (an EIP-7702 delegation, which keeps working); setSignerAddress is external onlyOwner and
    the owner 0x661722dd is a live EOA (nonce 1,430), so the key is replaceable by a direct call behind a plain
    caller check. The held ETH is the operator''s own. Author and refuter agree; no reader correction. Card checked
    with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the clone runs PickMint1155, whose mint recovers the signer with ECDSA and compares it with the stored signer; setSignerAddress is onlyOwner with a live owner EOA, so the amended text covers it (no unfixed); the signer holds an EIP-7702 delegation and the held ETH is the operator's own; no other card covers this contract."
  claims: "0a685e2e69b0c5da278cdf6b9ddb6090fd3090ab958343995a62a10f29e278f3"
related: []
---

## What happens

PickMint1155 mints NFTs to a buyer who supplies an ECDSA signature from its stored signer over the contract, the buyer and the price terms. If the signer account takes real code, minting stops until the owner replaces the signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac#code) recovers each mint signature with ECDSA and compares it with the stored signer.
- The stored signer is [0xe16C…e2A2](https://etherscan.io/address/0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2), an account holding an EIP-7702 delegation, which keeps working.
- The [owner](https://etherscan.io/address/0x661722ddfb0e38b5394832812cfd9ef0388c904e), an account with no code that has sent transactions, can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

mint() (PickMint1155.sol lines 44-94) calls validateSignature (SignatureProtected.sol lines 23-32) with abi.encodePacked(_maxPerWallet, _pricePerToken, _coinAddress, _feePerToken) (lines 53-61). validateSignature requires ECDSA.recover(generateHash(packedParams), signature) == signerAddress (lines 27-31); generateHash (lines 34-50) hashes address(this), msg.sender and the packed terms under the signed-message prefix. signerAddress (line 11) is written by initSignatureProtected (lines 15-17, only from init, which reverts as already initialized at the block) and by setSignerAddress (lines 19-21), external onlyOwner (Ownable.sol lines 48-51, 63-67). At the block signerAddress is 0xe16C1623c1AA7D919cd2241d8b36d9E79C1Be2A2, a 23-byte EIP-7702 delegation; owner() is 0x661722ddfb0e38b5394832812cfd9ef0388c904e, an EOA, no code, nonce 1,430. Under EIP-8151 ecrecover returns nothing for real code, ECDSA.tryRecover returns InvalidSignature (ECDSA.sol lines 142-145), recover reverts (lines 163-168) and mint reverts; a delegation still recovers. The key is replaceable on a direct call behind onlyOwner, so the amended text covers it; no unfixed. The clone fixes implementation 0x0de0aff8983a4eb9e13ad9a57502073d7f0fcaac, with no upgrade selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: none; validateSignature calls ECDSA.recover directly (lines 27-31) and the code has no isValidSignature selector.
- Ruled out: Other recovery sites: ECDSA.recover appears only in validateSignature (line 28).
- Ruled out: Key state: signerAddress() is 0xe16C1623c1AA7D919cd2241d8b36d9E79C1Be2A2, a 23-byte EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a, which keeps recovering under EIP-8151; only real code stops it.
- Ruled out: Setter: setSignerAddress is external onlyOwner and the only writer now (init reverts as already initialized); owner() is 0x661722ddfb0e38b5394832812cfd9ef0388c904e, an EOA, no code, nonce 1,430, so the key is replaceable by a direct call before or after migration; the amended text covers it, no unfixed.
- Ruled out: Buyer sends mint (msg.sender bound in the hash at line 39), but the owner can replace the key by a direct onlyOwner call, so the amended text covers it.
- Ruled out: Path: no pause; maxSupply 200, 198 units remain, totalMinted 2. Live.
- Ruled out: Proxy: the 45-byte clone delegates to the implementation fixed in its code; no upgrade selector; upgradeable no; copies 1.
- Ruled out: Not PQ-15: the signature is checked in the same call that mints.
- Ruled out: No fixed gas to ecrecover: ECDSA.tryRecover calls ecrecover with all gas (ECDSA.sol line 142).
- Ruled out: Value: 0.0008 ETH sale proceeds the owner, the sole recipient at 100%, can withdraw (handleNativePayment, withdraw, onlyRecipient); whose operator.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
